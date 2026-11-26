# TEST PLAN – KẾ HOẠCH KIỂM THỬ



## 1. Thông tin chung



- **Dự án:** Smart CRM – Mekong Mobile

- **Luồng nghiệp vụ:** L2 – Tiếp nhận và phân loại yêu cầu bảo hành

- **Track:** Software Engineering (SE)

- **Sinh viên:** Nguyễn Đức Phước

- **MSSV:** 2374802010402

- **Giai đoạn:** Buổi 14 – Kiểm thử hệ thống



## 2. Mục tiêu kiểm thử



Kiểm tra các chức năng cốt lõi của hệ thống tiếp nhận và phân loại phiếu bảo hành, bảo đảm API hoạt động đúng, dữ liệu được lưu và truy xuất chính xác, giao diện hiển thị các trạng thái phù hợp.



## 3. Phạm vi kiểm thử



### 3.1. Chức năng được kiểm thử



- Tra cứu và quản lý thông tin khách hàng.

- Tạo phiếu tiếp nhận bảo hành.

- Xem danh sách phiếu bảo hành.

- Xem chi tiết phiếu bảo hành.

- Cập nhật thông tin phiếu bảo hành.

- Xóa phiếu bảo hành.

- Kiểm tra dữ liệu đầu vào và phản hồi lỗi.

- Kiểm tra giao diện ở trạng thái đang tải, không có dữ liệu và xảy ra lỗi.



### 3.2. Ngoài phạm vi



- Thanh toán và xuất hóa đơn.

- Quản lý kho linh kiện.

- Quy trình sửa chữa thực tế.

- Triển khai hệ thống lên máy chủ production.



## 4. Môi trường kiểm thử



| Thành phần | Công nghệ |
|---|---|
| Backend | Java, Spring Boot |
| Frontend | React, Vite |
| Database | MySQL |
| API Testing | Postman |
| Unit Testing | JUnit, Maven |
| Trình duyệt | Google Chrome |
| Quản lý mã nguồn | Git, GitHub |



- Backend chạy tại `http://localhost:8080`.

- Frontend chạy tại `http://localhost:5173` hoặc cổng do Vite cung cấp.

- Database sử dụng môi trường MySQL cục bộ.

### 4.1. Môi trường kiểm thử đóng gói BT3

- Hệ điều hành: Windows.
- Công cụ triển khai: Docker Desktop, Docker Compose.
- Backend: Java 17, Spring Boot.
- Frontend: React, Vite, Nginx.
- Database: MySQL 8.
- Công cụ kiểm tra API: Postman, curl.
- Frontend Docker: http://localhost:3000.
- Backend Docker: http://localhost:8080.
- Dữ liệu mẫu được khởi tạo tự động khi sử dụng volume MySQL mới.

### 4.2. Tiêu chí kiểm thử triển khai

- Triển khai bằng tối đa hai lệnh sau khi clone repository.
- Không yêu cầu chỉnh sửa thủ công biến môi trường.
- MySQL đạt trạng thái healthy.
- Backend và Frontend khởi động thành công.
- API trả về dữ liệu mẫu với HTTP 200.
- Giao diện hiển thị danh sách phiếu bảo hành.
- Quy trình triển khai có thể tái lập trên bản clone độc lập.
- Phiên bản bàn giao v1.0 phải được kiểm thử lại sau khi tạo và đẩy tag lên GitHub.



## 5. Phương pháp kiểm thử



Áp dụng kiểm thử thủ công thông qua Postman và trình duyệt, kết hợp kiểm thử tự động bằng JUnit.



Các nhóm kiểm thử:



1. **Happy Path:** Dữ liệu hợp lệ, thao tác thành công.

2. **Boundary:** Kiểm tra dữ liệu ở giá trị biên.

3. **Invalid Input:** Dữ liệu không hợp lệ hoặc thiếu trường bắt buộc.

4. **Security/Quality:** Kiểm tra xử lý dữ liệu không an toàn và phản hồi lỗi.

5. **Reproducibility:** Kiểm tra kết quả có thể lặp lại.



## 6. Danh sách test case

| Mã | Nội dung kiểm thử | Nhóm | Kết quả mong đợi |
|---|---|---|---|
| TC01 | Lấy danh sách phiếu bảo hành | Happy Path | HTTP 200 |
| TC02 | Lấy chi tiết phiếu bảo hành hợp lệ | Happy Path | HTTP 200 |
| TC03 | Tạo phiếu bảo hành với dữ liệu hợp lệ | Happy Path | HTTP 201 |
| TC04 | Cập nhật phiếu bảo hành hợp lệ | Happy Path | HTTP 200 |
| TC05 | Xóa phiếu bảo hành hợp lệ | Happy Path | HTTP 204 |
| TC06 | Tra cứu phiếu không tồn tại | Invalid Input / Reproducibility | HTTP 404, kết quả nhất quán khi gọi lại |
| TC07 | Tạo phiếu thiếu thông tin bắt buộc | Invalid Input | HTTP 400 |
| TC08 | Tạo phiếu với mô tả dài 1000 và 1001 ký tự | Boundary | HTTP 201 và HTTP 400 tương ứng |
| TC09 | Cập nhật phiếu với mức ưu tiên không hợp lệ | Invalid Input | HTTP 400 |
| TC10 | Kiểm tra phản hồi lỗi khi truy vấn phiếu không tồn tại | Security/Quality | HTTP 404, không lộ Java stack trace |
| TC11 | Tạo phiếu với serialNumber rỗng | Invalid Input | HTTP 400 |
| TC12 | Tạo phiếu với khách hàng không tồn tại | Invalid Input | HTTP 404 |

### 6.1. Điều chỉnh so với kế hoạch ban đầu

Cập nhật ngày 26/11/2026:

- TC10 được điều chỉnh từ kiểm tra HTML/script sang kiểm tra việc không để lộ Java stack trace trong API response.
- TC11 được điều chỉnh từ kiểm tra giao diện danh sách rỗng sang kiểm tra serialNumber rỗng.
- TC12 được điều chỉnh từ chạy lại unit test sang kiểm tra khách hàng không tồn tại.
- Tính tái lập được kiểm tra thông qua việc thực hiện lại TC06.
- Bộ 7 bài kiểm thử tự động bằng JUnit/Maven được ghi nhận riêng, không tính vào 12 test case API.
- Kiểm thử triển khai Docker Compose được ghi nhận riêng trong Test Report.

Các nội dung HTML/script và giao diện danh sách rỗng trong kế hoạch ban đầu không được tính là PASS trong bộ 12 test case API.

Kết quả thực tế và minh chứng được trình bày trong [Test Report](test-report.md).


## 7. Tiêu chí hoàn thành



- Thực hiện và ghi nhận kết quả thực tế cho 12 test case.

- Mỗi test case có kết quả PASS hoặc FAIL kèm minh chứng.

- Các lỗi phát hiện được ghi trong Bug Log.

- Các lỗi đã sửa có mã commit Git tương ứng.

- Bộ unit test chạy thành công, không có lỗi.

- Không còn lỗi Critical chưa được xử lý trước khi hoàn thành báo cáo.



## 8. Tài liệu đầu ra



- `docs/test-plan.md`: Kế hoạch kiểm thử.

- `docs/test-report.md`: Kết quả thực hiện kiểm thử.

- `docs/bug-log.md`: Nhật ký lỗi.

- Ảnh chụp minh chứng từ Postman, trình duyệt và terminal.



**Ghi chú:** Đây là kế hoạch kiểm thử. Trạng thái PASS/FAIL và số lượng lỗi thực tế sẽ được cập nhật sau khi chạy test, không xác định trước.

