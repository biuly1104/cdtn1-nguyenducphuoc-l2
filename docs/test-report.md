# TEST REPORT – BÁO CÁO KẾT QUẢ KIỂM THỬ



## 1. Thông tin chung



- **Dự án:** Smart CRM – Mekong Mobile

- **Luồng:** L2 – Tiếp nhận và phân loại yêu cầu bảo hành

- **Track:** SE

- **Sinh viên:** Nguyễn Đức Phước

- **MSSV:** 2374802010402

- **Giai đoạn:** Buổi 14 – Kiểm thử hệ thống



## 2. Môi trường kiểm thử



- Backend: Java 17, Spring Boot

- Frontend: React, Vite

- Database: MySQL 8.0

- Công cụ: Postman, Google Chrome, JUnit, Maven

- Backend URL: `http://localhost:8080`

- Frontend URL: `http://localhost:5173`



## 3. Bảng kết quả kiểm thử



| ID | Nhóm kiểm thử | Priority | Chức năng / Bước thực hiện | Kết quả mong đợi | Kết quả thực tế | Trạng thái | Minh chứng |
|---|---|---|---|---|---|---|---|
| TC01 | Happy Path | High | Danh sách phiếu — GET `/api/tickets` | HTTP 200, trả về danh sách | HTTP 200 OK, JSON chứa ticketId=1 | PASS | `docs/screenshots/TC01.png` |
| TC02 | Happy Path | High | Chi tiết phiếu — GET `/api/tickets/1` | HTTP 200, trả về thông tin phiếu | HTTP 200 OK, JSON có ticketId=1, khớp TC01 | PASS | `docs/screenshots/TC02.png` |
| TC03 | Happy Path | High | Tạo phiếu — POST `/api/tickets` với customerId=2, categoryId=1 và thông tin iPhone 13 hợp lệ | HTTP 201, tạo phiếu mới | HTTP 201 Created, ticketId=6, status=MOI_TIEP_NHAN | PASS | `docs/screenshots/TC03.png` |
| TC04 | Happy Path | High | Cập nhật phiếu — PUT `/api/tickets/6` với categoryId=1, description mới, priority=TRUNG_BINH | HTTP 200, cập nhật dữ liệu | HTTP 200 OK, ticketId=6, description và priority được cập nhật | PASS | `docs/screenshots/TC04.png` |
| TC05 | Happy Path | High | Xóa phiếu — DELETE `/api/tickets/6` | HTTP 204, xóa phiếu thử nghiệm | HTTP 204 No Content, response body trống | PASS | `docs/screenshots/TC05.png` |
| TC06 | Invalid Input / Reproducibility | Medium | Phiếu không tồn tại — GET `/api/tickets/999999`; chạy lại cùng yêu cầu | HTTP 404, thông báo không tìm thấy, kết quả nhất quán | Cả hai lần đều HTTP 404, thông báo "Khong tim thay phieu bao hanh", không có stack trace | PASS (Retest) | `docs/screenshots/TC06.png`, `docs/screenshots/TC06-Retest.png` |
| TC07 | Invalid Input | High | Thiếu deviceName — POST `/api/tickets` với customerId=2, categoryId=1 | HTTP 400, không tạo phiếu | HTTP 400, thông báo "Thong tin thiet bi va mo ta loi khong duoc de trong" | PASS | `docs/screenshots/TC07.png` |
| TC08 | Boundary | High | Giới hạn description — POST `/api/tickets` với 1000 và 1001 ký tự | 1000 ký tự: HTTP 201; 1001 ký tự: HTTP 400 | 1000 ký tự: HTTP 201; 1001 ký tự: HTTP 400 | PASS | `docs/screenshots/TC08-1000.png`, `docs/screenshots/TC08.png` |
| TC09 | Invalid Input | Medium | Priority không hợp lệ — POST `/api/tickets` với priority=RAT_CAO | HTTP 400, từ chối dữ liệu | HTTP 400, thông báo "Muc uu tien khong hop le" | PASS | `docs/screenshots/TC09.png` |
| TC10 | Security / Data Quality | High | Không tiết lộ stack trace — GET `/api/tickets/999999` sau khi sửa BUG-01 | HTTP 404, không lộ Java stack trace | HTTP 404, JSON không chứa trường trace | PASS (Retest) | `docs/screenshots/TC10.png` |
| TC11 | Invalid Input | Medium | Serial Number trống — POST `/api/tickets` với serialNumber="" | HTTP 400, từ chối tạo phiếu | HTTP 400 Bad Request, JSON không chứa trace | PASS | `docs/screenshots/TC11.png` |
| TC12 | Invalid Input | High | Customer ID không tồn tại — POST `/api/tickets` với customerId=999999 | HTTP 404, từ chối tạo phiếu | HTTP 404 Not Found, JSON không chứa trace | PASS | `docs/screenshots/TC12.png` |

