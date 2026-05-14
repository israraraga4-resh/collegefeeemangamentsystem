# College Fee Payment System
### Java Dynamic Web Project | JSP + Servlets + JDBC + MySQL

---

## Project Structure

```
CollegeFeeWebApp/
├── database_setup.sql              ← Run this first in MySQL
├── WebContent/
│   ├── index.jsp                   ← Dashboard / Home
│   ├── feepaymentadd.jsp           ← Add Payment form
│   ├── feepaymentupdate.jsp        ← Update Payment (search + edit)
│   ├── feepaymentdelete.jsp        ← Delete Payment (confirm + delete)
│   ├── feepaymentdisplay.jsp       ← View all records (filterable)
│   ├── reports.jsp                 ← Report selection page
│   ├── report_result.jsp           ← Report output table
│   ├── common_styles.jsp           ← Shared CSS (dark theme)
│   ├── common_nav.jsp              ← Shared navigation bar
│   └── WEB-INF/
│       └── web.xml                 ← Servlet mappings
└── src/
    └── com/
        ├── model/
        │   └── FeePayment.java     ← Model (POJO)
        ├── dao/
        │   ├── DBConnection.java   ← JDBC connection utility
        │   └── FeePaymentDAO.java  ← All DB operations (prepared stmts)
        └── servlet/
            ├── AddFeePaymentServlet.java
            ├── UpdateFeePaymentServlet.java
            ├── DeleteFeePaymentServlet.java
            ├── DisplayFeePaymentsServlet.java
            └── ReportServlet.java
```

---

## Setup Instructions

### 1. Database
```sql
-- In MySQL Workbench / terminal:
source database_setup.sql;
```
If your MySQL credentials differ from root/root, update:
`src/com/dao/DBConnection.java` → USERNAME, PASSWORD

### 2. Eclipse (Dynamic Web Project)
1. **File → Import → Existing Projects into Workspace** → select this folder
2. Right-click project → **Build Path → Add External JARs**:
   - `mysql-connector-j-8.x.x.jar`  (download from mysql.com)
   - Place jar also in `WebContent/WEB-INF/lib/`
3. Right-click project → **Run As → Run on Server** (Tomcat 9+)

### 3. Access
```
http://localhost:8080/CollegeFeeWebApp/
```

---

## URL Mappings

| URL                    | Servlet                      | Method |
|------------------------|------------------------------|--------|
| `/AddFeePayment`       | AddFeePaymentServlet         | GET/POST |
| `/UpdateFeePayment`    | UpdateFeePaymentServlet      | GET/POST |
| `/DeleteFeePayment`    | DeleteFeePaymentServlet      | GET/POST |
| `/DisplayFeePayments`  | DisplayFeePaymentsServlet    | GET |
| `/Report`              | ReportServlet                | GET/POST |

---

## Modules

| Module       | Description |
|--------------|-------------|
| **FeeAdd**   | Record new payment with validation (ID, name, date, amount, status) |
| **FeeUpdate**| Search by Payment ID, edit all fields, save with validation |
| **FeeDelete**| Search, preview record, confirm then permanently delete |
| **FeeDisplay**| Paginated table of all records; inline edit/delete links; live filter |
| **Reports**  | 3 reports: Overdue list, Unpaid-in-period, Total-collection-by-range |

---

## Reports

| Report                      | Input         | Output |
|-----------------------------|---------------|--------|
| Students with overdue payments | None       | Table of overdue records |
| Students unpaid in period   | Date range    | Table of Pending+Overdue in range |
| Total fee collection        | Date range    | Sum of Paid + full table |

---

## Design Highlights
- **MVC Architecture**: Model (FeePayment.java) → DAO layer → Servlet controller → JSP view
- **Prepared Statements**: All queries use `PreparedStatement` (SQL injection safe)
- **Exception Handling**: try-catch in all DAO methods and servlets; errors forwarded as request attributes
- **Input Validation**: Both client-side (JavaScript) and server-side (Java) validation
- **Dark UI**: Responsive dark theme with status badges, live table filtering, and print-friendly report CSS
