#!/bin/sh
# 練習用デモを作り直して GitHub Pages（smk2project-ai/line-demo）に出す
# 元：MK2/manual_src/line_video/demo（liff.html は build_demo.py が web/line/index.html から作る）
set -e
cd "$(dirname "$0")"
SRC=../../manual_src/line_video
python3 "$SRC/build_demo.py"
cp "$SRC/demo/index.html" "$SRC/demo/liff.html" "$SRC/demo/icon.jpg" .
git add -A && git commit -m "${1:-練習用デモを更新}" && git push
