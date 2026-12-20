#! /bin/bash

set -euo pipefail

# ====== 修改为你的学号和姓名 ======
ID="71295902014"
NAME="丁锐"

ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$ROOT/src"
BUILD="$ROOT/build"
rm -rf "$BUILD"
mkdir -p "$BUILD"

latexmk -xelatex -cd \
    -jobname="05_LiDAR_Place_Recognition_Review_2025_CN" \
    -outdir="$BUILD" \
    -interaction=nonstopmode \
    "$ROOT/paper/main.tex"
latexmk -xelatex -cd \
    -jobname="${ID}-${NAME}-cn" \
    -outdir="$BUILD" \
    -interaction=nonstopmode \
    "$SRC/reading-notes-cn.tex"
latexmk -xelatex -cd \
    -jobname="${ID}-${NAME}-en" \
    -outdir="$BUILD" \
    -interaction=nonstopmode \
    "$SRC/reading-notes-en.tex"
latexmk -xelatex -cd \
    -jobname="17-Team-Division" \
    -outdir="$BUILD" \
    -interaction=nonstopmode \
    "$SRC/17-Team-Division.tex"

echo "完成。提交时选用一份并重命名为: ${ID}-${NAME}.pdf"
