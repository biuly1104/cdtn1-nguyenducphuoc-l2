# \# API CONTRACT – L2 TIẾP NHẬN VÀ PHÂN LOẠI YÊU CẦU BẢO HÀNH

# 

# \- \*\*Track:\*\* SE

# \- \*\*Sinh viên:\*\* Nguyễn Đức Phước

# \- \*\*MSSV:\*\* 2374802010402

# \- \*\*Luồng:\*\* L2 – Tiếp nhận và phân loại yêu cầu bảo hành

# \- \*\*Base URL:\*\* `/api`

# \- \*\*Định dạng dữ liệu:\*\* JSON

# \- \*\*Xác thực:\*\* Chưa triển khai trong prototype

# 

# \## 1. Danh sách Endpoint

# 

# | STT | Method | Endpoint | Chức năng |

# |---|---|---|---|

# | 1 | GET | `/api/customers` | Lấy danh sách khách hàng |

# | 2 | GET | `/api/customers/{id}` | Xem thông tin khách hàng |

# | 3 | GET | `/api/customers/search?phone={phone}` | Tra cứu khách hàng theo số điện thoại |

# | 4 | POST | `/api/customers` | Tạo khách hàng mới |

# | 5 | PUT | `/api/customers/{id}` | Cập nhật khách hàng |

# | 6 | DELETE | `/api/customers/{id}` | Xóa khách hàng |

# | 7 | GET | `/api/issue-categories` | Lấy danh sách nhóm sự cố |

# | 8 | POST | `/api/tickets` | Tạo phiếu bảo hành |

# | 9 | GET | `/api/tickets` | Lấy danh sách phiếu bảo hành |

# | 10 | GET | `/api/tickets/{id}` | Xem chi tiết phiếu theo ID số |

# | 11 | PUT | `/api/tickets/{id}` | Cập nhật phiếu bảo hành |

# | 12 | DELETE | `/api/tickets/{id}` | Xóa phiếu bảo hành |

# 

# \*\*Ghi chú:\*\* Các endpoint khách hàng và phiếu bảo hành đã được đối chiếu với mã nguồn Controller. Endpoint nhóm sự cố được giữ theo tài liệu trước đó, cần đối chiếu thêm với Controller tương ứng. Endpoint `POST /api/devices` không được đưa vào danh sách xác nhận vì chưa kiểm tra trực tiếp Controller.

# 

# \---

# 

# \## 2. Tra cứu khách hàng theo số điện thoại

# 

# \### GET `/api/customers/search?phone={phone}`

# 

# \*\*Request mẫu:\*\*

# 

# ```http

# GET /api/customers/search?phone=0901000101

# ```

# 

# \*\*Response 200 – Ví dụ:\*\*

# 

# ```json

# {

# &#x20; "customerId": 101,

# &#x20; "fullName": "Nguyen Van An",

# &#x20; "phone": "0901000101",

# &#x20; "createdAt": "2026-11-14T03:52:51"

# }

# ```

# 

# \### Tham số

# 

# | Trường | Bắt buộc | Quy tắc |

# |---|---|---|

# | `phone` | Có | Số điện thoại dùng để tìm khách hàng |

# 

# \### HTTP Status

# 

# | Mã | Ý nghĩa |

# |---|---|

# | 200 | Tìm thấy khách hàng |

# | 404 | Không tìm thấy khách hàng |

# 

# \*\*Lưu ý:\*\* Chức năng tìm kiếm sử dụng `CustomerService.getCustomerByPhone()`. Không mặc định rằng API tìm kiếm kiểm tra định dạng số điện thoại giống API tạo khách hàng.

# 

# \---

# 

# \## 3. Tạo khách hàng mới

# 

# \### POST `/api/customers`

# 

# \*\*Request JSON:\*\*

# 

# ```json

# {

# &#x20; "fullName": "Nguyen Van An",

# &#x20; "phone": "0901234567"

# }

# ```

# 

# \*\*Response 201 – Ví dụ:\*\*

# 

# ```json

# {

# &#x20; "customerId": 103,

# &#x20; "fullName": "Nguyen Van An",

