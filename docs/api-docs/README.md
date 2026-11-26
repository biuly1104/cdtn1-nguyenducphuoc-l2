# API Documentation – Mekong Mobile Smart CRM



**Project:** Mekong Mobile Smart CRM

**Business Process:** L2 – Warranty Request Reception and Classification

**Track:** Software Engineering (SE)

**Student:** Nguyen Duc Phuoc – 2374802010402



## 1. Overview



This document describes the REST APIs implemented in the Smart CRM prototype.



**Base URLs:**



- Direct backend: `http://localhost:8080/api`

- Through Docker Nginx: `http://localhost:3000/api`



**Content type:** `application/json`



**Authentication:** Not implemented in this prototype. The endpoints do not currently require an access token. The application must not be exposed publicly without appropriate authentication and authorization.



## 2. Ticket API Endpoints



| Method | Endpoint | Purpose | Success | Possible Errors |

|---|---|---|---|---|

| GET | `/api/tickets` | List warranty tickets | 200 | 500 |

| GET | `/api/tickets/{id}` | Retrieve a ticket by numeric ID | 200 | 404 |

| POST | `/api/tickets` | Create a warranty ticket and device record | 201 | 400, 404 |

| PUT | `/api/tickets/{id}` | Update ticket classification | 200 | 400, 404 |

| DELETE | `/api/tickets/{id}` | Delete a warranty ticket | 204 | 404 |



### 2.1. GET /api/tickets



Returns warranty tickets ordered by reception time, newest first.



**Request:**



```http

GET /api/tickets

```



**Success:** `200 OK`



**Example response (illustrative):**



```json

[

  {

    "ticketId": 101,

    "ticketCode": "DEMO-TICKET-001",

    "deviceName": "iPhone 13",

    "deviceType": "Smartphone",

    "serialNumber": "DEMO-SN-001",

    "customerName": "Nguyen Van An",

    "customerPhone": "0901000101",

    "categoryId": 101,

    "categoryName": "Screen",

    "description": "Screen issue",

    "priority": "CAO",

    "status": "MOI_TIEP_NHAN",

    "receivedAt": "2026-11-14T03:52:51"

  }

]

```



The example is illustrative. Actual values depend on the database.



**Parameters:** None.

**Pagination:** Not implemented.



### 2.2. GET /api/tickets/{id}



Returns one ticket by its numeric database ID.



**Request:**



```http

GET /api/tickets/101

```



**Path parameter:** `id` — required numeric ticket ID.



**Success:** `200 OK`, with the ticket fields described in section 2.1.



**Error:** `404 Not Found` when the ticket does not exist.



### 2.3. POST /api/tickets



Creates a new warranty ticket. The backend also creates a device record linked to the specified customer.



**Request:**



```http

POST /api/tickets

Content-Type: application/json

```



**Example request body:**



```json

{

  "customerId": 101,

  "deviceName": "iPhone 15",

  "deviceType": "Smartphone",

  "serialNumber": "TEST-SN-001",

  "categoryId": 101,

  "description": "Screen flickers during use",

  "priority": "CAO"

}

```



**Success:** `201 Created`, returning the created ticket in the format described in section 2.1.



**Validation rules:**



| Field | Required | Rule |

|---|---|---|

| `customerId` | Yes | Must reference an existing customer |

| `deviceName` | Yes | Nonblank, maximum 100 characters |

| `deviceType` | Yes | Nonblank, maximum 50 characters |

| `serialNumber` | Yes | Nonblank, maximum 100 characters |

| `categoryId` | Yes | Must reference an existing issue category |

| `description` | Yes | Nonblank, maximum 1,000 characters |

| `priority` | Yes | `THAP`, `TRUNG_BINH`, or `CAO` |



**Errors:**



- `400 Bad Request`: Missing, blank, oversized, or invalid input.

- `404 Not Found`: Customer or issue category does not exist.



**Business rules:**



- A unique ticket code is generated using a UUID-based value prefixed with `BH-`.

- The initial ticket status is `MOI_TIEP_NHAN`.

- Device and ticket creation occur within a transaction.



### 2.4. PUT /api/tickets/{id}



Updates the category, description, and priority of an existing ticket.



**Request:**



```http

PUT /api/tickets/101

Content-Type: application/json

```



**Example request body:**



```json

{

  "categoryId": 101,

  "description": "Screen issue confirmed during inspection",

  "priority": "TRUNG_BINH"

}

```



**Success:** `200 OK`, returning the updated ticket.



**Validation:**



- `categoryId` must reference an existing category.

- `description` must be nonblank and no longer than 1,000 characters.

- `priority` must be `THAP`, `TRUNG_BINH`, or `CAO`.



**Errors:**



- `400 Bad Request`: Invalid description or priority.

- `404 Not Found`: Ticket or category does not exist.



### 2.5. DELETE /api/tickets/{id}



Deletes an existing ticket by numeric ID.



**Request:**



```http

DELETE /api/tickets/101

```



**Success:** `204 No Content`.



**Error:** `404 Not Found` if the ticket does not exist.



**Warning:** This operation changes database records. Use test data when verifying it.



## 3. Customer API Endpoints



The following endpoints are implemented by `CustomerController`.



| Method | Endpoint | Purpose | Success | Possible Errors |

|---|---|---|---|---|

| GET | `/api/customers` | List customers | 200 | 500 |

| GET | `/api/customers/{id}` | Retrieve a customer by ID | 200 | 404 |

| GET | `/api/customers/search?phone={phone}` | Find a customer by phone | 200 | 404 |

| POST | `/api/customers` | Create a customer | 201 | 400, 409 |

| PUT | `/api/customers/{id}` | Update a customer | 200 | 400, 404, 409 |

