#!/usr/bin/env python3
"""Check mobileosupdates.com for a newer com.miui.home APK and build/publish HOS4 release.

By default:
- Checks https://mobileosupdates.com/apps/com.miui.home for the highest versionCode.
- Compares against update.json's current versionCode.
- If no newer version exists (and --version/--force is not given), exits cleanly with status message.
- If a newer version exists, downloads the APK, updates repo metadata, rebuilds the HOS4 ZIP,
  and (with --publish) commits, pushes to GitHub, and creates a GitHub Release.
"""

import argparse
import html
import http.cookiejar
import json
import re
import subprocess
import tempfile
import urllib.request
import zipfile
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
UPDATE_JSON = ROOT / "update.json"
REPACK_PY = ROOT / "tools" / "repack_release.py"
CHANGELOG_MD = ROOT / "CHANGELOG.md"
README_MD = ROOT / "README.md"
RELEASES_DIR = ROOT / "releases"

BASE_URL = "https://mobileosupdates.com"
LIST_URL = f"{BASE_URL}/apps/com.miui.home"
UA = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"


def make_opener() -> urllib.request.OpenerDirector:
    cj = http.cookiejar.CookieJar()
    opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cj))
    opener.addheaders = [("User-Agent", UA)]
    return opener


def fetch_text(opener: urllib.request.OpenerDirector, url: str) -> str:
    with opener.open(url, timeout=30) as resp:
        return resp.read().decode("utf-8", errors="replace")


def find_versions(opener: urllib.request.OpenerDirector) -> list[int]:
    page = fetch_text(opener, LIST_URL)
    codes = {int(m) for m in re.findall(r'/apps/com\.miui\.home/(\d{6,})', page)}
    if not codes:
        raise RuntimeError("No version codes found on mobileosupdates.com/apps/com.miui.home")
    return sorted(codes)


def extract_release_info(opener: urllib.request.OpenerDirector, code: int) -> tuple[str, str, str]:
    """Return (short_ver, full_release_name, data_download_url) for a versionCode page."""
    url = f"{LIST_URL}/{code}"
    page = fetch_text(opener, url)

    m_ver = re.search(r'"softwareVersion"\s*:\s*"([^"]+)"', page)
    if not m_ver:
        m_ver = re.search(r'(RELEASE-[\d.]+-\d+-\d+-[A-Z0-9]+)', page)
    if not m_ver:
        raise RuntimeError(f"Could not find softwareVersion on {url}")
    full_ver = m_ver.group(1).strip()

    m_short = re.search(r'(\d+\.\d+\.\d+\.\d+)', full_ver)
    short_ver = m_short.group(1) if m_short else full_ver

    m_dl = re.search(r'data-download-url="([^"]+)"', page)
    if not m_dl:
        raise RuntimeError(f"Could not find data-download-url on {url}")
    dl_started_url = html.unescape(m_dl.group(1))
    return short_ver, full_ver, dl_started_url


def resolve_apk_url(opener: urllib.request.OpenerDirector, dl_started_url: str) -> str:
    page = fetch_text(opener, dl_started_url)
    m = re.search(
        r'href="(https://download\.(?:memeosupdates|mobileosupdates)\.com/[^"]+\.apk[^"]*)"',
        page,
    )
    if not m:
        m = re.search(
            r'data-download-url="(https://download\.(?:memeosupdates|mobileosupdates)\.com/[^"]+\.apk[^"]*)"',
            page,
        )
    if not m:
        raise RuntimeError(f"Could not resolve signed APK URL from {dl_started_url}")
    return html.unescape(m.group(1))


def download_file(opener: urllib.request.OpenerDirector, url: str, dest: Path) -> None:
    with opener.open(url, timeout=180) as resp, dest.open("wb") as f:
        while True:
            chunk = resp.read(1024 * 256)
            if not chunk:
                break
            f.write(chunk)


def download_apk(opener: urllib.request.OpenerDirector, apk_url: str, dest: Path) -> None:
    download_file(opener, apk_url, dest)
    if not zipfile.is_zipfile(dest) or dest.stat().st_size < 10_000_000:
        raise RuntimeError(f"Downloaded file is not a valid launcher APK: {dest}")
    with zipfile.ZipFile(dest, "r") as zf:
        if "AndroidManifest.xml" not in zf.namelist():
            raise RuntimeError(f"Downloaded APK missing AndroidManifest.xml: {dest}")