## 3.1. Kiểm thử tái lập (Reproducibility)

**Test case được chạy lại:** TC06 — Kiểm tra phiếu bảo hành không tồn tại.

- **Lần chạy lại:** Gửi yêu cầu `GET http://localhost:8080/api/tickets/999999` bằng Postman.
- **Kết quả mong đợi:** HTTP 404 Not Found, có thông báo không tìm thấy phiếu bảo hành và không tiết lộ Java stack trace.
- **Kết quả thực tế:** HTTP 404 Not Found, JSON trả về `status: 404`, `error: "404_NOT_FOUND"`, `message: "Khong tim thay phieu bao hanh"`, không có Java stack trace.
- **Trạng thái:** PASS (Retest).
- **Minh chứng:** `docs/screenshots/TC06-Retest.png`.

**Kết luận:** TC06 cho kết quả nhất quán khi chạy lại. Nhóm kiểm thử tái lập đã có minh chứng thực tế. Đây là lần chạy lại của TC06, không tính thêm test case mới.

**Tổng số test case độc lập vẫn là 12; PASS: 12; FAIL: 0.**


## 4. Tổng hợp kết quả



| Chỉ số | Kết quả |
|---|---|
| Tổng số test case dự kiến | 12 |
| Đã thực hiện | 12 |
| PASS | 12 |
| FAIL | 0 |
| Chưa chạy | 0 |



## 5. Danh sách lỗi phát hiện



Các lỗi thực tế sẽ được ghi trong `docs/bug-log.md`, kèm mức độ nghiêm trọng, cách tái hiện, kết quả sửa lỗi và commit liên quan.



## 6. Kết luận

Đã thực hiện 12 test case kiểm thử API cho luồng L2 - Tiếp nhận và phân loại yêu cầu bảo hành.

- Tổng số test case: 12.
- PASS: 12.
- FAIL: 0.
- Chưa chạy: 0.
- Tỷ lệ PASS: 100%.

Các test case bao gồm luồng đúng, giá trị biên, dữ liệu không hợp lệ, bảo mật/chất lượng dữ liệu và kiểm thử tái lập.

Kiểm thử tái lập TC06 đã thành công, có minh chứng tại `docs/screenshots/TC06-Retest.png`. Lần kiểm thử lại này không được tính thêm vào tổng số 12 test case độc lập.

### Kết quả kiểm thử tự động

- Tests run: 7.
- Failures: 0.
- Errors: 0.
- Skipped: 0.
- BUILD SUCCESS.

### Kết quả sửa lỗi

| Mã lỗi | Mức độ | Trạng thái | Retest |
|---|---|---|---|
| BUG-01 | Major | Fixed | PASS |
| BUG-02 | Minor | Fixed | PASS |
| BUG-03 | Major | Fixed | PASS |
| BUG-04 | Major | Fixed | PASS |

- Tổng số lỗi ghi nhận: 4.
- Major: 3.
- Minor: 1.
- Đã sửa và kiểm thử lại thành công: 4/4.
- Chưa sửa: 0.

BUG-01, BUG-02 và BUG-03 được ghi nhận trong các đợt kiểm thử trước đó.

BUG-04 được bổ sung sau phản hồi của giảng viên về lỗi thiếu biến môi trường khi triển khai Docker Compose. Lỗi đã được sửa và kiểm thử lại thành công ngày 26/11/2026.

Chi tiết: [Bug Log](bug-log.md).

### Đánh giá

Prototype đáp ứng các trường hợp kiểm thử đã thực hiện trong phạm vi luồng L2.

Kết quả kiểm thử không đồng nghĩa với việc hệ thống đã đạt mức an toàn để triển khai production. Các hạn chế về xác thực, phân quyền và HTTPS được ghi nhận trong [Checklist bảo mật](checklist-bao-mat.md).

Các kết quả trên được ghi nhận từ những đợt kiểm thử trước đó. Kết quả kiểm thử triển khai lại ngày 26/11/2026 được trình bày riêng tại mục 9.



## 7. Kiểm thử tự động bằng Maven (BT3)

- Môi trường: Docker, Maven 3.9, Java 17, MySQL 8.0.
- Mã nguồn: Bản clone sạch từ GitHub.
- Kết nối CSDL: `jdbc:mysql://db:3306/mekong_mobile` qua mạng Docker.
- Bộ kiểm thử:
  - `BackendApplicationTests`: 1 PASS.
  - `TicketServiceTest`: 6 PASS.
- Tổng kết: **7 tests, 0 failures, 0 errors, 0 skipped**.
- Kết quả Maven: **BUILD SUCCESS**.
- Minh chứng: `docs/screenshots/bt3-maven-7-tests-pass.png`.

