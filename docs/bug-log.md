# Bug Log – Mekong Mobile Smart CRM



## BUG-01 – API exposes Java stack trace



- **Severity:** Major

- **Related Test Case:** TC10 – Security

- **Module:** Backend – API Error Handling

- **Status:** Fixed & Retested (PASS)

- **Description:** API trả về thông tin stack trace Java trong JSON khi xảy ra lỗi, làm lộ thông tin nội bộ của Backend.

- **Steps to Reproduce:**

  1. Khởi động Backend với cấu hình ban đầu.

  2. Gửi `GET http://localhost:8080/api/tickets/999999` bằng Postman.

  3. Kiểm tra JSON trả về.

- **Expected Result:** HTTP 404, response không chứa stack trace.

- **Actual Result (Before Fix):** HTTP 404, response chứa trường `trace` với thông tin lớp và phương thức Java.

- **Root Cause:** Spring Boot DevTools áp dụng các thuộc tính mặc định dành cho môi trường phát triển.

- **Fix:** Thêm `spring.devtools.add-properties=false` vào `backend/src/main/resources/application.properties`.

- **Retest Result:** HTTP 404, JSON không còn trường `trace` – PASS.

- **Fix Commit:** `ab5a955`

- **Evidence:** Ảnh Postman trước và sau khi sửa lỗi TC10.

## BUG-02 – API không trả về thông báo lỗi chi tiết

- **Severity:** Minor
- **Related Test Case:** TC07, TC09, TC11 – Invalid Input
- **Module:** Backend – API Error Handling
- **Status:** Fixed & Retested (PASS)
- **Description:** Khi dữ liệu gửi lên không hợp lệ, API trả về HTTP 400 nhưng JSON không có trường `message` giải thích nguyên nhân.
- **Steps to Reproduce:**
  1. Gửi `POST http://localhost:8080/api/tickets` bằng Postman.
  2. Sử dụng JSON thiếu trường `deviceName`.
  3. Kiểm tra nội dung response.
- **Expected Result:** HTTP 400, JSON có thông báo giải thích dữ liệu không hợp lệ và không chứa Java stack trace.
- **Actual Result (Before Fix):** HTTP 400, JSON chỉ có `timestamp`, `status`, `error`, `path`; không có `message`.
- **Root Cause:** Cơ chế xử lý lỗi mặc định không đưa nội dung `reason` của `ResponseStatusException` vào response trong cấu hình đang chạy.
- **Fix:** Tạo `backend/src/main/java/com/mekongmobile/backend/ApiExceptionHandler.java`, sử dụng `@RestControllerAdvice` để trả về `status`, `error` và `message`.
- **Retest Result:** TC07 trả về HTTP 400 với trường `message` giải thích dữ liệu bị thiếu, không có trường `trace` – PASS.
- **Fix Commit:** `71e7147`
- **Evidence:** `docs/screenshots/TC07.png` (trước sửa) và `docs/screenshots/BUG-02-after.png` (sau sửa).

## BUG-03 – Xóa khách hàng có thiết bị liên kết trả về HTTP 500

- **Severity:** Major
- **Related Test Case:** BUG-03 – Customer Delete Validation
- **Module:** Backend – CustomerService
- **Status:** Fixed & Retested (PASS)
- **Description:** Khi xóa khách hàng đang có thiết bị liên kết, API trả về HTTP 500 Internal Server Error thay vì thông báo lỗi nghiệp vụ phù hợp.
- **Steps to Reproduce:**
  1. Khởi động hệ thống Docker với dữ liệu mẫu.
  2. Xác nhận khách hàng ID 101 có thiết bị liên kết trong bảng `device`.
  3. Gửi `DELETE http://localhost:3001/api/customers/101` trên bản clone kiểm thử trước khi sửa.
- **Expected Result:** HTTP 409 Conflict, có thông báo không thể xóa khách hàng đang có thiết bị liên kết.
- **Actual Result (Before Fix):** HTTP 500 Internal Server Error.
- **Root Cause:** `CustomerService.deleteCustomer()` gọi xóa khách hàng mà không kiểm tra thiết bị liên kết, dẫn đến vi phạm ràng buộc khóa ngoại trong MySQL.
- **Fix:** Bổ sung `DeviceRepository.existsByCustomerId()` và kiểm tra trước khi xóa. Nếu có thiết bị liên kết, trả về HTTP 409 Conflict.
- **Retest Result:** `DELETE http://localhost:8080/api/customers/101` trả về HTTP 409 và thông báo `Khong the xoa khach hang dang co thiet bi lien ket` – PASS.
- **Fix Commit:** `8a12de2`
- **Evidence:** `docs/screenshots/BUG-03-after.png`.

## BUG-04 - Docker Compose không khởi động do thiếu biến môi trường

