# CDTN1 – SMART CRM MEKONG MOBILE

- **Sinh viên:** Nguyễn Đức Phước
- **MSSV:** 2374802010402
- **Track:** SE
- **Luồng:** L2 – Tiếp nhận và phân loại yêu cầu bảo hành

## Triển khai nhanh prototype - BT3

### Yêu cầu môi trường

- Docker Desktop có hỗ trợ Docker Compose.
- Git.
- Cổng 3000 và 8080 còn trống.
- Kết nối Internet để tải image và dependencies.

### Clone repository

```bash
git clone https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2.git
cd cdtn1-nguyenducphuoc-l2
```

### Triển khai bằng hai lệnh

Windows CMD:

```cmd
copy .env.example .env
docker compose up -d
```

Linux, macOS hoặc Git Bash:

```bash
cp .env.example .env
docker compose up -d
```

Không cần chỉnh sửa file .env hoặc cài đặt riêng Java, Node.js và MySQL khi triển khai bằng Docker.

### Truy cập hệ thống

| Thành phần | Địa chỉ |
|---|---|
| Frontend | http://localhost:3000 |
| Backend API | http://localhost:8080/api/tickets |
| Ticket API qua Nginx | http://localhost:3000/api/tickets |
| API danh mục lỗi | http://localhost:3000/api/issue-categories |

### Kiểm tra triển khai

```cmd
docker compose ps
curl.exe -i http://localhost:3000/api/tickets
```

Kết quả mong đợi:

- MySQL ở trạng thái Healthy.
- Backend và Frontend hoạt động.
- API trả về HTTP 200 OK.
- Hiển thị hai phiếu mẫu DEMO-TICKET-001 và DEMO-TICKET-002 trên cơ sở dữ liệu mới.

### Tài liệu BT3

| Tài liệu | Đường dẫn |
|---|---|
| Test Plan | [Xem tài liệu](docs/test-plan.md) |
| Test Report | [Xem tài liệu](docs/test-report.md) |
| Bug Log | [Xem tài liệu](docs/bug-log.md) |
| Deployment Guide | [Xem tài liệu](docs/deployment-guide.md) |
| API Docs - 12/12 endpoints | [Xem tài liệu](docs/api-docs/README.md) |
| Checklist bảo mật | [Xem tài liệu](docs/checklist-bao-mat.md) |
| Khai báo sử dụng AI | [Xem tài liệu](docs/ai-disclosure.md) |

### Kết quả kiểm thử lại ngày 26/11/2026

- Triển khai bằng hai lệnh: PASS.
- Không cần cấu hình biến môi trường thủ công: PASS.
- MySQL, Backend và Frontend: PASS.
- API danh sách phiếu bảo hành: HTTP 200.
- API danh mục lỗi: HTTP 200.
- Giao diện danh sách phiếu bảo hành: PASS.
- Độ bao phủ tài liệu API: 12/12 endpoint (100%).

![Minh chứng triển khai lại](docs/screenshots/bt3-retest-two-command-success.png)

### Lưu ý bảo mật

Mật khẩu trong .env.example chỉ phục vụ môi trường demo. Không sử dụng mật khẩu này trong production.

Prototype chưa triển khai xác thực, phân quyền và HTTPS. Không triển khai công khai trên Internet.

Các hướng dẫn cài đặt thủ công bên dưới được giữ lại để phục vụ quá trình phát triển và lưu lịch sử thực hiện dự án.

---

### Phiên bản bàn giao BT3 - v1.0

Để triển khai đúng phiên bản bàn giao, clone repository theo tag v1.0:

```bash
git clone --branch v1.0 https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2.git
cd cdtn1-nguyenducphuoc-l2
```

Sau khi clone, thực hiện hai lệnh triển khai:

**Windows CMD:**

```cmd
copy .env.example .env
docker compose up -d
```

**Linux/macOS/Git Bash:**

```bash
cp .env.example .env
docker compose up -d
```

- [Phiên bản bàn giao v1.0](https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2/tree/v1.0)
- [API Documentation](docs/api-docs/README.md)
- [Deployment Guide](docs/deployment-guide.md)




## 1. Mục tiêu

Xây dựng chức năng tiếp nhận và phân loại yêu cầu bảo hành cho hệ thống Smart CRM – Mekong Mobile.