Lần chạy Maven đầu tiên thất bại do container kiểm thử chưa được cấu hình kết nối MySQL. Sau khi bổ sung mạng Docker, URL CSDL và biến môi trường, toàn bộ 7 bài kiểm thử đã PASS.

## 8. Kiểm thử triển khai từ bản clone sạch (BT3)

- Nguồn: Repository GitHub, nhánh `main`, commit `47d2e15`.
- Thư mục kiểm thử: `C:\Users\phuoc\bt3-clean-test`.
- Docker Compose project: `bt3_clean_test`.
- MySQL: Tạo volume mới `bt3_clean_test_mysql_data`, trạng thái Healthy.
- Backend và frontend: Build và khởi động thành công.
- API kiểm tra: `GET http://localhost:3001/api/tickets`.
- Kết quả: **HTTP 200**, trả về hai phiếu mẫu `DEMO-TICKET-001` và `DEMO-TICKET-002`.
- Giao diện: `http://localhost:3001` hiển thị danh sách hai phiếu bảo hành.
- Minh chứng: `docs/screenshots/bt3-clean-clone-success.png`.

**Kết luận:** Prototype đã triển khai thành công từ bản clone GitHub với cơ sở dữ liệu MySQL riêng và dữ liệu mẫu được khởi tạo tự động.

## 9. Kiểm thử lại quy trình triển khai - 26/11/2026

### 9.1. Mục tiêu

Xác nhận prototype có thể triển khai bằng hai lệnh Docker Compose mà không cần cấu hình biến môi trường thủ công.

### 9.2. Môi trường kiểm thử

- Hệ điều hành: Windows.
- Công cụ: Docker Desktop, Docker Compose, CMD, curl và trình duyệt.
- Mã nguồn cơ sở: commit `504e258`.
- Thư mục kiểm thử: `C:\Users\phuoc\bt3-retest`.
- Docker Compose project: `bt3-retest`.
- MySQL volume: `bt3-retest_mysql_data`.
- File `.env.example` đã được cập nhật và sao chép vào bản clone cục bộ trước khi kiểm thử.

### 9.3. Quy trình thực hiện

Tại thư mục gốc của bản clone, thực hiện:

```cmd
copy .env.example .env
docker compose up -d
```

Không chỉnh sửa thủ công file `.env`.

Kiểm tra trạng thái container và API:

```cmd
docker compose ps
curl.exe -i http://localhost:3000/api/tickets
curl.exe -i http://localhost:3000/api/issue-categories
```

Truy cập giao diện tại http://localhost:3000.

### 9.4. Kết quả kiểm thử

| Hạng mục | Kết quả mong đợi | Kết quả thực tế | Trạng thái |
|---|---|---|---|
| Tạo file .env | Sao chép thành công | Không cần chỉnh sửa | PASS |
| Docker Compose | Khởi động thành công | Không báo thiếu biến môi trường | PASS |
| MySQL | Healthy | Healthy | PASS |
| Backend | Running | Hoạt động tại cổng 8080 | PASS |
| Frontend | Running | Hoạt động tại cổng 3000 | PASS |
| GET /api/tickets | HTTP 200 | HTTP 200, hai phiếu mẫu | PASS |
| GET /api/issue-categories | HTTP 200 | HTTP 200, ba danh mục lỗi | PASS |
| Giao diện | Hiển thị dữ liệu mẫu | Hiển thị hai phiếu bảo hành | PASS |

### 9.5. Minh chứng

![Minh chứng kiểm thử triển khai bằng hai lệnh](screenshots/bt3-retest-two-command-success.png)

### 9.6. Kết luận

Lỗi thiếu biến môi trường khi triển khai bằng Docker Compose đã được khắc phục.

Prototype đã khởi động thành công bằng hai lệnh trên môi trường kiểm thử độc lập, với Docker network và MySQL volume mới.

Kết quả kiểm thử triển khai này được ghi nhận riêng, không cộng vào tổng số 12 test case API hoặc 7 bài kiểm thử Maven trước đó.

Bản phát hành chính thức tag v1.0 cần được kiểm thử riêng sau khi commit và push lên GitHub.


## 10. Kiểm thử hồi quy - 26/11/2026

### 10.1. Kiểm thử tự động Maven

- Môi trường: Docker Compose độc lập (bt3-retest).
- BackendApplicationTests: 1/1 PASS.
- TicketServiceTest: 6/6 PASS.
- Tổng số test: 7.
- Failures: 0.
- Errors: 0.
- Skipped: 0.
- Thời gian thực hiện: 02 phút 25 giây.
- Kết quả: BUILD SUCCESS.

**Minh chứng:**

![Kết quả kiểm thử lại Maven](screenshots/bt3-retest-maven-7-tests-pass.png)

### 10.2. Kiểm thử hồi quy BUG-03

