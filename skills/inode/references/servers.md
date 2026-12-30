# Máy chủ VPS (phạm vi `read` để xem, `servers` để thao tác)

Một dịch vụ (`service`) đã kích hoạt có một máy chủ (`server`). Lấy `id` máy chủ từ `GET /api/servers`
(mỗi máy có `service_id` trỏ về dịch vụ của nó; `GET /api/services/{id}` không trả máy chủ).

| Việc | Gọi | Ghi chú |
|---|---|---|
| Danh sách máy | `GET /api/servers` | hostname, label, IP, trạng thái dịch vụ |
| Chi tiết | `GET /api/servers/{id}` | cấu hình, IP, hệ điều hành, hostname |
| Trạng thái Proxmox | `GET /api/servers/{id}/status` | JSON của Proxmox đã lọc: `status` (`running`/`stopped`), `qmpstatus`, `cpu` (phần trăm dạng 0–1 của `cpus` nhân), `mem`/`maxmem` và `disk`/`maxdisk` (byte), `uptime` (giây), `netin`/`netout` (byte) |
| Số liệu | `GET /api/servers/{id}/stats` | Mảng điểm theo phút trong giờ qua (rrddata Proxmox): `time`, `cpu`, `mem`, `maxmem`, `netin`, `netout`, `diskread`, `diskwrite` |
| Bật / tắt mềm / khởi động lại / tắt cứng | `POST /api/servers/{id}/power` `{"action": "start" \| "shutdown" \| "reboot" \| "stop"}` | `stop` là ngắt điện: chỉ khi `shutdown` không xong và người dùng đồng ý |
| Đổi hostname | `PUT /api/servers/{id}/hostname` `{"hostname": "..."}` | |
| Hệ điều hành cài được | `GET /api/servers/{id}/oses` | |
| Cài lại | `POST /api/servers/{id}/reinstall` `{"os_id": ..., "confirm": true}` | **Xoá toàn bộ dữ liệu.** Chỉ khi người dùng yêu cầu rõ và xác nhận đúng máy |
| Sao lưu | `GET /api/servers/{id}/backups`; `POST .../backups` `{"name": "...", "mode": "snapshot", "compression": "zstd"}` tạo; `POST .../backups/restore` `{"volid", "confirm": true}`; `POST .../backups/delete` `{"volid", "confirm": true}` | Khôi phục ghi đè máy hiện tại; xoá không hoàn lại: xác nhận |

Không làm được bằng khoá API (người dùng tự làm trên trang): xem hoặc đặt lại mật khẩu root
(`GET`/`POST /api/servers/{id}/password`), mở console (`POST /api/servers/{id}/vnc`).

Khi máy "đang bận" (task Proxmox đang chạy) thì lệnh nguồn trả 409 hoặc 422: chờ 5–10 giây, đọc lại
`/status`, rồi mới gọi lại. Sau `start`/`reboot` chờ vài giây rồi đọc `/status` để báo kết quả thật.
