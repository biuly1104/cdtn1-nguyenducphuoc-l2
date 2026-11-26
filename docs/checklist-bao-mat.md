# CHECKLIST BẢO MẬT – MEKONG MOBILE SMART CRM



**Dự án:** Smart CRM – Mekong Mobile

**Luồng nghiệp vụ:** L2 – Tiếp nhận và phân loại yêu cầu bảo hành

**Track:** Software Engineering (SE)

**Sinh viên:** Nguyễn Đức Phước – 2374802010402



## 1. Mục đích



Checklist này đánh giá các biện pháp bảo mật đã được áp dụng cho prototype, đồng thời ghi nhận những hạn chế cần cải thiện trước khi triển khai trong môi trường thực tế.



## 2. Checklist bảo mật



| STT | Tiêu chí kiểm tra | Trạng thái | Minh chứng / Ghi chú |
|---|---|---|---|
| 1 | Không đưa thông tin xác thực thực tế và file `.env` lên GitHub | Đạt | File `.env` được loại khỏi Git. File `.env.example` chứa mật khẩu mặc định dành riêng cho môi trường demo để hỗ trợ triển khai bằng hai lệnh. Không sử dụng mật khẩu này trong production. |
| 2 | Không trả về Java stack trace trong API response | Đạt | BUG-01 đã sửa; kiểm thử TC10 PASS. |
| 3 | Kiểm tra dữ liệu đầu vào tại Backend | Đạt | Kiểm tra trường bắt buộc, số điện thoại, độ dài và giá trị hợp lệ; TC07, TC08, TC09, TC11 PASS. |
| 4 | Trả về mã HTTP phù hợp và thông báo lỗi rõ ràng | Đạt | BUG-02 và BUG-03 đã sửa; API trả về HTTP 400, 404 hoặc 409 tùy trường hợp. |
| 5 | Bảo vệ tính toàn vẹn dữ liệu và quan hệ khóa ngoại | Đạt một phần | BUG-03 đã sửa: không cho xóa khách hàng đang có thiết bị liên kết. Chưa kiểm thử toàn bộ các quan hệ dữ liệu. |
| 6 | Xác thực người dùng và phân quyền truy cập API | Chưa triển khai | Prototype chưa có cơ chế đăng nhập và phân quyền; không phù hợp để công khai API trong môi trường production. |
| 7 | Bảo vệ kết nối bằng HTTPS và cấu hình production an toàn | Chưa triển khai | Môi trường kiểm thử đang sử dụng HTTP trên localhost; chưa cấu hình HTTPS, reverse proxy production hoặc quản lý bí mật tập trung. |



## 3. Kết quả đánh giá



- **Đạt:** 4/7 tiêu chí.

- **Đạt một phần:** 1/7 tiêu chí.

- **Chưa triển khai:** 2/7 tiêu chí.



Prototype đã xử lý các vấn đề bảo mật cơ bản liên quan đến dữ liệu đầu vào, thông báo lỗi và bảo vệ mật khẩu cấu hình.



Tuy nhiên, hệ thống **chưa đáp ứng yêu cầu bảo mật để triển khai production**, do chưa có xác thực, phân quyền và HTTPS.



## 4. Kiến nghị cải thiện



1. Bổ sung Spring Security và cơ chế xác thực người dùng.

2. Phân quyền truy cập API theo vai trò.

3. Triển khai HTTPS khi đưa hệ thống lên máy chủ.

4. Sử dụng tài khoản MySQL có quyền hạn tối thiểu thay cho tài khoản `root`.

5. Bổ sung kiểm thử bảo mật tự động và kiểm thử các trường hợp truy cập trái phép.



## 5. Minh chứng liên quan



- `docs/bug-log.md`

- `docs/test-report.md`

- `docs/screenshots/BUG-03-after.png`

- `docs/screenshots/TC10.png`



**Kết luận:** Checklist phản ánh trạng thái thực tế của prototype tại thời điểm bàn giao, không coi những tính năng chưa triển khai là đã hoàn thành.

