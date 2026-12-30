# Quy ước chung của API inode

- Gốc: `$INODE_URL/api`. Header mọi request: `Authorization: Bearer $INODE_API_KEY`; có body thì
  `Content-Type: application/json` (trừ ticket: multipart/form-data).
- OpenAPI 3.1 đầy đủ: `GET /api/openapi.json` (công khai trên staging; production cần đăng nhập nhân viên).
  Tóm tắt cho LLM: `GET /llms.txt` (ở gốc trang, không phải `/api`).
- Lỗi: JSON `{"error": "<mã>", "message": "<tiếng Việt>", "fields": [{"field", "message"}]}`.

| HTTP | `error` | Ý nghĩa, việc nên làm |
|---|---|---|
| 401 | `unauthenticated` | Không có token hoặc khoá không tồn tại (đã xoá). Hỏi người dùng khoá mới |
| 401 | `api_key_invalid` | Khoá bị tắt hoặc hết hạn. Người dùng tạo khoá mới ở Tài khoản → Bảo mật |
| 403 | `api_key_forbidden` | Khoá thiếu phạm vi, hoặc thao tác không bao giờ làm được bằng khoá. Message nói rõ |
| 403 | `forbidden` | Không phải chủ tài nguyên / nhân viên thiếu quyền |
| 403 | `tfa_required` | Khoá nhân viên nhưng tài khoản đã tắt 2FA |
| 404 | `not_found` | Không có hoặc không phải của mình |
| 409 | `conflict` | Trùng (Idempotency-Key đang xử lý, trạng thái đã đổi). Đọc lại rồi quyết |
| 422 | `validation` / `display` | Dữ liệu sai (`fields`) hoặc luật nghiệp vụ (`message`). Báo nguyên văn cho người dùng |
| 429 | `throttled` | Quá nhiều yêu cầu; chờ `Retry-After` giây |
| 503 | `maintenance` | Đang bảo trì; thử lại sau `Retry-After` |

- Phân trang: `?page=1&per_page=50` (`per_page` trên 200 bị hạ xuống 200, không báo lỗi); tổng số ở header
  `X-Total-Count`. `GET /api/servers` và `GET /api/tickets` trả cả danh sách, không phân trang. Một số danh sách
  dùng `limit`/`offset`, xem OpenAPI.
- Thời gian: ISO 8601 UTC (`2026-12-30T04:00:00Z`); hiển thị cho người dùng theo giờ Việt Nam.
- Tiền: chuỗi số thập phân kèm `currency` (VND không có số lẻ). Không tự cộng trừ để báo giá.
- Tài khoản: `GET /api/me` (mọi khoá đọc được, không cần phạm vi; dùng để thử kết nối). Khi xác thực bằng khoá,
  trả thêm `api_key: {"id", "name", "scopes": [...], "expires_at"}`; `scopes` gồm `read|servers|tickets|billing`
  và, với nhân viên, các quyền `admin.*` khoá mang. `GET /api/notifications`, `POST /api/notifications/read` `{"id": <một thông báo>}` hoặc `{}` (tất cả)
  (phạm vi `read`).
- Khoá API được ghi lại lần dùng cuối và IP; mọi thao tác của khoá nhân viên vào nhật ký với số khoá.
