
-- Seed data for Mekong Mobile Smart CRM
-- Safe to execute repeatedly without duplicating these records.

INSERT INTO customer (customer_id, full_name, phone)
VALUES
    (101, 'Nguyen Van An', '0901000101'),
    (102, 'Tran Thi Binh', '0901000102')
ON DUPLICATE KEY UPDATE customer_id = customer_id;

INSERT INTO issue_category (category_id, name)
VALUES
    (101, 'Loi man hinh'),
    (102, 'Loi pin'),
    (103, 'Loi phan mem')
ON DUPLICATE KEY UPDATE category_id = category_id;

INSERT INTO device
    (device_id, customer_id, device_name, device_type, serial_number)
VALUES
    (101, 101, 'iPhone 13', 'Dien thoai', 'DEMO-IP13-001'),
    (102, 102, 'Samsung Galaxy A54', 'Dien thoai', 'DEMO-A54-001')
ON DUPLICATE KEY UPDATE device_id = device_id;

INSERT INTO ticket
    (ticket_id, ticket_code, device_id, category_id, description, priority, status)
VALUES
    (101, 'DEMO-TICKET-001', 101, 101, 'Man hinh bi soc', 'CAO', 'MOI_TIEP_NHAN'),
    (102, 'DEMO-TICKET-002', 102, 102, 'Pin sut nhanh', 'TRUNG_BINH', 'MOI_TIEP_NHAN')
ON DUPLICATE KEY UPDATE ticket_id = ticket_id;

