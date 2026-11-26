# KHAI BÁO SỬ DỤNG CÔNG CỤ AI

- **Sinh viên:** Nguyễn Đức Phước
- **MSSV:** 2374802010402
- **Track:** SE
- **Luồng:** L2 – Tiếp nhận và phân loại yêu cầu bảo hành
- **Ngày:** 03/10/2026

## Bảng khai báo sử dụng AI

| Công cụ AI | Dùng vào việc gì | Áp dụng ở phần nào | Cách kiểm chứng |
| --- | --- | --- | --- |
| ChatGPT | Hỗ trợ phân tích phạm vi nghiệp vụ và xây dựng User Story | `docs/srs.md` – User Story và tiêu chí GWT | Đã đọc lại từng User Story và đối chiếu với phạm vi luồng L2 |
| ChatGPT | Hỗ trợ xây dựng Use Case, luồng chính và luồng ngoại lệ | `docs/srs.md`; `docs/usecase.drawio` | Đã kiểm tra Actor, Use Case, ranh giới hệ thống và đối chiếu với đặc tả |
| ChatGPT | Hỗ trợ đề xuất FR và NFR | `docs/srs.md` – phần yêu cầu hệ thống | Đã đọc lại và đối chiếu FR/NFR với User Story và Use Case |
| ChatGPT | Hỗ trợ xây dựng bảng truy vết | `docs/srs.md` – bảng truy vết | Đã kiểm tra từng FR có liên kết với User Story, Use Case, dữ liệu và Test Case |
| ChatGPT | Hỗ trợ xây dựng hợp đồng API | `docs/api-contract.md` | Đã đọc lại endpoint, HTTP method, Request/Response và đối chiếu với chức năng L2 |
| ChatGPT | Hỗ trợ cấu trúc tài liệu và thao tác Git | Các file trong `docs/` và quá trình commit | Đã kiểm tra lại file, `git status`, commit và push lên repository cá nhân |
| ChatGPT | Hỗ trợ đề xuất sơ đồ kiến trúc và lập luận lựa chọn công nghệ theo NFR | `docs/architecture.drawio`, `docs/architecture-decisions.md` | Đối chiếu thành phần kiến trúc và mã NFR với `docs/srs.md`; kiểm tra sơ đồ mở được bằng draw.io |
| ChatGPT | Hỗ trợ thiết kế ERD gồm 5 bảng, khóa chính, khóa ngoại và quan hệ dữ liệu | `docs/erd.drawio` | Mở sơ đồ bằng draw.io, kiểm tra các bảng, quan hệ và đối chiếu với SRS |
| ChatGPT | Hỗ trợ viết SQL DDL skeleton cho MySQL | `docs/database.sql` | Đối chiếu tên bảng, tên trường, kiểu dữ liệu và ràng buộc với ERD; chưa xác nhận chạy SQL thành công |
| ChatGPT (công cụ tạo ảnh AI) | Hỗ trợ tạo bản nháp wireframe gồm 3 màn hình cho luồng L2 | `docs/wireframe.png` | Mở ảnh kiểm tra đủ 3 màn hình; tiếp tục rà soát tính thống nhất với ERD và SRS |

## Cam kết

## Bổ sung khai báo AI – Buổi 10 (24/10/2026)

| Công cụ AI | Dùng vào việc gì | Áp dụng ở phần nào | Cách kiểm chứng |
| --- | --- | --- | --- |
| ChatGPT | Hỗ trợ xây dựng Entity, Repository, Controller và Service cho chức năng tiếp nhận phiếu bảo hành | `backend/src/main/java/com/mekongmobile/backend/` | Chạy Backend, gọi API và kiểm tra dữ liệu phiếu bảo hành được lưu trong MySQL |
| ChatGPT | Hỗ trợ xây dựng giao diện React gồm danh sách phiếu, tiếp nhận thiết bị và chi tiết phiếu | `src/pages/`, `src/App.jsx`, các file CSS | Mở ứng dụng trên trình duyệt và kiểm tra hoạt động của 3 màn hình |
| ChatGPT | Hỗ trợ viết API Client, Custom Hook và xử lý trạng thái Loading, Empty, Error | `src/api/`, `src/hooks/`, `src/components/` | Kiểm tra việc gọi API thật, hiển thị dữ liệu và xử lý trạng thái giao diện |
| ChatGPT | Hỗ trợ xây dựng Unit Test bằng JUnit và Mockito | `backend/src/test/java/com/mekongmobile/backend/services/TicketServiceTest.java` | Chạy `mvnw.cmd test`, xác nhận tổng cộng 7 test PASS, 0 failures, 0 errors |
| ChatGPT | Hỗ trợ phân tích lỗi khởi tạo Spring Boot khi chạy test | `BackendApplicationTests`, cấu hình kết nối MySQL | Thiết lập biến môi trường `DB_PASSWORD`, chạy lại test và xác nhận `BUILD SUCCESS` |
| ChatGPT | Hỗ trợ kiểm tra quy trình End-to-End, cập nhật README và thao tác Git | `README.md`, `docs/e2e-ticket-list.png`, lịch sử Git | Tạo phiếu bảo hành thành công, tải lại trang để kiểm tra dữ liệu, đối chiếu commit và ảnh minh chứng |