def update_repo_files(old_ver: str, new_ver: str, new_code: int, full_ver: str) -> None:
    new_tag = f"HOS4_{new_ver}"

    # 1. tools/repack_release.py
    rp = REPACK_PY.read_text(encoding="utf-8")
    rp = re.sub(
        r'("hos4":\s*\{\s*"version":\s*)"[^"]+"',
        rf'\1"{new_tag}"',
        rp,
    )
    rp = re.sub(
        r'("hos4":\s*\{[^}]*"version_code":\s*)"[^"]+"',
        rf'\1"{new_code}"',
        rp,
        flags=re.DOTALL,
    )
    rp = rp.replace(f"com.miui.home {old_ver}", f"com.miui.home {new_ver}")
    REPACK_PY.write_text(rp, encoding="utf-8")

    # 2. update.json
    uj = json.loads(UPDATE_JSON.read_text(encoding="utf-8"))
    uj["version"] = new_tag
    uj["versionCode"] = new_code
    uj["zipUrl"] = f"https://github.com/3114asi/POCOCNLauncher/releases/download/{new_tag}/POCOCNLauncher-{new_tag}.zip"
    UPDATE_JSON.write_text(json.dumps(uj, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    # 3. README.md & docs/README.*.md
    for md_path in [README_MD, *sorted((ROOT / "docs").glob("README.*.md"))]:
        if md_path.is_file():
            rm = md_path.read_text(encoding="utf-8")
            rm = rm.replace(f"HOS4_{old_ver}", new_tag)
            md_path.write_text(rm, encoding="utf-8")

    # 4. CHANGELOG.md
    today = datetime.now().strftime("%Y-%m-%d")
    entry = (
        f"## {new_tag} ({today})\n"
        f"* **HyperOS 4 Branch (`update.json`):**\n"
        f"  * Updated CN HyperOS Launcher to `{new_ver}` (`{full_ver}`, `versionCode: {new_code}`).\n\n"
    )
    cl = CHANGELOG_MD.read_text(encoding="utf-8")
    if f"## {new_tag}" not in cl:
        cl = cl.replace("# Changelog\n\n", f"# Changelog\n\n{entry}", 1)
        CHANGELOG_MD.write_text(cl, encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description="Auto-update HOS4 CN Launcher from mobileosupdates.com.")
    parser.add_argument("--version", type=int, help="Specific versionCode to build instead of latest")
    parser.add_argument("--force", action="store_true", help="Rebuild even if versionCode is not newer")
    parser.add_argument("--publish", action="store_true", help="Commit, push to GitHub, and create GitHub Release")
    args = parser.parse_args()

    uj = json.loads(UPDATE_JSON.read_text(encoding="utf-8"))
    cur_code = int(uj["versionCode"])
    cur_ver = uj["version"].removeprefix("HOS4_")

    opener = make_opener()
    codes = find_versions(opener)
    target_code = args.version if args.version else max(codes)

    if not args.version and not args.force and target_code <= cur_code:
        print(f"Новая версия не найдена (текущая: {cur_ver} / {cur_code}, последняя на сайте: {target_code}).")
        return

    short_ver, full_ver, dl_started_url = extract_release_info(opener, target_code)
    print(f"[+] Found target version: {short_ver} ({full_ver}, code={target_code})")

    apk_url = resolve_apk_url(opener, dl_started_url)
    print("[+] Resolved signed APK URL, downloading...")

    with tempfile.TemporaryDirectory() as tmpdir:
        apk_path = Path(tmpdir) / f"HyperOSLauncher_{target_code}.apk"
        download_apk(opener, apk_url, apk_path)
        print(f"[+] Downloaded valid APK ({apk_path.stat().st_size} bytes)")

        # Check if default_source exists locally; if not (e.g. GitHub Actions), fetch previous release ZIP
        m_src = re.search(r'"hos4":\s*\{[^}]*"default_source":\s*"([^"]+)"', REPACK_PY.read_text(encoding="utf-8"), flags=re.DOTALL)
        local_src = Path(m_src.group(1)) if m_src else None
        source_args: list[str] = []
        if not local_src or not local_src.is_file():
            base_zip = Path(tmpdir) / "base_hos4.zip"
            print(f"[+] Local base ZIP missing, downloading from {uj['zipUrl']}...")
            download_file(opener, uj["zipUrl"], base_zip)
            if not zipfile.is_zipfile(base_zip):
                raise RuntimeError(f"Downloaded base ZIP is invalid: {uj['zipUrl']}")
            source_args = ["--source", str(base_zip)]

        update_repo_files(cur_ver, short_ver, target_code, full_ver)

        cmd = [
            "python3",
            str(REPACK_PY),
            "--branch",
            "hos4",
            *source_args,
            "--apk",
            str(apk_path),
            "--launcher-version-name",
            full_ver,
        ]
        subprocess.run(cmd, cwd=ROOT, check=True)

    new_tag = f"HOS4_{short_ver}"
    out_zip = RELEASES_DIR / f"POCOCNLauncher-{new_tag}.zip"
    print(f"[+] Built {out_zip}")

    if args.publish:
        subprocess.run(
            ["git", "add", "update.json", "tools/repack_release.py", "CHANGELOG.md", "README.md", *sorted(str(p.relative_to(ROOT)) for p in (ROOT / "docs").glob("README.*.md"))],
            cwd=ROOT,
            check=True,
        )
        subprocess.run(
            ["git", "commit", "-m", f"Update HOS4 CN Launcher to {short_ver} ({target_code})"],
            cwd=ROOT,
            check=True,
        )
        subprocess.run(["git", "push", "origin", "main"], cwd=ROOT, check=True)
        notes = f"Updated CN HyperOS Launcher to `{short_ver}` (`{full_ver}`, `versionCode: {target_code}`)."
        subprocess.run(
            [
                "gh",
                "release",
                "create",
                new_tag,
                str(out_zip),
                "--title",
                f"POCOCNLauncher {new_tag}",
                "--notes",
                notes,
                "--latest",
            ],
            cwd=ROOT,
            check=True,
        )
        print(f"[+] Published GitHub Release {new_tag}")


if __name__ == "__main__":
    main()