Hệ thống hỗ trợ nhân viên tiếp nhận:
- Tra cứu khách hàng bằng số điện thoại.
- Tạo khách hàng mới nếu chưa tồn tại.
- Ghi nhận thông tin thiết bị.
- Ghi nhận mô tả lỗi.
- Phân loại nhóm sự cố.
- Xác định mức ưu tiên.
- Tạo phiếu bảo hành.

Luồng kết thúc khi hệ thống sinh mã phiếu, gán trạng thái **“Mới tiếp nhận”** và lưu phiếu thành công.

## 2. Yêu cầu môi trường

Công nghệ sử dụng

Frontend: ReactJS, Vite, Node.js, npm.

Backend: Java 17, Spring Boot, Maven.

Database: MySQL 8.0.

Công cụ: VS Code, IntelliJ IDEA, MySQL Workbench, Postman, Git/GitHub.

Cài đặt database

Khởi động dịch vụ MySQL.

Chạy file docs/database.sql để tạo database mekong_mobile và 5 bảng.

Chạy file backend/src/main/resources/seed.sql để thêm dữ liệu mẫu.

Chạy Backend

Mở CMD tại thư mục backend.

Thiết lập biến môi trường DB_PASSWORD bằng mật khẩu MySQL trên máy. Không đưa mật khẩu vào GitHub.

Chạy lệnh:

mvnw.cmd spring-boot:run

Truy cập http://localhost:8080/api/customers để kiểm tra API.

Cấu hình

Database: mekong_mobile.

Tài khoản MySQL mặc định: root (có thể thay đổi bằng biến DB_USERNAME).

Mật khẩu: lấy từ biến môi trường DB_PASSWORD.

Cổng backend: 8080.

File cấu hình mẫu: .env.example.

Cấu trúc Backend

routes/: REST Controller, tiếp nhận yêu cầu HTTP.

services/: xử lý nghiệp vụ và kiểm tra dữ liệu.

repositories/: truy cập database qua Spring Data JPA.

Customer.java: Entity ánh xạ bảng customer.

## 3. Hướng dẫn chạy lại hệ thống


### 3.1. Chuẩn bị môi trường

Cài đặt Java 17, Node.js, npm và MySQL 8.0.

Khởi động MySQL và tạo cơ sở dữ liệu `mekong_mobile` bằng file `docs/database.sql`.

Sau đó chạy file `backend/src/main/resources/seed.sql` để thêm dữ liệu mẫu.

### 3.2. Chạy Backend

Mở CMD tại thư mục gốc dự án.

Bước 1:
```cmd
cd backend
```

Bước 2:
```cmd
set /p DB_PASSWORD=Nhap mat khau MySQL:
```

Bước 3:
```cmd
mvnw.cmd spring-boot:run
```

Kiểm tra Backend tại:
http://localhost:8080/api/customers

### 3.3. Chạy Frontend

Mở cửa sổ CMD mới tại thư mục gốc dự án.

Bước 1:
```cmd
npm install
```

Bước 2:
```cmd
npm run dev
```

Truy cập:
http://localhost:5173

### 3.4. Chạy Unit Test

Mở cửa sổ CMD mới tại thư mục `backend`.

Bước 1:
```cmd
set /p DB_PASSWORD=Nhap mat khau MySQL:
```

Bước 2:
```cmd
mvnw.cmd test
```

Kết quả kiểm thử đã xác nhận:

- Tests run: 7
- Failures: 0
- Errors: 0
- Skipped: 0
- BUILD SUCCESS

### 3.5. Cấu trúc thư mục


```text
cdtn1-nguyenducphuoc-l2/
├── data/
├── docs/
│   ├── ai-disclosure.md
│   ├── api-contract.md
│   ├── architecture-decisions.md
│   ├── architecture.drawio
│   ├── database.sql
│   ├── erd.drawio
│   ├── srs.md
│   ├── usecase.drawio
│   └── wireframe.png
├── public/
├── src/
├── tests/
├── .env.example
├── .gitignore
├── README.md
└── package.json
```

## 4. Phạm vi
### Trong phạm vi
- Tra cứu khách hàng.
- Tạo khách hàng mới.
- Ghi nhận thiết bị.
- Ghi nhận mô tả lỗi.
- Chọn nhóm sự cố.
- Xác định mức ưu tiên.
- Kiểm tra dữ liệu đầu vào.
- Tạo phiếu bảo hành.
- Sinh mã phiếu.
- Gán trạng thái ban đầu “Mới tiếp nhận”.
- Xem danh sách và chi tiết phiếu.
### Ngoài phạm vi
- Phân công kỹ thuật viên.
- Đặt lịch sửa chữa.
- Quản lý linh kiện và kho.
- Quy trình sửa chữa.
- Thanh toán.
- CSAT/NPS.
- Churn.
- AI tự động phân loại sự cố.
## 5. Tài liệu