**Kết quả kiểm chứng Buổi 10:** Đã thực hiện luồng tiếp nhận phiếu bảo hành trên giao diện React, kết nối Backend Spring Boot và MySQL thành công. Chạy toàn bộ 7 bài kiểm thử với kết quả `BUILD SUCCESS`.

## Bổ sung khai báo AI - BT3: Kiểm thử và đóng gói prototype

| Công cụ AI | Dùng vào việc gì | Áp dụng ở phần nào | Cách kiểm chứng |
|---|---|---|---|
| ChatGPT | Hỗ trợ xây dựng kế hoạch kiểm thử và các trường hợp kiểm thử API | `docs/test-plan.md`, `docs/test-report.md` | Trực tiếp thực hiện 12 test case bằng Postman, kiểm tra HTTP status, response và lưu ảnh minh chứng |
| ChatGPT | Hỗ trợ phân tích nguyên nhân và đề xuất phương án sửa lỗi BUG-01, BUG-02, BUG-03 | Backend, `docs/bug-log.md` | Kiểm tra mã nguồn, thực hiện sửa lỗi và gọi lại API để xác nhận kết quả |
| ChatGPT | Hỗ trợ xây dựng cấu hình đóng gói ứng dụng bằng Docker | Dockerfile, `docker-compose.yml`, `.env.example`, `data/mysql/` | Trực tiếp build và chạy Docker Compose, kiểm tra container, API và giao diện |
| ChatGPT | Hỗ trợ xử lý lỗi kết nối MySQL khi chạy kiểm thử Maven trong Docker | Backend, `docs/test-report.md` | Chạy lại Maven và xác nhận 7 tests, 0 failures, 0 errors, BUILD SUCCESS |
| ChatGPT | Hỗ trợ xây dựng tài liệu triển khai và checklist bảo mật | `docs/deployment-guide.md`, `docs/checklist-bao-mat.md` | Đối chiếu với cấu hình thực tế và kết quả kiểm thử, ghi nhận các hạn chế chưa triển khai |

## Bổ sung khai báo AI - Sửa bài BT3 (26/11/2026)

| Công cụ AI | Dùng vào việc gì | Áp dụng ở phần nào | Cách kiểm chứng |
|---|---|---|---|
| ChatGPT | Hỗ trợ phân tích phản hồi của giảng viên và lập kế hoạch sửa bài | Hồ sơ BT3 | Đối chiếu các nội dung cần sửa với phản hồi của giảng viên |
| ChatGPT | Hỗ trợ xác định nguyên nhân và phương án sửa BUG-04 | `.env.example`, `docker-compose.yml` | Kiểm tra cấu hình Docker Compose và trực tiếp triển khai lại bằng hai lệnh trên bản clone cục bộ độc lập |
| ChatGPT | Hỗ trợ rà soát và hoàn thiện tài liệu API tiếng Anh | `docs/api-docs/README.md` | Đối chiếu ba Controller và các Service thực tế, xác nhận tài liệu bao phủ 12/12 endpoint |
| ChatGPT | Hỗ trợ cập nhật hướng dẫn triển khai bằng hai lệnh | `README.md`, `docs/deployment-guide.md` | Trực tiếp chạy Docker Compose, kiểm tra MySQL healthcheck, Backend, Frontend và API |
| ChatGPT | Hỗ trợ soạn thảo, chỉnh sửa và đồng bộ tài liệu kiểm thử | `docs/test-report.md`, `docs/bug-log.md` | Đối chiếu kết quả CMD, HTTP response, commit sửa lỗi và ảnh minh chứng |
| ChatGPT | Hỗ trợ rà soát bảo mật và kiểm tra Git | `docs/checklist-bao-mat.md`, `.gitignore` | Trực tiếp chạy git check-ignore, git ls-files và git log để kiểm tra file .env |
| ChatGPT | Hỗ trợ sửa định dạng Markdown và cung cấp lệnh PowerShell | Các tài liệu trong `docs/` | Trực tiếp thực hiện lệnh và kiểm tra kết quả trên máy cá nhân |
| ChatGPT | Hỗ trợ soạn thảo nội dung khai báo sử dụng AI | `docs/ai-disclosure.md` | Đọc lại và đối chiếu với quá trình sử dụng AI thực tế |

