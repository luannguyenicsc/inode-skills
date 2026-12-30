# Bản staging nội bộ

Staging dùng để thử, dữ liệu đã ẩn danh, không có tiền thật, chỉ vào được từ mạng văn phòng ICSC. Địa chỉ
và tài khoản thử lấy từ người quản trị (tài liệu `docs/STAGING.md` trong repo inode).

Khác production:

- Không có chuyển khoản thật: hoá đơn được "trả" khi nhân viên ghi nhận thanh toán tay
  (`POST /api/admin/invoices/{id}/payments`) trên trang quản trị. Agent của khách chỉ cần tạo hoá đơn rồi báo
  số hoá đơn cho người thử.
- Mail không gửi ra ngoài: xem ở Mailpit (cổng 8025 trên máy staging).
- Máy chủ tạo trên Proxmox dev (pve-dev01), tài nguyên nhỏ; cài lại và sao lưu có thể chậm hơn production.
- `GET /api/openapi.json` công khai.

Khoá API tạo trên staging chỉ dùng được trên staging. Đừng dùng khoá production để thử.
