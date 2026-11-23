#!/bin/bash
# Build the CV shown on the website from the CV repository.
# The web version is the same document without the phone number.
#   usage: bash _cv/build.sh [path to the CV repository]
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="${1:-$here/../../Resume_ErzhuoShao_2025}"
export PATH="/Library/TeX/texbin:$PATH"
cp "$src/resume.cls" "$here/resume.cls"
grep -v '\\faPhone' "$src/resume.tex" > "$here/resume.tex"
if grep -q 'faPhone\|tel:' "$here/resume.tex"; then echo "phone line still present" >&2; exit 1; fi
cd "$here"
pdflatex -interaction=nonstopmode -halt-on-error resume.tex >/dev/null
pdflatex -interaction=nonstopmode -halt-on-error resume.tex >/dev/null
mkdir -p ../files
cp resume.pdf ../files/CV_Erzhuo_Shao.pdf
rm -f resume.aux resume.log resume.out resume.pdf
echo "wrote files/CV_Erzhuo_Shao.pdf"
