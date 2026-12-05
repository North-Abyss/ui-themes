#!/usr/bin/env bash
# ==============================================================================
# UI Themes Distribution Bundler (build.sh)
# Author: @North-Abyss (Public UI Template of PT)
# License: MIT
# Compiles src/ tokens and presets into production CSS bundles in dist/
# ==============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🎨 Bundling Universal UI Themes (North-Abyss/ui-themes)..."
mkdir -p dist

cat src/tokens/primitives.css \
    src/presets/01_material3.css \
    src/presets/02_minimal_mono.css \
    src/presets/03_glassmorphism.css \
    src/presets/04_claymorphism.css \
    src/presets/05_neobrutalism.css \
    src/presets/06_neumorphism.css \
    src/presets/07_cyberpunk.css \
    src/presets/08_bento_modern.css \
    src/presets/09_retro_90s.css \
    src/presets/10_oled_pure_black.css \
    src/presets/11_aurora_glow.css \
    src/presets/12_frutiger_aero.css \
    src/presets/13_phosphor_terminal.css \
    src/presets/14_nord_frost.css \
    src/presets/15_papercraft.css \
    src/presets/16_github_dark.css \
    src/presets/17_vscode_modern.css \
    src/presets/18_tokyo_night.css \
    src/presets/19_catppuccin_mocha.css \
    src/presets/20_dracula.css \
    src/presets/21_one_dark_pro.css \
    src/presets/22_solarized_dark.css \
    src/presets/23_skeuomorphism.css \
    src/presets/24_spatial_visionos.css \
    src/presets/25_e_ink_paper.css \
    src/presets/26_swiss_modernism.css \
    src/presets/27_vaporwave.css \
    src/presets/28_dribbble_modern.css > dist/universal-themes.css

cat src/layouts/00_layout_base.css \
    src/layouts/01_shell_layouts.css \
    src/layouts/02_app_layouts.css > dist/universal-layouts.css

cat dist/universal-themes.css dist/universal-layouts.css > dist/universal-ui.css

python3 -c "
import re
def minify(src_path, dst_path):
    with open(src_path, 'r', encoding='utf-8') as f:
        css = f.read()
    css = re.sub(r'/\*[\s\S]*?\*/', '', css)
    css = re.sub(r'\s+', ' ', css)
    css = re.sub(r'\s*([\{\}:;,])\s*', r'\1', css)
    css = re.sub(r';\}', '}', css)
    with open(dst_path, 'w', encoding='utf-8') as f:
        f.write(css.strip())

minify('dist/universal-themes.css', 'dist/universal-themes.min.css')
minify('dist/universal-layouts.css', 'dist/universal-layouts.min.css')
minify('dist/universal-ui.css', 'dist/universal-ui.min.css')
"

chmod +x build.sh 2>/dev/null || true
echo "✅ Generated dist/universal-themes.css ($(wc -c < dist/universal-themes.css) bytes)"
echo "✅ Generated dist/universal-themes.min.css ($(wc -c < dist/universal-themes.min.css) bytes)"
echo "✅ Generated dist/universal-layouts.css ($(wc -c < dist/universal-layouts.css) bytes)"
echo "✅ Generated dist/universal-layouts.min.css ($(wc -c < dist/universal-layouts.min.css) bytes)"
echo "✅ Generated dist/universal-ui.css ($(wc -c < dist/universal-ui.css) bytes)"
echo "✅ Generated dist/universal-ui.min.css ($(wc -c < dist/universal-ui.min.css) bytes)"
echo "✨ Distribution build complete!"
