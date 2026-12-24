#!/usr/bin/env bash
# Câu 4: Đếm số khóa học có học phí > 1.000.000 VND trong khoahoc.csv
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
INPUT="${1:-$ROOT/data/khoahoc.csv}"

if [[ ! -f "$INPUT" ]]; then
  echo "Không tìm thấy file: $INPUT" >&2
  exit 1
fi

awk -F',' '
NR == 1 { next }
{
    ten = $2
    hocphi = $4
    gsub(/\r/, "", ten)
    gsub(/[^0-9]/, "", hocphi)
    if (hocphi != "" && hocphi + 0 > 1000000) {
        count++
        printf "  - %s: %s VND\n", ten, hocphi
    }
}
END {
    printf "Số khóa học có học phí > 1.000.000 VND: %d\n", count + 0
}
' "$INPUT"