### Phạm vi trách nhiệm và kiểm chứng

AI được sử dụng để hỗ trợ phân tích, đề xuất giải pháp, cung cấp mã nguồn, câu lệnh, soạn thảo và chỉnh sửa tài liệu.

Sinh viên trực tiếp thực hiện các thao tác trên máy tính, kiểm tra mã nguồn, chạy hệ thống, thực hiện kiểm thử và lưu minh chứng thực tế.

Các kết quả PASS được ghi nhận dựa trên kết quả kiểm thử thực tế, không sử dụng kết quả giả lập do AI tạo ra để thay thế minh chứng.

Sinh viên chịu trách nhiệm kiểm tra tính chính xác của nội dung do AI hỗ trợ trước khi nộp bài.

## Khai báo sử dụng AI - Kiểm thử phiên bản bàn giao v1.0

- Ngày thực hiện: 26/11/2026.
- Công cụ AI: ChatGPT (OpenAI).
- Mục đích: Hỗ trợ hoàn thiện và kiểm thử phiên bản bàn giao BT3.

| STT | Nội dung sử dụng AI | Cách sinh viên kiểm chứng |
| --- | --- | --- |
| 1 | Hướng dẫn tạo và push tag v1.0 | Trực tiếp thực hiện lệnh Git và kiểm tra kết quả CMD |
| 2 | Hướng dẫn xác minh tag và commit | Sử dụng git ls-remote để kiểm tra repository từ xa |
| 3 | Hướng dẫn clone phiên bản v1.0 | Clone trực tiếp từ GitHub vào thư mục kiểm thử mới |
| 4 | Hướng dẫn triển khai bằng hai lệnh | Trực tiếp chạy lệnh trên Windows CMD, không chỉnh sửa cấu hình |
| 5 | Hỗ trợ phân tích trạng thái Docker | Kiểm tra kết quả docker compose ps |
| 6 | Hỗ trợ kiểm thử API | Trực tiếp sử dụng curl và đối chiếu HTTP Status, JSON |
| 7 | Hỗ trợ đánh giá giao diện | Mở trình duyệt, kiểm tra dữ liệu và chụp ảnh thực tế |
| 8 | Hỗ trợ tổng hợp kết quả kiểm thử | Đối chiếu với kết quả CMD và ảnh minh chứng |
| 9 | Hỗ trợ cập nhật tài liệu | Sinh viên kiểm tra, chỉnh sửa và lưu tài liệu trong repository |

### Kết quả đã kiểm chứng

- Tag v1.0 tồn tại trên GitHub và trỏ đúng commit 931f36a.
- Triển khai thành công bằng đúng hai lệnh sau khi clone.
- Kiểm thử triển khai: 10/10 tiêu chí PASS.
- BUG-04 được xác nhận khắc phục trên phiên bản bàn giao.
- Ảnh minh chứng được chụp từ giao diện thực tế.

### Giới hạn và trách nhiệm

AI hỗ trợ đề xuất lệnh, phân tích kết quả và soạn thảo tài liệu. Sinh viên trực tiếp thực hiện các thao tác Git, Docker, kiểm thử API và kiểm tra giao diện.

Trong quá trình thực hiện BT3, AI từng đưa ra hướng dẫn chưa đầy đủ về nội dung PDF cần nộp. Sau khi nhận phản hồi của giảng viên, sinh viên đã rà soát lại yêu cầu và thực hiện bổ sung.

Không sử dụng AI để tạo giả kết quả kiểm thử hoặc ảnh minh chứng.

Sinh viên chịu trách nhiệm kiểm tra tính chính xác của nội dung, mã nguồn, tài liệu và sản phẩm bàn giao.


## Cam kết

Tôi xác nhận đã đọc, hiểu và chịu trách nhiệm về toàn bộ nội dung nộp.

**Họ tên:** Nguyễn Đức Phước  
**MSSV:** 2374802010402  
**Ngày:** 26/11/2026