Các tài liệu phân tích, thiết kế và đặc tả được lưu trong thư mục `docs/`:

- `docs/srs.md`: Đặc tả yêu cầu phần mềm rút gọn, User Story, FR/NFR và bảng truy vết.
- `docs/usecase.drawio`: Sơ đồ Use Case.
- `docs/architecture.drawio`: Sơ đồ kiến trúc hệ thống.
- `docs/architecture-decisions.md`: Lập luận lựa chọn kiến trúc theo NFR.
- `docs/erd.drawio`: Sơ đồ thực thể - quan hệ (ERD).
- `docs/database.sql`: SQL DDL skeleton cho MySQL.
- `docs/wireframe.png`: Wireframe 3 màn hình chính của luồng L2.
- `docs/api-contract.md`: Hợp đồng API cho Track SE.
- `docs/ai-disclosure.md`: Khai báo sử dụng công cụ AI.

## 6. Trạng thái hiện tại

### Đã hoàn thành
- [x] Xác định phạm vi luồng L2.
- [x] Hoàn thành User Story và tiêu chí GWT.
- [x] Hoàn thành Use Case và luồng ngoại lệ.
- [x] Hoàn thành SRS rút gọn và bảng truy vết.
- [x] Hoàn thành Use Case Diagram.
- [x] Hoàn thành API Contract.
- [x] Xây dựng sơ đồ kiến trúc và lập luận theo NFR.
- [x] Xây dựng ERD gồm 5 bảng.
- [x] Viết SQL DDL skeleton cho MySQL.
- [x] Xây dựng wireframe 3 màn hình chính.
- [x] Cập nhật khai báo sử dụng AI.

### Tiến độ Buổi 08 – Triển khai module đầu tiên

- [x] Khởi tạo backend bằng Java 17 và Spring Boot.
- [x] Kết nối Spring Boot với MySQL 8.0.
- [x] Tạo database `mekong_mobile` với 5 bảng theo thiết kế BT1.
- [x] Cập nhật `docs/database.sql` để tránh lỗi tạo bảng trùng khi chạy lại.
- [x] Tổ chức backend theo 3 lớp `routes`, `services`, `repositories`.
- [x] Triển khai API CRUD khách hàng.
- [x] Kiểm tra API thêm khách hàng: HTTP 201.
- [x] Kiểm tra API xem khách hàng: HTTP 200.
- [x] Kiểm tra API cập nhật khách hàng: HTTP 200.
- [x] Kiểm tra khách hàng không tồn tại: HTTP 404.
- [x] Tạo và chạy dữ liệu mẫu bằng `backend/src/main/resources/seed.sql`.
- [x] Chụp ảnh minh chứng API trả về danh sách khách hàng.
- [x] Kiểm thử DELETE khách hàng: HTTP 204 No Content.
- [x] Xác nhận sau khi xóa, GET theo ID trả về HTTP 404.
- [x] Hoàn thành kiểm thử CRUD khách hàng (Create, Read, Update, Delete).

**Module đã triển khai:** Quản lý khách hàng, phục vụ bước tra cứu và tạo khách hàng trong luồng L2.

**API:** `http://localhost:8080/api/customers`

**Ảnh minh chứng:** `docs/minh-chung-crud-khach-hang.png`


### Tiến độ Buổi 10 – Tích hợp và kiểm thử luồng L2

- [x] Hoàn thành 3 màn hình React: danh sách phiếu, chi tiết phiếu và tiếp nhận thiết bị.
- [x] Kết nối Frontend với Backend thông qua `src/api/client.js`.
- [x] Xử lý 3 trạng thái giao diện Loading, Empty và Error bằng `DataState`.
- [x] Hoàn thành API tạo phiếu, danh sách phiếu, chi tiết phiếu và nhóm sự cố.
- [x] Chạy thành công luồng tiếp nhận bảo hành End-to-End trên dữ liệu MySQL.
- [x] Sinh mã phiếu bảo hành và lưu trạng thái `MOI_TIEP_NHAN`.
- [x] Kiểm tra dữ liệu phiếu vẫn tồn tại sau khi tải lại trang.
- [x] Hoàn thành 6 Unit Test nghiệp vụ bằng JUnit và Mockito.
- [x] Chạy toàn bộ 7 bài kiểm thử: 0 Failures, 0 Errors, BUILD SUCCESS.
- [x] Lưu ảnh minh chứng tại `docs/e2e-ticket-list.png`.
- [x] Cập nhật tài liệu `docs/ai-disclosure.md`.
- [x] Đạt yêu cầu tối thiểu 8 Conventional Commits.

