#!/usr/bin/env python3
"""Builds the web version in a form that can be published as a Claude artifact.

Artifact pages can't load anything from other hosts and are not served from "/". So the fallback fonts are bundled and
index.html has no <base>. Files that are not needed at runtime are left out.
They can't use the location either, so a walk through the zoo is simulated.

Usage: python3 tool/build_web_artifact.py <output directory>
"""

import shutil
import subprocess
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FONT_HOST = 'https://fonts.gstatic.com/s/'
# The fallback fonts the app requests. The paths have to match the ones in the Flutter version that is used.
FONTS = [
    'notocoloremoji/v39/Yq6P-KqIXTD0t4D9z1ESnKM3-HpFabsE4tq3luCC7p-aXxcn.2.woff2',
    'notocoloremoji/v39/Yq6P-KqIXTD0t4D9z1ESnKM3-HpFabsE4tq3luCC7p-aXxcn.8.woff2',
    'notosansjp/v56/-F6jfjtqLzI2JPCgQBnw7HFyzSD-AsregP8VFBEj756wwr4v0qHnANADNsISRDl2PRkiiWsg.75.woff2',
    'notosanssc/v40/k3kCo84MPvpLmixcA63oeAL7Iqp5IZJF9bmaG9_FnYkldv7JjxkkgFsFSSOPMOkySAZ73y9ViAt3acb8NexQ2w.88.woff2',
    'notosanssymbols/v47/rP2up3q65FkAtHfwd-eIS2brbDN6gxP34F9jRRCe4W3gfQ8gb_VFRkzrbQ.woff2',
]
KEEP = ['assets', 'canvaskit', 'favicon.png', 'flutter_bootstrap.js', 'main.dart.js']
UNUSED = shutil.ignore_patterns('*.symbols', 'skwasm*', 'wimp*', 'webparagraph', 'NOTICES')


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    out = Path(sys.argv[1]).resolve()
    if out.exists() and any(out.iterdir()):
        sys.exit(f'{out} is not empty')

    build_command = ['flutter', 'build', 'web', '--release', '--no-web-resources-cdn', '--no-wasm-dry-run',
                     '--dart-define=SIMULATE_LOCATION=true']
    subprocess.run(build_command, cwd=ROOT, check=True)

    build = ROOT / 'build' / 'web'
    out.mkdir(parents=True, exist_ok=True)
    for name in KEEP:
        if (build / name).is_dir():
            shutil.copytree(build / name, out / name, ignore=UNUSED)
        else:
            shutil.copy(build / name, out / name)
    shutil.copy(ROOT / 'tool' / 'web_artifact_index.html', out / 'index.html')

    bootstrap = out / 'flutter_bootstrap.js'
    code, separator, _ = bootstrap.read_text().rpartition('_flutter.loader.load(')
    if not separator:
        sys.exit('flutter_bootstrap.js has an unexpected format')
    bootstrap.write_text(code + "_flutter.loader.load({ config: { fontFallbackBaseUrl: 'fallback_fonts/' } });\n")

    main_js = (out / 'main.dart.js').read_text()
    for font in FONTS:
        if font not in main_js:
            sys.exit(f'Flutter no longer uses the font {font}, update FONTS')
        target = out / 'fallback_fonts' / font
        target.parent.mkdir(parents=True, exist_ok=True)
        with urllib.request.urlopen(FONT_HOST + font, timeout=30) as response:
            target.write_bytes(response.read())
    print(f'Ready to publish: {out}')


if __name__ == '__main__':
    main()
