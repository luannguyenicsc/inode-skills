# Dịch vụ, hoá đơn, số dư, đặt hàng (phạm vi `read` để xem, `billing` để thao tác)

## Xem

- `GET /api/services`, `GET /api/services/{id}`: gói, chu kỳ, giá, ngày hết hạn, trạng thái (`pending`,
  `active`, `suspended`, `cancelled`). Không có máy chủ trong đó: lấy máy từ `GET /api/servers` theo `service_id`
  (xem `servers.md`).
- `GET /api/invoices` (lọc `status=pending|paid|cancelled`), `GET /api/invoices/{id}` (`{id}` là số, hoặc số
  hoá đơn như `INV-70`): dòng hàng, thuế, tổng, đã trả, còn lại. Các đường dẫn con (`/sepay`, `/pay-with-credits`,
  `/sepay/claim`) chỉ nhận `id` số.
- `GET /api/credits`: danh sách số dư theo tiền tệ (`[{"currency", "amount"}]`); `[]` là không có số dư hoặc
  trang chưa bật ví. `GET /api/credits/ledger`: sổ cái.
- `GET /api/catalog`, `GET /api/catalog/{category}/{product}`: sản phẩm và gói; giá đã gồm những gì xem
  trường trả về, không tự cộng thuế.

## Trả hoá đơn

1. Chuyển khoản VietQR (cách thường dùng): `GET /api/invoices/{id}/sepay` → số tài khoản, ngân hàng, số tiền,
   **nội dung chuyển khoản** (phải ghi đúng để hệ thống ghép tự động), ảnh QR. Agent đưa thông tin cho người
   dùng tự chuyển; tiền về thì hoá đơn tự `paid`, dịch vụ tự kích hoạt. Chỉ khi người dùng khẳng định đã chuyển
   mà hoá đơn chưa `paid`: `POST /api/invoices/{id}/sepay/claim` (không body) để nhân viên đối soát tay; đừng gọi
   theo suy đoán.
2. Bằng số dư (khi trang bật ví và đủ tiền): `POST /api/invoices/{id}/pay-with-credits`. **Tốn tiền: xác nhận
   hoá đơn và số tiền trước.**
3. Nạp số dư: `POST /api/credits` `{"currency": "VND", "amount": "..."}` tạo hoá đơn nạp, trả như mục 1.

## Đặt hàng mới

1. `POST /api/cart` `{"product_id", "plan_id", "quantity": 1, "config_options": {"<option_id>": <value>}}` → `{"ulid", ...}`. Gửi header
   `x-cart: <ulid>` cho mọi request giỏ sau: `GET /api/cart` (tổng tiền backend tính), `PATCH/DELETE
   /api/cart/items/{id}`, `POST /api/cart/coupon` `{"code"}`, `GET /api/cart/payment-methods`.
2. Đọc lại `GET /api/cart`, báo người dùng đúng tổng và xin xác nhận.
3. `POST /api/checkout` `{"accept_tos": true}` với header `x-cart` và `Idempotency-Key: <UUID mới>` →
   `{"order_id", "invoice_id", "service_ids"}`. Lỗi mạng thì gọi lại với cùng key. Rồi trả hoá đơn như trên.

## Đổi gói, huỷ, đặt tên

- Đổi gói: `GET /api/services/{id}/upgrade` xem gói đổi được; `POST /api/services/{id}/upgrade` `{"product_id": ...,
  "configs": {"<option_id>": <value_id>}}` nhận báo giá (chênh lệch tính theo ngày còn lại);
  `POST /api/services/{id}/upgrade/confirm` cùng body để tạo hoá đơn. Xác nhận với người dùng trước bước confirm.
- Huỷ: `POST /api/services/{id}/cancel` `{"type": "end_of_period" | "immediate", "reason": "..."}`. `immediate`
  dừng ngay và không hoàn tiền trừ khi chính sách nói khác: mặc định đề nghị `end_of_period`, và luôn xác nhận.
- Tên hiển thị: `PUT /api/services/{id}/label` `{"label": "máy web"}`.