# &#x20; "phone": "0901234567",

# &#x20; "createdAt": "2026-11-14T10:00:00"

# }

# ```

# 

# \### Validation

# 

# | Trường | Bắt buộc | Quy tắc |

# |---|---|---|

# | `fullName` | Có | Không được để trống |

# | `phone` | Có | Gồm 10 đến 11 chữ số và không được trùng |

# 

# \### HTTP Status

# 

# | Mã | Ý nghĩa |

# |---|---|

# | 201 | Tạo khách hàng thành công |

# | 400 | Dữ liệu không hợp lệ |

# | 409 | Số điện thoại đã tồn tại |

# 

# \---

# 

# \## 4. Quản lý khách hàng

# 

# \### GET `/api/customers`

# 

# Lấy danh sách khách hàng.

# 

# \*\*Response 200 – Ví dụ:\*\*

# 

# ```json

# \[

# &#x20; {

# &#x20;   "customerId": 101,

# &#x20;   "fullName": "Nguyen Van An",

# &#x20;   "phone": "0901000101",

# &#x20;   "createdAt": "2026-11-14T03:52:51"

# &#x20; },

# &#x20; {

# &#x20;   "customerId": 102,

# &#x20;   "fullName": "Tran Thi Binh",

# &#x20;   "phone": "0901000102",

# &#x20;   "createdAt": "2026-11-14T03:52:51"

# &#x20; }

# ]

# ```

# 

# \### GET `/api/customers/{id}`

# 

# Lấy thông tin khách hàng theo ID số.

# 

# \*\*Ví dụ:\*\*

# 

# ```http

# GET /api/customers/101

# ```

# 

# \- `200 OK`: Tìm thấy khách hàng.

# \- `404 Not Found`: Khách hàng không tồn tại.

# 

# \### PUT `/api/customers/{id}`

# 

# Cập nhật tên và số điện thoại khách hàng.

# 

# \*\*Request mẫu:\*\*

# 

# ```http

# PUT /api/customers/101

# Content-Type: application/json

# ```

# 

# ```json

# {

# &#x20; "fullName": "Nguyen Van An Updated",

# &#x20; "phone": "0901234568"

# }

# ```

# 

# \- `200 OK`: Cập nhật thành công.

# \- `400 Bad Request`: Dữ liệu không hợp lệ.

# \- `404 Not Found`: Không tìm thấy khách hàng.

# \- `409 Conflict`: Số điện thoại trùng với khách hàng khác.

# 

# \### DELETE `/api/customers/{id}`

# 

# Xóa khách hàng theo ID.

# 

# \*\*Request mẫu:\*\*

# 

# ```http

# DELETE /api/customers/101

# ```

# 

# \- `204 No Content`: Xóa thành công.

# \- `404 Not Found`: Không tìm thấy khách hàng.

# \- `409 Conflict`: Khách hàng đang có thiết bị liên kết.

# 

# \*\*Quy tắc BUG-03:\*\* Hệ thống không cho phép xóa khách hàng khi vẫn tồn tại thiết bị thuộc khách hàng đó.

# 

# \*\*Response 409 đã kiểm thử:\*\*

# 

# ```json

# {

# &#x20; "status": 409,

# &#x20; "error": "409 CONFLICT",

# &#x20; "message": "Khong the xoa khach hang dang co thiet bi lien ket"

# }

# ```

# 

# \*\*Minh chứng:\*\* `docs/screenshots/BUG-03-after.png`.

# 

# \---

# 

# \## 5. Lấy danh sách nhóm sự cố

# 

# \### GET `/api/issue-categories`

# 

# Lấy danh sách nhóm sự cố dùng để phân loại yêu cầu bảo hành.

# 

# \*\*Request:\*\*

# 

# ```http

# GET /api/issue-categories

# ```

# 

# Không có Request Body.

# 

# \*\*Response 200 – Cấu trúc minh họa:\*\*

# 

# ```json

# \[

# &#x20; {

# &#x20;   "categoryId": 1,

# &#x20;   "name": "Man hinh"

# &#x20; },

# &#x20; {

# &#x20;   "categoryId": 2,

