---
name: mg-styles-15
description: Make a 10-second motion-design (MG) film in one of 15 named styles (flat vector, line art, isometric 2.5D, 3D render, cel/line-boil, collage, liquid, morph, Bauhaus, synthwave, aurora glass, variety-show kinetic captions 9:16, paper-clip sticker explainer, pixel art, cyberpunk HUD) by writing code, using the ready-made prompts, renderer and AI-jury rubric from the mg-styles-15 library. Use for short bumpers, intros, outros, hooks, animated infographics, floor-plan or concept motion, or when the user asks "có những phong cách MG nào", "làm clip 10 giây kiểu isometric / bauhaus / hanazi", or wants to write a new MG style prompt. Not for editing the user's own footage and not for videos longer than about 15 seconds.
metadata:
  note: "Thin wrapper written locally. The upstream repo (github.com/Vincentwei1021/mg-styles-15, MIT) has no SKILL.md, so this file only fetches and points to it."
---

# mg-styles-15

Thư viện gồm 15 prompt phong cách MG (mỗi phong cách một phim 10 giây), trình render xác định (HTML → từng khung → MP4) và prompt chấm điểm. Thư viện nằm ở repo gốc; skill này chỉ tải về và hướng dẫn dùng. Claude tự viết toàn bộ hình, chuyển động và âm thanh bằng code, không dùng model sinh ảnh/video.

## 1. Lấy thư viện (một lần, rồi tái sử dụng)

Mặc định cài vào `~/mg-styles-15`. Chỉ lấy phần cần dùng (prompt, renderer, mẫu âm thanh), không kéo video demo (hơn 400 MB):

```bash
LIB="${MG_LIB:-$HOME/mg-styles-15}"
if [ ! -d "$LIB/.git" ]; then
  git clone -q --depth 1 --filter=blob:none --sparse https://github.com/Vincentwei1021/mg-styles-15 "$LIB"
  git -C "$LIB" sparse-checkout set prompts harness lib docs/readme
fi
git -C "$LIB" pull -q --ff-only 2>/dev/null || true
echo "LIB=$LIB"
```

Muốn đọc mã nguồn của một phim mẫu để học kỹ thuật: `git -C "$LIB" sparse-checkout add demos/<slug>` (ví dụ `demos/20-pixel`).

## 2. Kiểm tra máy

Cần Node.js 22.12 trở lên, ffmpeg và Chrome/Chromium. Chạy `command -v node ffmpeg`. Trình render mặc định tìm Chrome ở đường dẫn macOS; trên Linux hoặc Windows đặt biến `MG_CHROME` trỏ tới Chrome hoặc Chromium. Lần đầu chạy `npm install` trong `$LIB` (hoặc `npm ci` nếu có lockfile). Thiếu phần mềm hệ thống thì báo người dùng cần cài gì, đừng tự cài.

## 3. Chọn phong cách

| File trong `$LIB/prompts/` | Phong cách | Khung hình gốc |
|---|---|---|
| 01-flat-vector | Flat / Vector 2D | 1920×1080 |
| 02-line-art | Line Art | 1920×1080 |
| 03-isometric | Isometric 2.5D | 1920×1080 |
| 04-3d-render | 3D Render (kiểu C4D/Blender) | 1920×1080 |
| 05-cel-boil | Hoạt hình vẽ tay từng khung, nét "sôi" | 1920×1080 |
| 06-collage | Collage / cắt dán | 1920×1080 |
| 07-liquid | Chuyển động chất lỏng | 1920×1080 |
| 08-morph | Biến hình (shape morph) | 1920×1080 |
| 09-bauhaus | Hình khối Bauhaus | 1920×1080 |
| 10-synthwave | Retro 80s / VHS / Y2K | 1920×1080 |
| 12-aurora-glass | Gradient mờ + glassmorphism | 1920×1080 |
| 18-hanazi | Chữ nổi kiểu show giải trí (kinetic captions) | **1080×1920 (dọc)** |
| 19-paperclip | Nhân vật sticker nét đậm, giải thích khoa học | 1920×1080 |
| 20-pixel | Pixel art 8-bit | 1920×1080 |
| 22-hud | Cyberpunk HUD / FUI | 1920×1080 |

Người dùng chưa chọn: hỏi mục đích (intro, outro, hook, infographic, mặt bằng…), rồi đề xuất 2–3 phong cách kèm lý do. Xem ảnh bìa ở `$LIB/docs/readme/` nếu cần cho người dùng nhìn.

## 4. Làm một phim

1. Mở `$LIB/prompts/<phong cách>.md`. Phần "Hướng dẫn dùng" ở đầu file và khối ```text ở dưới là prompt gốc.
2. Tạo thư mục dự án mới, rỗng, trong thư mục người dùng đang làm việc. Không làm trong `$LIB`.
3. Chỉnh prompt cho đúng nội dung của người dùng: sửa `Creative seed` (câu chuyện, tên thương hiệu, câu chữ, màu) và `Output` (khung hình, ví dụ dọc 1080×1920 cho TikTok/Reels). **Giữ nguyên mục `Signature features`**, đây là căn cứ để nhận ra phong cách. Dùng tên thương hiệu và câu chữ do người dùng cung cấp hoặc hư cấu, không dùng nhãn hiệu thật của bên thứ ba.
4. Làm theo prompt: viết trang HTML có `window.renderAt(t)`, rồi render bằng `node "$LIB/harness/render.mjs" <thư mục phim>` (có `--stills 0.5,2,4.25` để xuất ảnh tĩnh kiểm tra, `--w/--h` để đổi khung hình). Âm thanh tổng hợp bằng code, mẫu nhạc cụ ở `$LIB/lib/audio`.
5. Kiểm tra bằng ảnh tĩnh và contact sheet trước khi giao. Muốn nâng chất lượng: dùng `$LIB/rubric.md` để một phiên AI khác chấm điểm, sau đó sửa một vòng.

## 5. Viết phong cách mới

Đọc `$LIB/template.md`: phần chung giữ nguyên từ một prompt có sẵn, chỉ viết bốn phần riêng: Style, Output, Suggested technical route, Creative seed, kèm Signature features có thể kiểm chứng (nêu thông số cụ thể như đường cong easing, số khung hình).

## Lưu ý

- Mỗi phim dài đúng 10 giây. Cần dài hơn: ghép nhiều clip hoặc dùng skill khác (`anything2video`, `wtt-code-video-studio`).
- Đây là phim làm từ code, không thay thế việc dựng cảnh quay thật của người dùng.
