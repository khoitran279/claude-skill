# Chọn skill video theo công việc

Tám skill dưới đây đều **làm video bằng code** (Claude viết trang web / mã Remotion / Manim, rồi render từng khung thành MP4). Chúng không dựng cảnh quay thật của bạn. Video review bất động sản từ cảnh quay thật vẫn dựng bằng CapCut hoặc DaVinci Resolve.

Cách đọc: **[FACT]** là điều đã đọc trong SKILL.md/README của skill (cập nhật 2026-12-20). **[ĐỀ XUẤT]** là suy luận của tôi cho công việc của bạn, chưa thử với dữ liệu bất động sản thật.

## Kết luận nhanh

- Video kiến thức dọc 9:16, giọng tiếng Việt: **anything2video** là lựa chọn đầu tiên.
- Muốn xem trước 2–3 hướng rồi mới làm: **xilo-opus-video** hoặc **wtt-code-video-studio**.
- Intro, outro, hook ngắn 10 giây: **mg-styles-15**.
- Dựng review từ cảnh quay thật: không dùng bộ này, giữ CapCut. Chỉ mượn phần viết kịch bản (wtt) và tìm hiệu ứng âm thanh (video-shotcraft).

## Bảng 1. Việc cần làm → skill nên dùng

| # | Công việc | Dùng skill | Dự phòng | Lưu ý |
|---|---|---|---|---|
| 1 | Video kiến thức pháp lý thuê/lưu trú, 15–60 giây, dọc, giọng Việt (kiến thức ~60%) | **anything2video** | wtt-code-video-studio | [FACT] hỗ trợ 9:16, nhiều ngôn ngữ, giọng Edge TTS (cần mạng) hoặc file giọng của bạn, có bước duyệt storyboard. Kiểu hình gợi ý [ĐỀ XUẤT]: `chalkboard`, `kinetic-type`, `anatomy` |
| 2 | Đã thu sẵn giọng của bạn, muốn hoạt hình bao quanh | **dashi-animationstyle** | anything2video (`--voice-file`) | [FACT] nhận m4a/mp3/wav, 7 phong cách, xuất 1920×1080 **ngang**, mở thẳng được trong CapCut/Jianying. Phụ đề tự động đang gắn cứng tiếng Trung (`-l zh`), tiếng Việt phải đưa kèm bản văn bản |
| 3 | Chưa rõ muốn phong cách nào, cần xem trước rồi mới chọn (đúng quy tắc "cho xem 2–3 phương án") | **xilo-opus-video** | wtt-code-video-studio | [FACT] xilo đề xuất 3 phương án, mỗi phương án có ảnh khung chính hoặc bản xem trước vài giây, bạn xác nhận rồi mới làm. wtt đề xuất 5 hướng kèm ghép 4 khung |
| 4 | Intro, outro, logo sting, hook 5–10 giây cho thương hiệu cá nhân | **mg-styles-15** | lemo-opuscar | [FACT] mỗi phim 10 giây, 15 phong cách. [ĐỀ XUẤT] hợp gu tối giản: `09-bauhaus`, `02-line-art`, `12-aurora-glass`; tự đổi bảng màu sang tông trung tính + một điểm nhấn |
| 5 | Mặt bằng căn hộ, cấu tạo, vị trí khu đất dạng hoạt họa | **mg-styles-15** (`03-isometric`) | lemo-opuscar (Exploded Teardown, Satellite Briefing); anything2video (`anatomy`, `diorama`) | [FACT] lemo làm được phim giải thích từ ảnh vệ tinh, quét laser, file CAD. [ĐỀ XUẤT] cần kiểm tra quyền dùng ảnh vệ tinh và bản vẽ trước khi đăng |
| 6 | Video thương hiệu/đời thường mang tính nghệ thuật (nội dung ~20%) | **lemo-opuscar** | huashu-art-motion | [FACT] lemo có phong cách sơn dầu, màu nước, ukiyo-e. huashu có 36 phong cách nghệ thuật + 9 cú pháp hoạt hình giải thích. Xem ảnh mẫu của từng phong cách trước khi chọn |
| 7 | Dựng review bất động sản từ cảnh quay thật | **CapCut / DaVinci** (không dùng bộ này) | wtt-code-video-studio chỉ để viết kịch bản, phân cảnh, phụ đề; video-shotcraft chỉ để tìm/chèn/căn hiệu ứng âm thanh | [FACT] wtt cho phép "chỉ giao kịch bản/phân cảnh/phụ đề". video-shotcraft có chế độ chỉ tìm ứng viên SFX, không render, không tải |
| 8 | Video giới thiệu website, landing page, công cụ tra cứu của bạn | **video-shotcraft** | xilo-opus-video | [FACT] chụp trang thật, 124 thẻ cảnh, mẫu "Ink Press", 3 chế độ làm. Chưa thấy SKILL.md nói rõ hỗ trợ khung dọc, cần hỏi khi bắt đầu |
| 9 | Kênh affiliate (Nhà đẹp, Phụ kiện, Sách): hook to ở giây đầu, phụ đề chạy theo giọng | **mg-styles-15** (`18-hanazi`, dọc 1080×1920) | anything2video (`kinetic-type`, phụ đề dạng dải) | [FACT] hanazi là chữ nổi kiểu show giải trí, đúng nhu cầu hook. Nhớ: kênh này không dùng quy tắc chữ tinh tế của kênh cá nhân, màu theo sản phẩm thật, và skill không thay cảnh quay sản phẩm thật |
| 10 | Học nhịp/phong cách từ một video tham chiếu | **xilo-opus-video** | huashu-art-motion (拆解复刻) | [FACT] cả hai nhận video tham chiếu. [ĐỀ XUẤT] chỉ học phong cách, không sao chép tác phẩm, nhãn hiệu hay nhân vật của người khác |

