# GFinance App

Ứng dụng quản lý đầu tư và ví điện tử **G-Finance** xây dựng bằng Flutter.

## Tính năng chính

- **Ví G-Finance:** Nạp tiền, rút tiền, xem số dư và lịch sử giao dịch
- **Quản lý danh mục đầu tư:** Tạo, chỉnh sửa và theo dõi danh mục bằng AI
- **Theo dõi thu nhập & phí:** Xem chi tiết thu nhập, trạng thái xác nhận và phí giao dịch
- **Bảng xếp hạng & tìm kiếm:** Duyệt và so sánh các danh mục đầu tư
- **Thông báo & gợi ý:** Hệ thống cảnh báo và đề xuất thông minh
- **Xác thực đa nền tảng:** Đăng nhập bằng Email/Mật khẩu, Google, Facebook và OTP

## Công nghệ sử dụng

| Thành phần | Công nghệ |
|---|---|
| Framework | Flutter |
| State Management | GetX |
| Backend / Auth | Firebase |
| Biểu đồ | Syncfusion Flutter Charts |
| Lưu trữ cục bộ | SharedPreferences, SQLite |
| Đăng nhập mạng xã hội | Google Sign-In, Facebook Auth |

## Nền tảng hỗ trợ

- Android
- iOS

## Cài đặt & chạy dự án

**Yêu cầu:** Flutter SDK >= 3.x, Dart >= 3.x, Java 17

```bash
# Cài đặt dependencies
flutter pub get

# Chạy ứng dụng
flutter run
```

## Cấu trúc thư mục

```
lib/
├── configs/        # Cấu hình ứng dụng
├── controllers/    # Business logic (GetX controllers)
├── database/       # Lưu trữ cục bộ
├── models/         # Data models
├── services/       # Tích hợp dịch vụ ngoài (API, Firebase)
├── utils/          # Tiện ích & màu sắc
└── views/          # Giao diện người dùng
    ├── category_views/
    ├── home/
    ├── login/
    ├── ranking/
    ├── user/
    └── widgets/
```
