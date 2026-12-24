#!/usr/bin/env python3
"""Câu 5: Nhập a, b, c và giải phương trình bậc 2: ax^2 + bx + c = 0."""

import math


def dinh_dang(x: float) -> str:
    """Định dạng số gọn, bỏ các số 0 thừa ở phần thập phân."""
    if abs(x) < 1e-12:
        x = 0.0
    s = f"{x:.6f}".rstrip("0").rstrip(".")
    return s if s not in ("", "-0") else "0"


def giai_phuong_trinh(a: float, b: float, c: float) -> str:
    if a == 0:
        if b == 0:
            if c == 0:
                return "Phương trình có vô số nghiệm."
            return "Phương trình vô nghiệm."
        return f"Phương trình bậc nhất có một nghiệm: x = {dinh_dang(-c / b)}"

    delta = b * b - 4 * a * c

    if abs(delta) < 1e-12:
        x = -b / (2 * a)
        return f"Phương trình có nghiệm kép: x1 = x2 = {dinh_dang(x)}"

    if delta < 0:
        return f"Phương trình vô nghiệm (Δ = {dinh_dang(delta)} < 0)."

    can = math.sqrt(delta)
    x1 = (-b + can) / (2 * a)
    x2 = (-b - can) / (2 * a)
    return (
        "Phương trình có hai nghiệm phân biệt:\n"
        f"  x1 = {dinh_dang(x1)}\n"
        f"  x2 = {dinh_dang(x2)}"
    )


def main() -> None:
    try:
        a = float(input("Nhập a: ").strip())
        b = float(input("Nhập b: ").strip())
        c = float(input("Nhập c: ").strip())
    except ValueError:
        print("Giá trị nhập vào không hợp lệ (cần nhập số).")
        return

    print(giai_phuong_trinh(a, b, c))


if __name__ == "__main__":
    main()
