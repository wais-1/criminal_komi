
# -*- mode: python ; coding: utf-8 -*-

from PyInstaller.utils.hooks import collect_all, collect_submodules

block_cipher = None

datas = []
binaries = []
hiddenimports = []

packages = [
    "PySide6",
    "shiboken6",
    "folium",
    "branca",
    "jinja2",
    "argon2",
    "cryptography",
    "reportlab",
    "openpyxl",
    "qrcode",
    "PIL",
    "pymysql",
    "pyotp",
    "requests",
    "dotenv",
]

for package in packages:
    d, b, h = collect_all(package)
    datas += d
    binaries += b
    hiddenimports += h

hiddenimports += collect_submodules("PySide6.QtWebEngineCore")
hiddenimports += collect_submodules("PySide6.QtWebEngineWidgets")
hiddenimports += collect_submodules("PySide6.QtWebChannel")

datas.append((
    "installer/database/criminal_komi.sql",
    "installer/database"
))

datas.append((
    ".env",
    "."
))

hiddenimports += [
    "dbconnect",
    "db_config",
    "cache",
    "crime_map",
    "csv_import",
    "export",
    "logger_config",
    "password_utils",
    "query_profiler",
    "recover_codes",
    "secret_manager",
    "totp_auth",
    "translate",
    "version",
    "backup",
    "migration_manager",
    "update_checker",
]

a = Analysis(
    ["main.py"],
    pathex=["."],
    binaries=binaries,
    datas=datas,
    hiddenimports=hiddenimports,
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=["tkinter", "unittest"],
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name="Criminal11",
    debug=False,
    strip=False,
    upx=False,
    console=False,
)

coll = COLLECT(
    exe,
    a.binaries,
    a.zipfiles,
    a.datas,
    strip=False,
    upx=False,
    name="Criminal11",
)

app = BUNDLE(
    coll,
    name="Criminal11.app",
    icon=None,
    bundle_identifier="com.criminal11.desktop",
    info_plist={
        "CFBundleName": "Criminal11",
        "CFBundleDisplayName": "Criminal11",
        "CFBundleIdentifier": "com.criminal11.desktop",
        "CFBundleShortVersionString": "1.0.0",
        "NSHighResolutionCapable": True,
    },
)
