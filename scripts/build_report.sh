#!/usr/bin/env bash
# 一键编译、渲染预览与清理打包周报的辅助脚本
# 用法:
#   ./scripts/build_report.sh build   <report_dir> <YYYY.MM.DD> <姓名>
#   ./scripts/build_report.sh preview <report_dir> <YYYY.MM.DD> <姓名>
#   ./scripts/build_report.sh package <report_dir> <YYYYMMDD>

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  build_report.sh build   <report_dir> <YYYY.MM.DD> <author_name>
  build_report.sh preview <report_dir> <YYYY.MM.DD> <author_name>
  build_report.sh package <report_dir> <YYYYMMDD>

Examples:
  ./scripts/build_report.sh build   ./weekly_report_20261218 2026.12.18 胡潇屹
  ./scripts/build_report.sh preview ./weekly_report_20261218 2026.12.18 胡潇屹
  ./scripts/build_report.sh package ./weekly_report_20261218 20261218
EOF
  exit 1
}

[ $# -lt 3 ] && usage

CMD="$1"
REPORT_DIR="$2"

case "$CMD" in
  build)
    [ $# -ne 4 ] && usage
    DATE_DOT="$3"
    AUTHOR="$4"
    PDF_NAME="${DATE_DOT}${AUTHOR}学习科研周总结报告.pdf"
    cd "$REPORT_DIR"
    xelatex -interaction=nonstopmode -halt-on-error main.tex
    xelatex -interaction=nonstopmode -halt-on-error main.tex
    cp main.pdf "$PDF_NAME"
    echo "[OK] Built: ${REPORT_DIR}/${PDF_NAME}"
    pdfinfo "$PDF_NAME" | grep -E "Pages|Page size" || true
    ;;

  preview)
    [ $# -ne 4 ] && usage
    DATE_DOT="$3"
    AUTHOR="$4"
    PDF_NAME="${DATE_DOT}${AUTHOR}学习科研周总结报告.pdf"
    cd "$REPORT_DIR"
    mkdir -p preview
    rm -f preview/*.png
    pdftoppm -png -r 150 "$PDF_NAME" preview/page
    echo "[OK] Rendered previews in ${REPORT_DIR}/preview/:"
    ls -lh preview/
    ;;

  package)
    [ $# -ne 3 ] && usage
    DATE_COMPACT="$3"
    ZIP_NAME="weekly_report_${DATE_COMPACT}.zip"
    cd "$REPORT_DIR"
    rm -rf preview tmp_work main.aux main.log main.out main.pdf "$ZIP_NAME"
    zip -rq "$ZIP_NAME" main.tex figures/
    echo "[OK] Packaged: ${REPORT_DIR}/${ZIP_NAME}"
    ls -lh
    ;;

  *)
    usage
    ;;
esac