| DELETE | `/api/customers/{id}` | Delete a customer | 204 | 404, 409 |



### 3.1. Customer Response Format



**Example GET request:**



```http

GET /api/customers/101

```



**Example response:**



```json

{

  "createdAt": "2026-11-14T03:52:51",

  "customerId": 101,

  "fullName": "Nguyen Van An",

  "phone": "0901000101"

}

```



The `GET /api/customers` endpoint returns an array of customer objects.



### 3.2. Search Customer by Phone



```http

GET /api/customers/search?phone=0901000101

```



**Success:** `200 OK` with a customer object.



**Error:** `404 Not Found` when no matching customer exists.



### 3.3. Create Customer



```http

POST /api/customers

Content-Type: application/json

```



**Request body:**



```json

{

  "fullName": "Test Customer",

  "phone": "0901234567"

}

```



**Success:** `201 Created`, returning the saved customer.



**Validation:**



- `fullName`: Required, nonblank.

- `phone`: Required, exactly 10 or 11 numeric digits.

- Phone numbers must be unique.



**Errors:** `400 Bad Request` for invalid input; `409 Conflict` for a duplicate phone number.



### 3.4. Update Customer



```http

PUT /api/customers/101

Content-Type: application/json

```



**Request body:**



```json

{

  "fullName": "Updated Customer",

  "phone": "0901234568"

}

```



**Success:** `200 OK`.



**Errors:** `400` for invalid input, `404` for an unknown customer, and `409` for a phone number belonging to another customer.



### 3.5. Delete Customer



```http

DELETE /api/customers/101

```



**Success:** `204 No Content` when the customer has no linked devices.



**Errors:**



- `404 Not Found`: Customer does not exist.

- `409 Conflict`: Customer has linked devices and cannot be deleted.



**Verified BUG-03 retest:**



```http

DELETE /api/customers/101

```



**Response:** `409 Conflict`



```json

{

  "status": 409,

  "error": "409 CONFLICT",

  "message": "Khong the xoa khach hang dang co thiet bi lien ket"

}

```



Evidence: `docs/screenshots/BUG-03-after.png`.


## 4. Issue Category API

| Method | Endpoint | Purpose | Success |
|---|---|---|---|
| GET | `/api/issue-categories` | List all issue categories | 200 |

### 4.1. GET /api/issue-categories

Returns all available warranty issue categories.

**Request:**

```http
GET /api/issue-categories
```

**Parameters:** None.

**Request body:** Not required.

**Success:** `200 OK`.

**Content-Type:** `application/json`.

**Verified response:**

```json
[
  {
    "categoryId": 101,
    "name": "Loi man hinh"
  },
  {
    "categoryId": 103,
    "name": "Loi phan mem"
  },
  {
    "categoryId": 102,
    "name": "Loi pin"
  }
]
```

**Business rules:**

- Categories are retrieved from the database.
- Category IDs are used when creating or updating warranty tickets.
- No guaranteed sorting order is implemented.
- Category creation, update, and deletion endpoints are not implemented.

**Testing evidence:**

- Test date: 2026-11-26.
- Environment: Independent Docker Compose retest.
- Actual HTTP status: 200 OK.
- Actual result: Three seeded issue categories returned.
- Test result: PASS.


## 5. Common Error Handling



The backend uses an API exception handler to return structured errors.



**Example:**



```json

{

  "status": 404,

  "error": "404 NOT_FOUND",

  "message": "Khong tim thay phieu bao hanh"

}

```



Common status codes:



| Status | Meaning |

|---|---|

| 200 | Request successful |

| 201 | Resource created |

| 204 | Resource deleted successfully |

| 400 | Invalid request data |

| 404 | Resource not found |

| 409 | Business or data conflict |

| 500 | Unexpected server error |



Java stack traces are not included in API error responses after the BUG-01 fix.



## 6. Limitations and Testing Evidence



**Current limitations:**



- Authentication and role-based authorization are not implemented.

- Pagination, filtering, and rate limiting are not implemented for ticket listings.

- The prototype uses HTTP on localhost, without production HTTPS configuration.

- A standalone `GET /api/devices` endpoint was not found in the running application; it must not be assumed to exist.



**Testing evidence:**



- `docs/test-report.md` — 12 API test cases passed.

- `docs/bug-log.md` — BUG-01, BUG-02, and BUG-03.

- `docs/screenshots/BUG-03-after.png` — Customer deletion conflict retest.

- `docs/screenshots/bt3-maven-7-tests-pass.png` — Seven Maven tests passed.

- `docs/screenshots/bt3-clean-clone-success.png` — Successful deployment from a clean GitHub clone.



## 7. API Coverage and Deployment Retest

| API Module | Implemented | Documented |
|---|---:|---:|
| Customer API | 6 | 6 |
| Ticket API | 5 | 5 |
| Issue Category API | 1 | 1 |
| Total | 12 | 12 |

**API documentation coverage: 100% (12/12 endpoints).**

All endpoints were verified against the actual controller mappings and service implementations.

### Deployment Retest - 2026-11-26

- Independent Docker Compose environment: PASS.
- Two-command deployment without manual environment configuration: PASS.
- MySQL healthcheck: PASS.
- Backend and frontend startup: PASS.
- GET /api/tickets: HTTP 200, two demo tickets returned.
- GET /api/issue-categories: HTTP 200, three categories returned.
- Frontend ticket listing: PASS.

**Evidence:** [Deployment retest screenshot](../screenshots/bt3-retest-two-command-success.png).

**Note:** Documentation coverage does not imply that every endpoint was retested on this date. The prototype is intended for local demonstration, not production deployment.