**Kết quả:** Hoàn thành triển khai và kiểm thử luồng L2 – Tiếp nhận và phân loại yêu cầu bảo hành.

---

### Tiến độ BT2 – Hoàn thiện CRUD phiếu bảo hành

- [x] Hoàn thiện CRUD thứ nhất: Quản lý khách hàng.
- [x] Hoàn thiện CRUD thứ hai: Quản lý phiếu bảo hành (Ticket).
- [x] Triển khai `POST /api/tickets` để tạo phiếu bảo hành.
- [x] Triển khai `GET /api/tickets` để xem danh sách phiếu.
- [x] Triển khai `GET /api/tickets/{ticketId}` để xem chi tiết phiếu.
- [x] Triển khai `PUT /api/tickets/{ticketId}` để cập nhật thông tin phân loại.
- [x] Triển khai `DELETE /api/tickets/{ticketId}` để xóa phiếu.
- [x] Kiểm thử POST: HTTP 201 Created, tạo thành công phiếu ID 2.
- [x] Kiểm thử PUT: HTTP 200 OK, cập nhật phiếu ID 1.
- [x] Kiểm tra sau DELETE: GET phiếu ID 2 trả về HTTP 404 và danh sách không còn phiếu này.
- [x] Chạy 7 bài kiểm thử tự động: 0 Failures, 0 Errors, BUILD SUCCESS.
- [x] Cập nhật tài liệu `docs/api-contract.md` cho API PUT và DELETE.

**Kết quả:** Hai module CRUD Khách hàng và Phiếu bảo hành đã được triển khai. Chức năng xóa Ticket đã được xác nhận qua trạng thái dữ liệu sau xóa; mã HTTP 204 của yêu cầu xóa đầu tiên chưa được ghi nhận trực tiếp.

**Commit triển khai CRUD Ticket:** `47bf629`.



---

### Tiến độ BT3 – Kiểm thử và Đóng gói prototype

- [x] Hoàn thành kế hoạch kiểm thử tại `docs/test-plan.md`.
- [x] Thực hiện 12 test case API, kết quả **12 PASS, 0 FAIL**.
- [x] Chạy kiểm thử tự động bằng Maven, kết quả **7 tests, 0 failures, 0 errors, BUILD SUCCESS**.
- [x] Ghi nhận, sửa lỗi và kiểm thử lại **4 lỗi BUG-01, BUG-02, BUG-03, BUG-04**, gồm 3 lỗi Major và 1 lỗi Minor.
- [x] Khắc phục lỗi thiếu biến môi trường DB_PASSWORD khi triển khai Docker Compose (BUG-04). Kiểm thử lại quy trình triển khai bằng hai lệnh thành công ngày 26/11/2026.
- [x] Khắc phục lỗi API trả về thông tin stack trace (BUG-01).
- [x] Khắc phục lỗi thông báo API không đầy đủ (BUG-02).
- [x] Khắc phục lỗi xóa khách hàng có thiết bị liên kết: trả về **HTTP 409 Conflict** thay vì HTTP 500 (BUG-03).
- [x] Đóng gói Frontend, Backend và MySQL bằng Docker Compose.
- [x] Chạy thành công hệ thống tại `http://localhost:3000`.
- [x] Kiểm tra API `GET /api/tickets` trả về **HTTP 200 OK**.
- [x] Clone repository từ GitHub sang thư mục sạch và triển khai thành công bằng Docker Compose.
- [x] Hoàn thành hướng dẫn triển khai bằng tiếng Anh tại `docs/deployment-guide.md`.
- [x] Hoàn thành checklist bảo mật tại `docs/checklist-bao-mat.md`.
- [x] Hoàn thành tài liệu API tiếng Anh cho track SE tại `docs/api-docs/README.md`.
- [x] Cập nhật API Contract theo mã nguồn Backend thực tế.
- [x] Lưu ảnh minh chứng triển khai, kiểm thử và sửa lỗi trong `docs/screenshots/`.
- [x] Commit và push mã nguồn, tài liệu lên GitHub.

