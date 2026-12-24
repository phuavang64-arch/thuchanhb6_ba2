#!/usr/bin/env bash
# Câu 2: Tạo khoahoc.csv trong thư mục data, sau đó:
#   - Lấy cột Tên khóa học và Học phí -> hocphi.csv
#   - Lấy 3 dòng cuối                 -> cuoikhoa.csv
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DATA="$ROOT/data"
mkdir -p "$DATA"

cat > "$DATA/khoahoc.csv" <<'CSV'
Mã khóa học,Tên khóa học,Số buổi,Học phí
KH01,Lập trình Python,20,1500000
KH02,Lập trình Shell,15,1200000
KH03,Phân tích dữ liệu,24,1800000
KH04,Thiết kế đồ họa,18,900000
KH05,Quản trị mạng,22,1400000
CSV

# Lấy cột Tên khóa học (2) và Học phí (4)
cut -d',' -f2,4 "$DATA/khoahoc.csv" > "$DATA/hocphi.csv"

# Lấy 3 dòng cuối
tail -n 3 "$DATA/khoahoc.csv" > "$DATA/cuoikhoa.csv"

echo "Đã tạo:"
echo "  $DATA/khoahoc.csv"
echo "  $DATA/hocphi.csv"
echo "  $DATA/cuoikhoa.csv"
