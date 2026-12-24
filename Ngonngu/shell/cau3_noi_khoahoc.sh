#!/usr/bin/env bash
# Câu 3: Tạo khoahoc1.csv, nối với khoahoc.csv thành khoahoc2.csv
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DATA="$ROOT/data"

if [[ ! -f "$DATA/khoahoc.csv" ]]; then
  echo "Chưa có $DATA/khoahoc.csv. Hãy chạy cau2_tao_khoahoc.sh trước." >&2
  exit 1
fi

cat > "$DATA/khoahoc1.csv" <<'CSV'
Mã khóa học,Tên khóa học,Số buổi,Học phí
KH06,An toàn thông tin,26,2000000
KH07,Điện toán đám mây,20,1700000
CSV

# Nối 2 file, chỉ giữ tiêu đề 1 lần
{
  head -n 1 "$DATA/khoahoc.csv"
  tail -n +2 "$DATA/khoahoc.csv"
  tail -n +2 "$DATA/khoahoc1.csv"
} > "$DATA/khoahoc2.csv"

echo "Đã tạo:"
echo "  $DATA/khoahoc1.csv"
echo "  $DATA/khoahoc2.csv"
