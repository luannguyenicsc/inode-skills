# Nhân viên ICSC (khoá có phạm vi `admin.*`)

Chỉ áp dụng khi chủ khoá là nhân viên và đã chọn quyền `admin.*` lúc tạo khoá. Khoá chỉ mang quyền mà vai trò
còn cấp; vai trò bị bớt quyền thì khoá mất theo. Tài khoản phải bật 2FA, tắt là khoá nhân viên vô hiệu
(`403 tfa_required`). Mọi thao tác ghi vào nhật ký `Quản trị → Nhật ký thao tác` kèm số khoá.

Không bao giờ làm được bằng khoá, dù toàn quyền: đăng nhập thay khách, đặt lại 2FA, tạo/sửa/xoá tài khoản, vai
trò, cài đặt hệ thống, cấu hình SePay, mẫu thư, quản lý khoá API, cộng/trừ/hoàn tiền ví (`admin.credits.*`).
Làm trên trang quản trị.

Đường dẫn hay dùng (quyền trong ngoặc):

| Việc | Gọi |
|---|---|
| Tìm khách | `GET /api/admin/users?search=...` (`admin.users.viewAny`), `GET /api/admin/users/{id}` |
| Dịch vụ | `GET /api/admin/services?q=...`, `GET /api/admin/services/{id}` (`admin.services.viewAny`); đổi trạng thái `POST .../status`, gia hạn `POST .../renew`, sửa hết hạn `PUT .../expiry` (`admin.services.update`) |
| Hoá đơn | `GET /api/admin/invoices?status=pending` (`admin.invoices.viewAny`); ghi nhận thanh toán tay `POST /api/admin/invoices/{id}/payments` `{"amount", "method": "cash|bank_transfer|offset|other", "received_on": "YYYY-MM-DD", "transaction_id"}` (`admin.invoices.update`): **chạm tiền, xác nhận số hoá đơn và số tiền** |
| Ticket | `GET /api/admin/tickets?status=open` (`admin.tickets.viewAny`); trả lời `POST /api/admin/tickets/{id}/messages`, đổi trạng thái/phòng ban `PUT /api/admin/tickets/{id}` (`admin.tickets.update`) |
| Đơn hàng, huỷ | `GET /api/admin/orders`, `GET /api/admin/cancellations`, xử lý `POST /api/admin/cancellations/{id}/process` |
| SePay | `GET /api/admin/sepay/transfers` (giao dịch chưa ghép), `POST .../{id}/preview` rồi `.../settle` để ghép tay (`admin.sepay.transfers.reconcile`): **chạm tiền, xác nhận** |
| Báo cáo | `GET /api/admin/reports/revenue?from=&to=`, `/transactions`, `/einvoice` (CSV thêm `.csv`) |
| Máy chủ Proxmox | `GET /api/admin/proxmox/servers`, `GET /api/admin/proxmox/nodes` (`admin.proxmox.servers.view`) |
| Nhật ký | `GET /api/admin/audits?user_id=...`, `GET /api/admin/email-logs` |

Danh sách quyền đầy đủ: `GET /api/admin/permissions`. Thao tác chạm tiền hay dữ liệu khách: nhắc lại đối tượng
và số tiền, chờ người dùng xác nhận, rồi gọi một lần.
