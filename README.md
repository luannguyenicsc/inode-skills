# inode-skills

Skill cho agent AI (Claude Code, Codex, Cursor và mọi công cụ theo chuẩn [Agent Skills](https://agentskills.io))
thao tác trên **inode**, cổng khách hàng và bảng điều khiển VPS của ICSC (`my.inode.vn`), qua API JSON
và khoá API cá nhân.

Agent dùng skill này có thể: xem dịch vụ, hoá đơn, số dư; bật tắt, khởi động lại, cài lại, sao lưu máy chủ VPS;
gửi và trả lời ticket; đặt hàng và trả hoá đơn bằng số dư. Nhân viên ICSC có khoá mang quyền `admin.*` dùng được
cả phần quản trị.

## Cài

**Claude Code (plugin, khuyên dùng):**

```
/plugin marketplace add luannguyenicsc/inode-skills
/plugin install inode@inode-skills
```

**Mọi agent khác (chép file vào thư mục skill):**

```sh
curl -fsSL https://raw.githubusercontent.com/luannguyenicsc/inode-skills/main/install.sh | sh
# Công cụ không phải Claude Code: SKILLS_DIR=~/.codex/skills sh install.sh
```

**Không muốn chạy script** (một số agent chặn `curl | sh`): clone repo rồi chép thư mục `skills/inode` vào thư mục
skill của công cụ (`~/.claude/skills/inode`, `~/.codex/skills/inode`…).

```sh
git clone --depth 1 https://github.com/luannguyenicsc/inode-skills /tmp/inode-skills
cp -r /tmp/inode-skills/skills/inode ~/.claude/skills/inode
```

Hoặc tải thẳng từ trang inode: `https://my.inode.vn/agents` (bản ở đó luôn khớp với API đang chạy).

## Dùng

1. Đăng nhập inode → Tài khoản → Bảo mật → **Khoá API** → tạo khoá, chọn phạm vi cần (`read`, `servers`,
   `tickets`, `billing`). Khoá chỉ hiện một lần.
2. Đặt biến môi trường cho agent:

   ```sh
   export INODE_URL=https://my.inode.vn
   export INODE_API_KEY=ino_...
   ```

3. Bảo agent làm việc: "liệt kê máy chủ của tôi", "khởi động lại máy web-01", "tạo ticket báo mạng chậm"…

Khoá API không mở được: đổi mật khẩu, đổi email, 2FA, xem mật khẩu root hay console VNC, tạo khoá khác.
Những việc đó người dùng tự làm trên web.

## Nội dung

| Đường dẫn | Nội dung |
|---|---|
| `skills/inode/SKILL.md` | Quy tắc chung, an toàn, các bước trước khi làm |
| `skills/inode/references/api.md` | Quy ước API: xác thực, lỗi, phân trang |
| `skills/inode/references/servers.md` | Máy chủ VPS: trạng thái, nguồn, cài lại, sao lưu |
| `skills/inode/references/billing.md` | Dịch vụ, hoá đơn, VietQR, số dư, đặt hàng |
| `skills/inode/references/tickets.md` | Hỗ trợ |
| `skills/inode/references/admin.md` | Phần quản trị (khoá nhân viên) |
| `skills/inode/references/staging.md` | Khác biệt khi thử trên staging nội bộ |
| `.claude-plugin/` | Manifest plugin và marketplace cho Claude Code |

Tài liệu API đầy đủ: `GET $INODE_URL/api/openapi.json`. Mô tả cho LLM: `$INODE_URL/llms.txt`.

## Góp ý

Mở issue ở repo này hoặc gửi ticket trên inode. Skill được cập nhật cùng mỗi bản phát hành của inode.
