# Bản staging nội bộ

Chỉ đọc mục này khi `INODE_URL` người dùng đưa không phải `https://my.inode.vn` (ví dụ một địa chỉ IP nội bộ).
Staging là bản thử của ICSC: dữ liệu đã ẩn danh, không có tiền thật, chỉ vào được từ mạng văn phòng. Địa chỉ và
tài khoản thử do người dùng cung cấp.

Khác production:

- Không có chuyển khoản thật: hoá đơn được "trả" khi nhân viên ghi nhận thanh toán tay
  (`POST /api/admin/invoices/{id}/payments`) trên trang quản trị. Agent của khách chỉ cần tạo hoá đơn rồi báo
  số hoá đơn cho người thử.
- Mail không gửi ra ngoài: xem ở Mailpit (cổng 8025 trên máy staging).
- Máy chủ tạo trên Proxmox dev (pve-dev01), tài nguyên nhỏ; cài lại và sao lưu có thể chậm hơn production.
- `GET /api/openapi.json` công khai.

Khoá API tạo trên staging chỉ dùng được trên staging. Đừng dùng khoá production để thử.
