#!/usr/bin/env bash
# Câu 1: Tạo cây thư mục trong ~/tensv_masv/
# Có thể truyền tham số để đổi thư mục đích: ./cau1_tao_cay.sh /duong/dan/khac
set -euo pipefail

TARGET="${1:-$HOME/tensv_masv}"

mkdir -p \
  "$TARGET/khoahoc/KH1" \
  "$TARGET/khoahoc/KH2" \
  "$TARGET/Ngonngu/shell" \
  "$TARGET/Ngonngu/python"

echo "Đã tạo cây thư mục tại: $TARGET"
find "$TARGET" -type d | sort