- **Severity:** Major
- **Related Test Case:** Deployment Retest - 26/11/2026
- **Module:** Docker Compose - Environment Configuration
- **Status:** Fixed & Retested (PASS)
- **Source:** Phản hồi của giảng viên sau khi chấm BT3.
- **Description:** Prototype không thể khởi động bằng hai lệnh triển khai do biến DB_PASSWORD trong file .env.example chưa có giá trị mặc định.
- **Steps to Reproduce:**
  1. Clone repository trước khi sửa lỗi.
  2. Chạy `copy .env.example .env` trên Windows hoặc `cp .env.example .env` trên Linux.
  3. Chạy `docker compose up -d`.
  4. Kiểm tra thông báo lỗi.
- **Expected Result:** Hệ thống khởi động thành công mà không cần chỉnh sửa biến môi trường thủ công.
- **Actual Result (Before Fix):** Docker Compose báo lỗi thiếu biến môi trường DB_PASSWORD và không thể khởi động hệ thống.
- **Root Cause:** File .env.example để trống DB_PASSWORD, trong khi docker-compose.yml yêu cầu biến này phải có giá trị.
- **Fix:** Cập nhật .env.example với mật khẩu mặc định dành riêng cho môi trường demo. Đồng thời cập nhật Deployment Guide và README để hướng dẫn triển khai bằng hai lệnh.
- **Retest Date:** 26/11/2026.
- **Retest Environment:** Bản clone cục bộ độc lập bt3-retest, sử dụng Docker network và MySQL volume mới.
- **Retest Result:**
  - Triển khai bằng hai lệnh: PASS.
  - Không cần cấu hình biến môi trường thủ công: PASS.
  - MySQL healthcheck: PASS.
  - Backend và Frontend startup: PASS.
  - GET /api/tickets: HTTP 200.
  - GET /api/issue-categories: HTTP 200.
  - Giao diện hiển thị hai phiếu bảo hành mẫu: PASS.
- **Fix Commit:** `ec9b949`
- **Evidence:** [Deployment retest screenshot](screenshots/bt3-retest-two-command-success.png).
- **Security Note:** Mật khẩu mặc định chỉ dành cho môi trường demo, không sử dụng trong production.

## Tổng hợp lỗi

| Bug ID | Severity | Status | Retest |
|---|---|---|---|
| BUG-01 | Major | Fixed | PASS |
| BUG-02 | Minor | Fixed | PASS |
| BUG-03 | Major | Fixed | PASS |
| BUG-04 | Major | Fixed | PASS |

- Tổng số lỗi ghi nhận: 4.
- Major: 3.
- Minor: 1.
- Đã sửa và kiểm thử lại thành công: 4.
- Chưa sửa: 0.

BUG-04 được bổ sung sau phản hồi của giảng viên. Kết quả kiểm thử từ tag v1.0 sẽ được xác nhận riêng sau khi phát hành.


## Kiểm thử xác nhận BUG-04 trên phiên bản v1.0

- Ngày kiểm thử: 26/11/2026.
- Release tag: v1.0.
- Release commit: 931f36a.
- Fix commit: ec9b949.
- Môi trường: Windows, Docker Desktop.
- Nguồn kiểm thử: Clone trực tiếp từ GitHub.
- Severity: Major.
- Status: Fixed and Verified.

### Kết quả kiểm thử lại

| Nội dung kiểm tra | Kết quả thực tế | Đánh giá |
| --- | --- | --- |
| Clone tag v1.0 | Thành công | PASS |
| copy .env.example .env | 1 file(s) copied | PASS |
| docker compose up -d | Running 7/7 | PASS |
| Biến môi trường DB_PASSWORD | Không còn lỗi thiếu biến | PASS |
| MySQL | Healthy | PASS |
| Backend và Frontend | Up | PASS |
| API danh sách phiếu bảo hành | HTTP 200, 2 phiếu mẫu | PASS |
| API danh mục lỗi | HTTP 200, 3 danh mục | PASS |
| Giao diện Frontend | Hiển thị dữ liệu chính xác | PASS |

### Minh chứng

![BUG-04 release verification](screenshots/bt3-v1-release-frontend-success.png)

### Kết luận

BUG-04 đã được xác nhận khắc phục trên phiên bản v1.0 tải trực tiếp từ GitHub.

Prototype triển khai thành công bằng đúng hai lệnh sau khi clone, không cần chỉnh sửa file môi trường hoặc cấu hình Docker.

Tổng hợp trạng thái lỗi:

- Tổng số lỗi ghi nhận: 4.
- Major: 3.
- Minor: 1.
- Đã sửa và kiểm thử lại: 4/4.
- Lỗi chưa xử lý trong Bug Log: 0.

Kết quả kiểm thử bổ sung không làm thay đổi tổng số lỗi đã ghi nhận.

Mật khẩu cơ sở dữ liệu mặc định chỉ phục vụ môi trường demo, không sử dụng cho production.

Minh chứng được bổ sung trên nhánh main sau khi kiểm thử. Tag v1.0 được giữ nguyên.