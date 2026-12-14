#! /bin/bash

set -euo pipefail

# ====== 修改为你的学号和姓名 ======
ID="71295902014"
NAME="丁锐"

ROOT="$(cd "$(dirname "$0")" && pwd)"
SRC="$ROOT/src"
BUILD="$ROOT/build"
mkdir -p "$BUILD"

latexmk -xelatex -cd \
    -jobname="${ID}-${NAME}-cn" \
    -outdir="$BUILD" \
    -interaction=nonstopmode \
    "$SRC/main-cn.tex"
latexmk -xelatex -cd \
    -jobname="${ID}-${NAME}-en" \
    -outdir="$BUILD" \
    -interaction=nonstopmode \
    "$SRC/main-en.tex"

echo "完成。提交时选用一份并重命名为: ${ID}-${NAME}.pdf"
