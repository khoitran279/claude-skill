---
name: video-pipeline
description: Quy trình làm video nhiều công cụ của người dùng (môi giới bất động sản, tiếng Việt). ChatGPT (Codex CLI) viết kịch bản, Grok và Muse tạo ảnh và video, Claude kiểm tra từng bước theo checklist của kênh. Hai quy trình tách biệt - kênh cá nhân bất động sản và kênh TikTok affiliate. Dùng khi người dùng bảo làm video, lên kịch bản, tạo ảnh/clip, hoặc nhờ kiểm tra video theo quy trình.
---

# video-pipeline

Claude điều phối và kiểm tra. Công cụ khác làm phần việc đã giao. Việc pháp lý, giá, thông tin căn nhà, kết luận cuối: Claude tự làm, không giao.

## 0. Hỏi làm rõ trước khi bắt đầu

Mỗi video mới hỏi (đừng giả định): kênh nào (cá nhân hay affiliate), mục tiêu, đối tượng, nền tảng, độ dài, tài liệu đầu vào (ảnh/video thật, thông tin căn nhà hoặc sản phẩm). Giá, pháp lý, thông tin căn nhà người dùng chưa nói thì hỏi hoặc ghi "cần kiểm tra". Không đưa số giấy tờ, số tài khoản, chi tiết gia đình vào prompt gửi công cụ khác hay vào sản phẩm.

## 1. Vai trò

| Bước | Ai làm | Lệnh |
|---|---|---|
| Kịch bản | ChatGPT qua Codex | `codex exec --skip-git-repo-check -s read-only "<yêu cầu>"` |
| Ảnh, video | Grok (thử trước) | `grok -p "<yêu cầu>" --allow imagine --allow image_gen` chạy trong thư mục đầu ra riêng |
| Ảnh, video | Muse | `muse exec "<yêu cầu>"` (cần đã đăng nhập và có thanh toán) |
| Duyệt mỗi bước | Claude | checklist ở mục 3 |

Không biết trước công cụ tạo ảnh/video đã dùng được chưa: chạy thử một yêu cầu nhỏ trước. Nếu lỗi (hết hạn mức HTTP 429, chưa thanh toán, chưa đăng nhập), báo người dùng và đề xuất dùng công cụ tạo ảnh/video đã kết nối trong phiên (Creative Claw, ElevenLabs, vidIQ, Canva) hoặc để người dùng tự dựng bằng CapCut/Canva. Không tự chuyển công cụ trả phí mà không hỏi.

Đăng nhập nằm trong container tạm, phiên mới phải đăng nhập lại: `codex login --device-auth`, `grok login --device-auth`, `muse login`. Người dùng duyệt mã trên trình duyệt. Không xin người dùng dán mã xác thực vào chat.

## 2. Luồng

1. Hỏi làm rõ (mục 0).
2. Gửi Codex bản yêu cầu kịch bản, kèm toàn bộ quy tắc kênh (mục 3) để nó viết đúng ngay từ đầu.
3. **Cổng 1**: Claude kiểm tra kịch bản theo checklist. Sai thì trả lại Codex kèm danh sách lỗi cụ thể, tối đa 2 vòng, rồi tự sửa hoặc báo người dùng.
4. Tạo ảnh/video theo kịch bản đã duyệt (Grok, Muse).
5. **Cổng 2**: Claude xem từng ảnh/clip (đọc file, xem khung hình) theo checklist hình ảnh.
6. Báo cáo cho người dùng: bảng từng mục checklist đạt / không đạt / không kiểm tra được, kèm lý do. Nói rõ phần nào là FACT (đã xem), phần nào là suy luận.

Cổng kiểm tra chỉ ghi "đạt" khi đã xem sản phẩm thật. Không đạt thì nói thẳng, không làm mềm.

## 3. Checklist theo kênh

### 3A. Kênh cá nhân bất động sản (TikTok, Facebook)

Kịch bản:
- Có đủ: đối tượng, nỗi đau, hook, cấu trúc, lời kêu gọi hành động.
- Phân loại nội dung: kiến thức (khoảng 60%), đời thường và thương hiệu (20%), bán hàng trực tiếp (20%) trong kế hoạch nhiều video.
- Hook bằng hình ảnh hoặc câu hỏi mạnh trước, rồi đến lời.
- Người dùng xuất hiện trước máy, nói ngắn, tự nhiên.
- Có nhắc luật thì ghi số hiệu văn bản, điều khoản, ngày hiệu lực; chưa kiểm tra được bản mới nhất thì ghi rõ. Giá, thông tin căn nhà chưa có thì ghi "cần kiểm tra".

Hình ảnh và dựng:
- Khung 9:16 (1080×1920). Facebook Feed: 4:5 (1080×1350) hoặc 1:1, căn lại từ bản gốc 9:16.
- Nhịp nhanh, mỗi cảnh khoảng 1–1.5 giây. Chuyển cảnh bằng chuyển động (whip pan, zoom, drone, cắt theo nhạc), không hiệu ứng lòe loẹt.
- Xen cảnh người dùng với cảnh không gian không có người.
- Tông trung tính, trầm (bê tông, đá, gỗ, đen–trắng, ánh sáng tự nhiên), giảm bão hòa, đẩy đen. Tối đa một điểm nhấn màu (đỏ cam) cho một cảnh hoặc chi tiết, không lặp thành hệ thống.
- Chữ ít và tinh tế: mỗi đoạn tối đa một dòng, serif hoặc sans mảnh, cỡ vừa. Không sticker, không chữ màu lớn, không animate dày.

### 3B. Kênh TikTok affiliate (Nhà đẹp, Phụ kiện, Sách)

Tách hoàn toàn khỏi kênh cá nhân. Không áp dụng gu thẩm mỹ và quy tắc chữ của 3A. Mục tiêu duy nhất: giữ người xem và ra đơn.

- Giây đầu: hook to, rõ, giữa màn hình. Có phụ đề chạy theo giọng đọc.
- Màu theo sản phẩm thật. Ảnh/clip do AI tạo không được làm sai hình dáng, màu, thông số của sản phẩm thật; đối chiếu với ảnh thật người dùng cung cấp.
- Kịch bản nói như người thật chia sẻ với người thật: nỗi đau cụ thể, có cảm xúc, có lý do mua ngay. Không viết kiểu mô tả sản phẩm.
- Pháp lý: không nói sai công dụng, không chứng thực giả (không bịa lời khen, người dùng thử, số liệu), không hàng nhái.
- Trước khi tự động hóa một định dạng mới, đưa người dùng xem 2–3 phương án để chọn.

## 4. Lưu ý

- Gửi cho công cụ khác chỉ phần cần thiết. Không gửi thông tin khách hàng, giấy tờ, chi tiết gia đình.
- Công cụ khác có thể viết sai luật hoặc bịa số. Mọi con số, trích dẫn luật, tên người trong kịch bản: Claude kiểm tra lại hoặc đánh dấu "cần kiểm tra".
- Quy tắc kênh lấy từ tùy chọn của người dùng. Người dùng sửa quy tắc thì cập nhật file này.