**Kết quả:** Hoàn thành BT3 – Kiểm thử và Đóng gói prototype Smart CRM Mekong Mobile, luồng L2 – Tiếp nhận và phân loại yêu cầu bảo hành.

**Các tài liệu và minh chứng BT3:**

| Tài liệu | Đường dẫn |
|---|---|
| Kế hoạch kiểm thử | [`docs/test-plan.md`](docs/test-plan.md) |
| Báo cáo kiểm thử | [`docs/test-report.md`](docs/test-report.md) |
| Nhật ký lỗi | [`docs/bug-log.md`](docs/bug-log.md) |
| Hướng dẫn triển khai | [`docs/deployment-guide.md`](docs/deployment-guide.md) |
| Checklist bảo mật | [`docs/checklist-bao-mat.md`](docs/checklist-bao-mat.md) |
| Tài liệu API tiếng Anh | [`docs/api-docs/README.md`](docs/api-docs/README.md) |
| API Contract | [`docs/api-contract.md`](docs/api-contract.md) |
| Ảnh kiểm thử Maven | [`docs/screenshots/bt3-maven-7-tests-pass.png`](docs/screenshots/bt3-maven-7-tests-pass.png) |
| Ảnh triển khai clean clone | [`docs/screenshots/bt3-clean-clone-success.png`](docs/screenshots/bt3-clean-clone-success.png) |
| Ảnh kiểm thử BUG-03 | [`docs/screenshots/BUG-03-after.png`](docs/screenshots/BUG-03-after.png) |

**Các commit BT3 tiêu biểu:**

- `8a12de2` – Sửa BUG-03 và bổ sung minh chứng kiểm thử.
- `34e782e` – Hoàn thiện tài liệu triển khai, bảo mật và API.
- `3c38747` – Đồng bộ API Contract với Backend.

**Hạn chế hiện tại:** Prototype chưa triển khai xác thực người dùng, phân quyền theo vai trò và HTTPS cho môi trường production. Các hạn chế được ghi nhận trong checklist bảo mật.

**Repository GitHub:** https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2



## Kết quả kiểm thử phiên bản bàn giao v1.0

Ngày kiểm thử: 26/11/2026.

Phiên bản v1.0 đã được clone trực tiếp từ GitHub và triển khai thành công bằng đúng hai lệnh, không cần cấu hình thủ công.

### Tổng hợp kết quả BT3

| Hạng mục | Kết quả |
| --- | --- |
| API test cases | 12/12 PASS |
| Automated tests (Maven) | 7/7 PASS |
| Lỗi đã ghi nhận và khắc phục | 4/4 |
| API Documentation | 12/12 endpoints |
| Kiểm thử triển khai v1.0 | 10/10 PASS |
| MySQL | Healthy |
| Backend | Running - port 8080 |
| Frontend | Running - port 3000 |
| Dữ liệu mẫu | 2 phiếu bảo hành, 3 danh mục lỗi |
| BUG-04 | Fixed and Verified |

### Phiên bản bàn giao

- Release tag: v1.0.
- Release commit: 931f36a.
- [Source code v1.0](https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2/tree/v1.0)

### Tài liệu kiểm thử và triển khai

- [Test Plan](docs/test-plan.md)
- [Test Report](docs/test-report.md)
- [Bug Log](docs/bug-log.md)
- [Deployment Guide](docs/deployment-guide.md)
- [API Documentation](docs/api-docs/README.md)
- [Security Checklist](docs/checklist-bao-mat.md)
- [AI Disclosure](docs/ai-disclosure.md)

### Minh chứng triển khai v1.0

![Smart CRM v1.0 deployment success](docs/screenshots/bt3-v1-release-frontend-success.png)

### Giới hạn của prototype

Prototype phục vụ mục đích học tập, kiểm thử và trình diễn nghiệp vụ L2.

Các chức năng xác thực, phân quyền và HTTPS chưa được triển khai. Mật khẩu mặc định chỉ sử dụng cho môi trường demo.

Kết quả kiểm thử chỉ xác nhận các tiêu chí và chức năng đã được kiểm tra, không khẳng định hệ thống đạt tiêu chuẩn production.

Tài liệu và minh chứng kiểm thử v1.0 được bổ sung trên nhánh main sau khi kiểm thử. Tag v1.0 được giữ nguyên.