# &#x20;   "name": "Pin"

# &#x20; }

# ]

# ```

# 

# \*\*HTTP Status:\*\*

# 

# | Mã | Ý nghĩa |

# |---|---|

# | 200 | Lấy danh sách nhóm sự cố thành công |

# | 500 | Lỗi hệ thống |

# 

# \*\*Lưu ý:\*\* Cần đối chiếu tên trường và endpoint với `IssueCategoryController.java` trước khi coi ví dụ này là response thực tế.

# 

# \---

# 

# \## 6. Tạo phiếu bảo hành

# 

# \### POST `/api/tickets`

# 

# API tạo phiếu bảo hành và đồng thời tạo bản ghi thiết bị liên kết với khách hàng.

# 

# \*\*Request JSON:\*\*

# 

# ```json

# {

# &#x20; "customerId": 101,

# &#x20; "deviceName": "iPhone 15",

# &#x20; "deviceType": "Smartphone",

# &#x20; "serialNumber": "SN123456789",

# &#x20; "categoryId": 101,

# &#x20; "description": "Man hinh bi soc sau khi su dung",

# &#x20; "priority": "CAO"

# }

# ```

# 

# \*\*Response 201 – Ví dụ minh họa:\*\*

# 

# ```json

# {

# &#x20; "ticketId": 1,

# &#x20; "ticketCode": "BH-A1B2C3D4E5F60708",

# &#x20; "deviceName": "iPhone 15",

# &#x20; "deviceType": "Smartphone",

# &#x20; "serialNumber": "SN123456789",

# &#x20; "customerName": "Nguyen Van An",

# &#x20; "customerPhone": "0901000101",

# &#x20; "categoryId": 101,

# &#x20; "categoryName": "Man hinh",

# &#x20; "description": "Man hinh bi soc sau khi su dung",

# &#x20; "priority": "CAO",

# &#x20; "status": "MOI\_TIEP\_NHAN",

# &#x20; "receivedAt": "2026-11-14T10:00:00"

# }

# ```

# 

# \### Validation

# 

# | Trường | Bắt buộc | Quy tắc |

# |---|---|---|

# | `customerId` | Có | Khách hàng phải tồn tại trong hệ thống |

# | `deviceName` | Có | Không được để trống, tối đa 100 ký tự |

# | `deviceType` | Có | Không được để trống, tối đa 50 ký tự |

# | `serialNumber` | Có | Không được để trống, tối đa 100 ký tự |

# | `categoryId` | Có | Nhóm sự cố phải tồn tại trong hệ thống |

# | `description` | Có | Không được để trống, tối đa 1000 ký tự |

# | `priority` | Có | Chỉ nhận `THAP`, `TRUNG\_BINH` hoặc `CAO` |

# 

# \### Quy tắc khi tạo phiếu

# 

# \- Hệ thống kiểm tra khách hàng và nhóm sự cố có tồn tại hay không.

# \- Hệ thống tạo bản ghi thiết bị mới từ thông tin trong request.

# \- Hệ thống tự sinh `ticketCode` với tiền tố `BH-` và chuỗi dựa trên UUID.

# \- Hệ thống tự gán trạng thái ban đầu là `MOI\_TIEP\_NHAN`.

# \- Thao tác tạo thiết bị và phiếu được thực hiện trong một transaction.

# \- Response trả về thông tin phiếu, khách hàng, thiết bị và nhóm sự cố.

# 

# \### HTTP Status

# 

# | Mã | Ý nghĩa |

# |---|---|

# | 201 | Tạo phiếu bảo hành thành công |

# | 400 | Thiếu dữ liệu, dữ liệu quá dài hoặc mức ưu tiên không hợp lệ |

# | 404 | Không tìm thấy khách hàng hoặc nhóm sự cố |

# | 500 | Lỗi hệ thống ngoài dự kiến |

# 

# \*\*Lưu ý:\*\* `customerId` và `categoryId` trong ví dụ phải được thay bằng ID thực sự tồn tại khi kiểm thử.

# 

# \---

# 

# \## 7. Lấy danh sách phiếu bảo hành

# 

