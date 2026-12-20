# claude-skills

Nguồn duy nhất cho skill dùng ở mọi môi trường Claude Code.

- `skills/<tên>/SKILL.md`: skill tự viết.
- `skills-lock.json`: skill bên thứ ba, cài lại từ nguồn gốc (không sao chép).
- `sync.sh`: cài tất cả vào `~/.claude/skills`.
- `CHON-SKILL.md`: bảng chọn skill video theo công việc (anything2video, xilo-opus-video, mg-styles-15, ...).
- `install-windows.ps1`: cài thủ công trên máy Windows.

Skill mới chỉ có ở các môi trường cloud sau khi thay đổi được merge vào nhánh chính, vì setup script clone nhánh mặc định.

Thêm vào setup script của môi trường:

```bash
git clone -q --depth 1 https://github.com/khoitran279/claude-skill /opt/claude-skill && bash /opt/claude-skill/sync.sh
```
