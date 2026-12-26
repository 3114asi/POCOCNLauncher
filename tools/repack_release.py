#!/usr/bin/env python3
"""Repack base launcher module ZIPs into universal POCOCNLauncher releases.

Replaces module scripts (customize.sh, service.sh, system.prop, module.prop)
with the universal multilingual Magisk/KernelSU/APatch template and sets the
branch-specific updateJson URL (HOS4 -> update.json, HOS3 -> update-hos3.json).
"""

import argparse
import hashlib
import os
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MOD_TEMPLATE = ROOT / "module"
RELEASES_DIR = ROOT / "releases"

REPO_RAW_BASE = "https://raw.githubusercontent.com/3114asi/POCOCNLauncher/main"

OVERRIDES = {
    "META-INF/com/google/android/update-binary",
    "META-INF/com/google/android/updater-script",
    "customize.sh",
    "service.sh",
    "action.sh",
    "system.prop",
    "module.prop",
    "webroot/index.html",
}

EXCLUDE_PATHS = {
    ".rust_runtime",
    "system/product/etc/permissions/hyperos.rustruntime_v5.xml",
    "system/system_ext/framework/hyperos.rustruntime.jar",
    "system/system_ext/lib64/libhyper_os_flutter.so",
}

PRESETS = {
    "hos3": {
        "version": "HOS3_7.50.06.2593-r2",
        "version_code": "750062594",
        "update_json": f"{REPO_RAW_BASE}/update-hos3.json",
        "description": (
            "Universal Magisk/KernelSU/APatch module replacing POCO Launcher with "
            "official HyperOS 3 CN Mi Launcher (com.miui.home 7.50.06.2593, Java/DEX), "
            "CN icons/theme, Recents/gestures & privapp permissions. Disable/remove to restore POCO Launcher."
        ),
        "default_source": "/home/ediskrad/Документы/Программирование/HOSF7/userspace/modules/hosf7-mi-launcher-v1.3-7.50.06.2593.zip",
    },
    "hos4": {
        "version": "HOS4_8.01.03.1383-r2",
        "version_code": "801031384",
        "update_json": f"{REPO_RAW_BASE}/update.json",
        "description": (
            "Universal Magisk/KernelSU/APatch module replacing POCO Launcher with "
            "official HyperOS 4 CN Mi Launcher (com.miui.home 8.01.03.1383, uses system Rust/Flutter runtime), "
            "CN icons/theme, Recents/gestures & privapp permissions. Disable/remove to restore POCO Launcher."
        ),
        "default_source": "/home/ediskrad/Документы/Программирование/HOSF7/userspace/modules/hosf7-mi-launcher-v1.5-8.01.03.1029.zip",
    },
}


def build_module_prop(
    orig_prop: str,
    preset: dict,
    launcher_version_name: str | None = None,
    launcher_version_code: str | None = None,
) -> bytes:
    extra_lines = []
    skip_keys = {"id", "name", "version", "versionCode", "author", "description", "updateJson", "donate", "rustRuntimeBundled"}
    if launcher_version_name:
        skip_keys.add("launcherVersionName")
    if launcher_version_code:
        skip_keys.add("launcherVersionCode")
    for line in orig_prop.splitlines():
        if "=" in line:
            k = line.split("=", 1)[0].strip()
            if k in skip_keys:
                continue
        if line.strip():
            extra_lines.append(line)

    if launcher_version_name:
        extra_lines.append(f"launcherVersionName={launcher_version_name}")
    if launcher_version_code:
        extra_lines.append(f"launcherVersionCode={launcher_version_code}")

    tpl = (MOD_TEMPLATE / "module.prop.in").read_text(encoding="utf-8")
    rendered = (
        tpl.replace("@MODULE_VERSION@", preset["version"])
        .replace("@MODULE_VERSION_CODE@", preset["version_code"])
        .replace("@MODULE_DESCRIPTION@", preset["description"])
        .replace("@UPDATE_JSON@", preset["update_json"])
    )
    out = rendered.rstrip("\n") + "\n" + "\n".join(extra_lines) + "\n"
    return out.encode("utf-8")


def repack(
    branch: str,
    source_zip: Path,
    out_zip: Path,
    apk_override: Path | None = None,
    launcher_version_name: str | None = None,
) -> None:
    preset = PRESETS[branch]
    out_zip.parent.mkdir(parents=True, exist_ok=True)
    apk_rel = "system/product/priv-app/HyperOSLauncher/HyperOSLauncher.apk"

    with zipfile.ZipFile(source_zip, "r") as zin, zipfile.ZipFile(
        out_zip, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6
    ) as zout:
        orig_prop = zin.read("module.prop").decode("utf-8", errors="replace")

        for item in zin.infolist():
            if item.filename in OVERRIDES or item.filename in EXCLUDE_PATHS or item.is_dir():
                continue
            if apk_override and item.filename == apk_rel:
                continue
            data = zin.read(item.filename)
            zi = zipfile.ZipInfo(item.filename, date_time=(1980, 1, 1, 0, 0, 0))
            zi.external_attr = item.external_attr
            zout.writestr(zi, data)

        if apk_override:
            zi = zipfile.ZipInfo(apk_rel, date_time=(1980, 1, 1, 0, 0, 0))
            zi.external_attr = 0o644 << 16
            zout.writestr(zi, apk_override.read_bytes())

        for rel in sorted(OVERRIDES):
            zi = zipfile.ZipInfo(rel, date_time=(1980, 1, 1, 0, 0, 0))
            if rel == "module.prop":
                data = build_module_prop(
                    orig_prop,
                    preset,
                    launcher_version_name=launcher_version_name,
                    launcher_version_code=preset["version_code"] if apk_override else None,
                )
                zi.external_attr = 0o644 << 16
            else:
                src_file = MOD_TEMPLATE / rel
                data = src_file.read_bytes()
                mode = 0o755 if rel.endswith(".sh") or rel.endswith("update-binary") else 0o644
                zi.external_attr = mode << 16
            zout.writestr(zi, data)

    sha = hashlib.sha256(out_zip.read_bytes()).hexdigest()
    print(f"[+] Built {out_zip.name} ({out_zip.stat().st_size} bytes, sha256={sha[:16]}...)")


def main() -> None:
    parser = argparse.ArgumentParser(description="Build POCOCNLauncher release ZIPs.")
    parser.add_argument("--branch", choices=["hos3", "hos4", "all"], default="all")
    parser.add_argument("--source", type=Path, help="Override source base ZIP (single branch only)")
    parser.add_argument("--apk", type=Path, help="Override HyperOSLauncher.apk inside ZIP (single branch only)")
    parser.add_argument("--launcher-version-name", help="Override launcherVersionName in module.prop")
    args = parser.parse_args()

    branches = ["hos3", "hos4"] if args.branch == "all" else [args.branch]
    for b in branches:
        src = args.source if (args.source and len(branches) == 1) else Path(PRESETS[b]["default_source"])
        if not src.is_file():
            raise FileNotFoundError(f"Source ZIP not found: {src}")
        out = RELEASES_DIR / f"POCOCNLauncher-{PRESETS[b]['version']}.zip"
        apk = args.apk if (args.apk and len(branches) == 1) else None
        repack(b, src, out, apk_override=apk, launcher_version_name=args.launcher_version_name)


if __name__ == "__main__":
    main()