# \### GET `/api/tickets`

# 

# Lấy danh sách phiếu bảo hành, sắp xếp theo thời gian tiếp nhận mới nhất trước.

# 

# \*\*Request:\*\*

# 

# ```http

# GET /api/tickets

# ```

# 

# Không có Request Body.

# 

# \*\*Response 200 – Ví dụ minh họa:\*\*

# 

# ```json

# \[

# &#x20; {

# &#x20;   "ticketId": 1,

# &#x20;   "ticketCode": "DEMO-TICKET-001",

# &#x20;   "deviceName": "iPhone 15",

# &#x20;   "deviceType": "Smartphone",

# &#x20;   "serialNumber": "SN123456789",

# &#x20;   "customerName": "Nguyen Van An",

# &#x20;   "customerPhone": "0901000101",

# &#x20;   "categoryId": 101,

# &#x20;   "categoryName": "Man hinh",

# &#x20;   "description": "Man hinh bi soc",

# &#x20;   "priority": "CAO",

# &#x20;   "status": "MOI\_TIEP\_NHAN",

# &#x20;   "receivedAt": "2026-11-14T10:00:00"

# &#x20; }

# ]

# ```

# 

# \### HTTP Status

# 

# | Mã | Ý nghĩa |

# |---|---|

# | 200 | Lấy danh sách thành công |

# | 404 | Không tìm thấy dữ liệu liên kết cần thiết của một phiếu |

# | 500 | Lỗi hệ thống ngoài dự kiến |

# 

# \*\*Lưu ý:\*\* API chưa triển khai phân trang.

# 

# \---

# 

# \## 8. Xem chi tiết phiếu bảo hành

# 

# \### GET `/api/tickets/{id}`

# 

# API xem chi tiết phiếu bảo hành theo \*\*ID số\*\*.

# 

# \*\*Request mẫu:\*\*

# 

# ```http

# GET /api/tickets/1

# ```

# 

# \*\*Response 200 – Ví dụ minh họa:\*\*

# 

# ```json

# {

# &#x20; "ticketId": 1,

# &#x20; "ticketCode": "DEMO-TICKET-001",

# &#x20; "deviceName": "iPhone 15",

# &#x20; "deviceType": "Smartphone",

# &#x20; "serialNumber": "SN123456789",

# &#x20; "customerName": "Nguyen Van An",

# &#x20; "customerPhone": "0901000101",

# &#x20; "categoryId": 101,

# &#x20; "categoryName": "Man hinh",

# &#x20; "description": "Man hinh bi soc",

# &#x20; "priority": "CAO",

# &#x20; "status": "MOI\_TIEP\_NHAN",

# &#x20; "receivedAt": "2026-11-14T10:00:00"

# }

# ```

# 

# \### Validation

# 

# | Trường | Bắt buộc | Quy tắc |

# |---|---|---|

# | `id` | Có | ID số của phiếu bảo hành |

# 

# \### HTTP Status

# 

# | Mã | Ý nghĩa |

# |---|---|

# | 200 | Lấy chi tiết phiếu thành công |

# | 400 | Tham số ID không đúng định dạng |

# | 404 | Không tìm thấy phiếu hoặc dữ liệu liên kết |

# 

# \*\*Quan trọng:\*\* `ticketCode` là mã nghiệp vụ để hiển thị, không phải tham số được `TicketController` sử dụng để tìm phiếu.

# 

# \---

# 

# \## 9. Quy ước HTTP chung

# 

# | HTTP Status | Ý nghĩa |

# |---|---|

# | 200 OK | Yêu cầu thành công |

# | 201 Created | Tạo dữ liệu thành công |

# | 204 No Content | Xóa dữ liệu thành công, không trả về body |

# | 400 Bad Request | Dữ liệu đầu vào không hợp lệ |

# | 404 Not Found | Không tìm thấy tài nguyên |

# | 409 Conflict | Dữ liệu bị trùng hoặc vi phạm quy tắc nghiệp vụ |

# | 500 Internal Server Error | Lỗi hệ thống ngoài dự kiến |

# 

# \*\*Ví dụ response lỗi:\*\*

# 