| Thao tác | Mong đợi | Thực tế | Kết quả |
|---|---|---|---|
| DELETE /api/customers/101 | HTTP 409 | HTTP 409 | PASS |
| GET /api/customers/101 | HTTP 200, khách hàng vẫn tồn tại | HTTP 200, customerId = 101 | PASS |
| Kiểm tra phản hồi lỗi | Không lộ Java stack trace | Không phát hiện stack trace | PASS |

**Minh chứng:**

![Kết quả kiểm thử lại BUG-03](screenshots/bt3-retest-bug03-pass.png)

### 10.3. Kết luận kiểm thử hồi quy

- Bộ kiểm thử tự động: 7/7 PASS.
- BUG-03 không tái xuất hiện trong trường hợp kiểm thử.
- Dữ liệu khách hàng được bảo toàn sau khi thao tác DELETE bị từ chối.
- Các kết quả kiểm thử hồi quy được ghi nhận riêng, không cộng dồn vào 12 test case API ban đầu.
- Phiên bản bàn giao từ tag v1.0 vẫn cần được kiểm thử riêng.

## 11. Kết quả kiểm thử triển khai từ tag v1.0

### 11.1. Thông tin kiểm thử

- Ngày kiểm thử: 26/11/2026.
- Phiên bản bàn giao: v1.0.
- Commit: 931f36a0209873db6e74001bebfc4eb5c7bc0294.
- Nguồn: GitHub repository.
- Môi trường: Windows, Docker Desktop, CMD và Chrome.
- Thư mục kiểm thử: bt3-v1-release-test.
- Cơ sở dữ liệu: MySQL 8.0 với volume mới.

### 11.2. Quy trình triển khai

Clone trực tiếp phiên bản v1.0 từ GitHub:

```bash
git clone --branch v1.0 https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2.git
```

Sau khi vào thư mục vừa clone, thực hiện đúng hai lệnh triển khai trên Windows CMD:

```cmd
copy .env.example .env
docker compose up -d
```

Không chỉnh sửa mã nguồn, biến môi trường hoặc cấu hình Docker sau khi clone.

### 11.3. Kết quả kiểm thử

| STT | Nội dung kiểm thử | Kết quả thực tế | Đánh giá |
| --- | --- | --- | --- |
| 1 | Xác minh tag v1.0 | Tồn tại trên GitHub và trỏ đúng commit | PASS |
| 2 | Clone từ GitHub | Clone thành công | PASS |
| 3 | Sao chép file môi trường | 1 file(s) copied | PASS |
| 4 | Docker Compose | Running 7/7, không thiếu biến môi trường | PASS |
| 5 | MySQL | Up (healthy), volume mới | PASS |
| 6 | Backend | Up, port 8080 | PASS |
| 7 | Frontend | Up, port 3000 | PASS |
| 8 | GET /api/tickets | HTTP 200, trả về 2 phiếu mẫu | PASS |
| 9 | GET /api/issue-categories | HTTP 200, trả về 3 danh mục lỗi | PASS |
| 10 | Giao diện danh sách phiếu bảo hành | Hiển thị đầy đủ 2 phiếu mẫu | PASS |

### 11.4. Tổng hợp kết quả

- Tổng số tiêu chí kiểm tra triển khai: 10.
- PASS: 10/10.
- FAIL: 0.
- Tỷ lệ đạt: 100%.
- BUG-04: Đã được xác nhận khắc phục trên phiên bản v1.0 tải trực tiếp từ GitHub.

Kết quả kiểm thử triển khai được thống kê riêng, không cộng dồn vào 12 test case API và 7 automated tests đã thực hiện trước đó.

### 11.5. Minh chứng

Giao diện Smart CRM sau khi triển khai thành công từ tag v1.0:

![Kiem thu trien khai v1.0 thanh cong](screenshots/bt3-v1-release-frontend-success.png)

Kết quả kiểm tra CMD được ghi nhận từ quá trình triển khai thực tế ngày 26/11/2026.

### 11.6. Kết luận

Prototype Smart CRM - Mekong Mobile phiên bản v1.0 có thể được triển khai bằng đúng hai lệnh sau khi clone repository, không yêu cầu cấu hình thủ công bổ sung.

Các thành phần Frontend, Backend và MySQL hoạt động thành công. Hai API được kiểm tra trả về HTTP 200 cùng dữ liệu mẫu chính xác.

Phiên bản bàn giao:

https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2/tree/v1.0

Kết quả này xác nhận khả năng triển khai và các chức năng được kiểm tra, không đồng nghĩa với việc toàn bộ hệ thống đã đạt tiêu chuẩn production.

Tài liệu và ảnh minh chứng tại mục này được bổ sung trên nhánh main sau khi kiểm thử tag v1.0. Tag v1.0 được giữ nguyên.