## Bảng 2. Hồ sơ từng skill

| Skill | Đầu vào | 9:16 | Tiếng Việt | Cần cài thêm khi dùng lần đầu | Mạnh ở | Yếu / cần cân nhắc |
|---|---|---|---|---|---|---|
| **xilo-opus-video** | Ý tưởng, bài viết, kịch bản, trang sản phẩm, mã nguồn, video tham chiếu | Có (hỏi khi bắt đầu) | Chưa ghi hạn chế; Claude tự viết chữ trên hình | python3, ffmpeg, Playwright (`scripts/check_env.py` tự kiểm tra) | Quy trình 3 phương án → xem trước → xác nhận → làm; có brief tái dùng | Skill viết bằng tiếng Trung; mặc định 30 giây, 1920×1080 nếu không nói |
| **lemo-opuscar** | Chủ đề, phong cách, hoặc tư liệu thật (ảnh vệ tinh, CAD, ảnh quét lưu trữ) | Có (README nhắc 1080×1920) | Skill bằng tiếng Anh/Trung; giọng và font cần kiểm tra | Node, ffmpeg, Python; thư viện ~150 MB tự tải về `~/lemo-opuscar` lần đầu; một số phong cách (✦) cần công cụ sinh ảnh riêng | Thư viện phong cách lớn, có cả phong cách "dựng tài liệu lưu trữ", hướng dẫn đạo diễn kỹ | Nặng, nhiều bước; không dùng để cắt video có sẵn của bạn |
| **mg-styles-15** | Chọn 1 trong 15 prompt phong cách | Chỉ `18-hanazi` dọc sẵn; các phong cách khác đổi `Output` thành 1080×1920 | Tự đặt chữ trong prompt | Node 22.12+, ffmpeg, Chrome; `npm install` trong thư viện | Chạy nhanh, mỗi phong cách có prompt + renderer + rubric chấm điểm | Chỉ 10 giây; skill này là lớp bọc tôi viết (repo gốc không có SKILL.md) |
| **dashi-animationstyle** | Giọng đọc 15–60 giây (m4a/mp3/wav/mov) | Chưa thấy hỗ trợ (1920×1080) | Giọng của bạn dùng được; phụ đề tự động gắn tiếng Trung | Node 22, ffmpeg, Chrome (`pipeline/自检.mjs`); whisper tùy chọn | 7 phong cách, làm quanh giọng thật của bạn, mở được trong CapCut | Ngang, ngắn; tài liệu hoàn toàn bằng tiếng Trung |
| **huashu-art-motion** | Chủ đề, kịch bản, video để phân tích | Chưa ghi rõ | Giọng: dùng ghi âm có sẵn hoặc cấu hình riêng | uv, Playwright | Bắt buộc có bảng phân cảnh + kiểm lint trước khi làm, có cổng giao hàng `deliver.py` | Nặng ~74 MB, quy trình chặt, phiên bản "bậc quỹ đạo" cho model yếu hơn |
| **wtt-code-video-studio** | Ý tưởng, bài viết, kịch bản; có thể chỉ giao kịch bản/phân cảnh | Có (nhiều tài liệu nhắc khung dọc) | Giọng mặc định cấu hình trong `voice.local.json`; cần chọn giọng hỗ trợ tiếng Việt | Python, cấu hình giọng riêng | Đề xuất 5 hướng + ghép 4 khung trước khi render; viết kịch bản và đối thoại; giọng cá nhân hóa | Tài liệu tiếng Trung, nhiều tệp tham chiếu |
| **video-shotcraft** | Dự án frontend, URL, ảnh/ghi màn hình | Chưa thấy ghi rõ | Chữ tự đặt | Node, Remotion | Thẻ cảnh điện ảnh, sound design, tìm SFX (Freesound) | Tập trung quảng bá sản phẩm web/phần mềm, không phải bất động sản |
| **anything2video** | Chủ đề, câu chuyện, tài liệu, trang sản phẩm | Có (16:9 hoặc 9:16, 30 fps) | Có (nhiều ngôn ngữ; Edge TTS, MiniMax, OpenAI, ElevenLabs hoặc file giọng) | `npm ci --prefix template`, `uv sync --project template` (Remotion, nặng); ffmpeg | 23 phong cách (8 "thế giới" hình ảnh), duyệt storyboard trước khi render, kiểm tra chất lượng | Nặng nhất (~135 MB); phong cách thiên về Trung Quốc/lịch sử một phần |

## Ghi chú về tên "Archival Doc"

Repo bạn đưa là `solplum/anything2video`. Trong repo không có phong cách tên "Archival Doc"; gần nhất là phong cách `archival-parallax` (史画视差: tranh lịch sử chuyển động thị sai). Skill được cài dưới tên **anything2video**. Nếu bạn muốn một skill khác thì cho tôi biết.

## Trước khi render bất kỳ video nào bằng bộ này

1. Làm ảnh tĩnh (still) có chữ tiếng Việt có dấu và kiểm tra font, chữ không được vỡ dấu.
2. Dùng giọng đọc, nhạc, ảnh, phông chữ có quyền sử dụng. Với dữ liệu vệ tinh, bản vẽ, ảnh dự án của người khác, kiểm tra giấy phép trước khi đăng.
3. Số liệu pháp lý, giá, thông tin căn nhà đưa vào video phải đúng văn bản hiện hành và đã được bạn kiểm tra; skill chỉ vẽ ra hình, không xác minh nội dung.