# ```json

# {

# &#x20; "status": 404,

# &#x20; "error": "404 NOT\_FOUND",

# &#x20; "message": "Khong tim thay phieu bao hanh"

# }

# ```

# 

# Sau khi sửa BUG-01, API không trả về Java stack trace trong response lỗi.

# 

# \---

# 

# \## 10. Cập nhật phiếu bảo hành (BT2)

# 

# \### PUT `/api/tickets/{id}`

# 

# API cập nhật thông tin phân loại của phiếu bảo hành đã tồn tại.

# 

# \*\*Request mẫu:\*\*

# 

# ```http

# PUT /api/tickets/1

# Content-Type: application/json

# ```

# 

# \*\*Request JSON:\*\*

# 

# ```json

# {

# &#x20; "categoryId": 101,

# &#x20; "description": "Kiem tra cap nhat phieu bao hanh BT2",

# &#x20; "priority": "CAO"

# }

# ```

# 

# \### Validation

# 

# | Trường | Bắt buộc | Quy tắc |

# |---|---|---|

# | `categoryId` | Có | Nhóm sự cố phải tồn tại |

# | `description` | Có | Không được để trống, tối đa 1000 ký tự |

# | `priority` | Có | Chỉ nhận `THAP`, `TRUNG\_BINH` hoặc `CAO` |

# 

# \### HTTP Status

# 

# \- `200 OK`: Cập nhật thành công, trả về thông tin phiếu đã cập nhật.

# \- `400 Bad Request`: Mô tả hoặc mức ưu tiên không hợp lệ.

# \- `404 Not Found`: Không tìm thấy phiếu hoặc nhóm sự cố.

# 

# \*\*Lưu ý:\*\* API này chỉ cập nhật `categoryId`, `description` và `priority`; không cập nhật khách hàng hoặc thiết bị.

# 

# \---

# 

# \## 11. Xóa phiếu bảo hành (BT2)

# 

# \### DELETE `/api/tickets/{id}`

# 

# API xóa phiếu bảo hành theo ID số.

# 

# \*\*Request mẫu:\*\*

# 

# ```http

# DELETE /api/tickets/2

# ```

# 

# \### HTTP Status

# 

# \- `204 No Content`: Xóa thành công, không trả về nội dung.

# \- `404 Not Found`: Không tìm thấy phiếu bảo hành.

# 

# \### Minh chứng kiểm thử ngày 31/10/2026

# 

# Theo ghi nhận kiểm thử BT2:

# 

# \- Tạo phiếu thử nghiệm có `ticketId = 2` bằng POST thành công.

# \- Sau thao tác DELETE, `GET /api/tickets/2` trả về `404 Not Found`.

# \- Danh sách `GET /api/tickets` không còn phiếu ID 2.

# \- Phiếu ID 1 vẫn được giữ nguyên.

# \- Chưa ghi nhận trực tiếp mã HTTP của lần DELETE đầu tiên.

# 

# \*\*Ghi chú:\*\* Theo mã nguồn `TicketController.java`, thao tác DELETE thành công được thiết kế trả về `204 No Content`.

# 

# \---

# 

# \## 12. Giới hạn hiện tại và tài liệu liên quan

# 

# \### Giới hạn

# 

# \- Chưa triển khai xác thực người dùng và phân quyền theo vai trò.

# \- Chưa triển khai phân trang danh sách phiếu.

# \- Chưa cấu hình HTTPS cho môi trường production.

# \- Chưa xác nhận trực tiếp toàn bộ endpoint của module thiết bị và nhóm sự cố.

# 

# \### Tài liệu liên quan

# 

# \- `docs/api-docs/README.md` – Tài liệu API tiếng Anh dành cho track SE.

# \- `docs/test-plan.md` – Kế hoạch kiểm thử.

# \- `docs/test-report.md` – Báo cáo kết quả kiểm thử.

# \- `docs/bug-log.md` – Nhật ký lỗi và cách khắc phục.

# \- `docs/deployment-guide.md` – Hướng dẫn triển khai Docker.

# \- `docs/checklist-bao-mat.md` – Checklist bảo mật.

