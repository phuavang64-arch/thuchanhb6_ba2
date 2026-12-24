# Thực hành 6 – Đề 2

Lời giải Đề 2 (Ubuntu/Linux – Shell + Python). Cấu trúc thư mục mô phỏng cây `tensv_masv` theo yêu cầu Câu 1; dữ liệu CSV nằm trong `data/` theo yêu cầu Câu 2.

## Cấu trúc

```
.
├── data/
│   ├── khoahoc.csv         # dữ liệu gốc (Câu 2)
│   ├── hocphi.csv          # Tên khóa học + Học phí (Câu 2)
│   ├── cuoikhoa.csv        # 3 dòng cuối của khoahoc.csv (Câu 2)
│   ├── khoahoc1.csv        # dữ liệu bổ sung (Câu 3)
│   └── khoahoc2.csv        # khoahoc.csv + khoahoc1.csv (Câu 3)
├── khoahoc/
│   ├── KH1/.gitkeep
│   └── KH2/.gitkeep
└── Ngonngu/
    ├── shell/
    │   ├── cau1_tao_cay.sh
    │   ├── cau2_tao_khoahoc.sh
    │   ├── cau3_noi_khoahoc.sh
    │   └── demhocphi.sh
    └── python/
        └── ptbac2.py
```

## Cách chạy

```bash
chmod +x Ngonngu/shell/*.sh

# Câu 1: tạo cây thư mục ~/tensv_masv (có thể truyền thư mục đích khác)
./Ngonngu/shell/cau1_tao_cay.sh

# Câu 2: tạo khoahoc.csv, hocphi.csv, cuoikhoa.csv
./Ngonngu/shell/cau2_tao_khoahoc.sh

# Câu 3: tạo khoahoc1.csv, nối thành khoahoc2.csv
./Ngonngu/shell/cau3_noi_khoahoc.sh

# Câu 4: đếm khóa học có học phí > 1.000.000 VND
./Ngonngu/shell/demhocphi.sh

# Câu 5: giải phương trình bậc 2
python3 Ngonngu/python/ptbac2.py
```

## Kết quả mẫu

`hocphi.csv`:

```
Tên khóa học,Học phí
Lập trình Python,1500000
...
```

`demhocphi.sh`:

```
  - Lập trình Python: 1500000 VND
  - Lập trình Shell: 1200000 VND
  - Phân tích dữ liệu: 1800000 VND
  - Quản trị mạng: 1400000 VND
Số khóa học có học phí > 1.000.000 VND: 4
```

`ptbac2.py`:

```
Nhập a: 1
Nhập b: -3
Nhập c: 2
Phương trình có hai nghiệm phân biệt:
  x1 = 2
  x2 = 1
```
