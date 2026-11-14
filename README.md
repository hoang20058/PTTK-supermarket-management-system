# Hệ thống Quản lý Siêu thị Online - Offline (Supermarket Management System)

## 1. Thông tin Học phần & Sinh viên thực hiện
- **Học phần:** Phân tích và Thiết kế Hệ thống Thông tin (Information System Analysis and Design)
- **Sinh viên thực hiện:** Hoàng Tiến Đạt
- **Mã sinh viên:** B23DCCE015
- **Đề tài:** Phân tích, thiết kế và cài đặt Hệ thống Quản lý Siêu thị kết hợp Online và Offline

---

## 2. Giới thiệu Hệ thống
Hệ thống Quản lý Siêu thị Online - Offline hỗ trợ quản lý đồng bộ hoạt động kinh doanh của siêu thị trên cả hai kênh trực tuyến (Online) và tại quầy (Offline), bao gồm: quản lý người dùng (khách hàng, nhân viên bán hàng, nhân viên kho, nhân viên giao hàng, quản lý), quản lý danh mục và mặt hàng, giỏ hàng, đơn đặt hàng trực tuyến, hóa đơn bán hàng tại quầy, hóa đơn nhập kho từ nhà cung cấp và báo cáo thống kê.

Trong phạm vi bài tập lớn môn **Phân tích và Thiết kế Hệ thống Thông tin**, hệ thống được cài đặt hoàn chỉnh theo đúng **Sơ đồ Lớp Thiết kế (Design Class Diagram)**, **Sơ đồ Tuần tự (Sequence Diagram)**, **Sơ đồ Giao tiếp (Communication Diagram)**, **Sơ đồ Hoạt động (Activity Diagram)**, **Sơ đồ Trạng thái (State Diagram)** và **Sơ đồ Thực thể Liên kết (ERD)** cho 2 mô-đun nghiệp vụ trọng tâm:

### Module 1: Khách hàng tìm kiếm mặt hàng (*Search Item*)
- **Tác nhân:** Khách hàng (`Customer`).
- **Luồng giao diện & nghiệp vụ:**
  1. Từ trang chủ khách hàng (`HomeView.jsp`), chọn chức năng **Tìm kiếm mặt hàng**.
  2. Tại giao diện tìm kiếm (`searchItemView.jsp`), nhập từ khóa tên mặt hàng (`txtItemName`) và nhấn **Tìm kiếm** (`btnSearch`).
  3. Trang `searchItemView.jsp` gọi trực tiếp `ItemDAO.searchItembyName(keyword)` để truy vấn danh sách mặt hàng khớp từ khóa, hiển thị bảng kết quả (`tblItemList`) có phân trang (10 mặt hàng/trang).
  4. Khi khách hàng nhấn **Xem** trên một mặt hàng, trang chi tiết (`itemDetailView.jsp`) hiển thị đầy đủ thông tin mặt hàng và gọi `SupplierDAO.getSupplierNamebyItem(itemId)` để lấy tên nhà cung cấp của mặt hàng đó.

### Module 2: Quản lý xem thống kê nhà cung cấp theo doanh thu nhập (*View Supplier Statistics by Import Revenue*)
- **Tác nhân:** Quản lý (`Manager`).
- **Luồng giao diện & nghiệp vụ:**
  1. Từ trang chủ quản lý (`ManagerHomeView.jsp`), chọn chức năng **Xem báo cáo thống kê** (`btnStatistics`) để mở giao diện chọn loại báo cáo (`StatisticsView.jsp`).
  2. Chọn **Thống kê nhà cung cấp theo doanh thu nhập** (`btnSupplierStat`) để mở giao diện `SupplierStatisticsView.jsp`.
  3. Nhập khoảng thời gian bắt đầu (`txtStartDate`) và kết thúc (`txtEndDate`), nhấn **Thống kê** (`btnStat`).
  4. Trang `SupplierStatisticsView.jsp` gọi `SupplierStatDAO.getSupplierbyPeriod(startDate, endDate)` để thống kê số lần nhập hàng (`totalInvoiceCount`) và tổng tiền nhập (`importRevenue`) của từng nhà cung cấp trong kỳ, hiển thị lên bảng `tblSupplierList`.
  5. Khi nhấn **Chi tiết** vào một nhà cung cấp, hệ thống chuyển sang `SupplierImportInvoiceView.jsp`, gọi `ImportInvoiceDAO.getImportInvoicebySupplier(supplier, startDate, endDate)` để liệt kê toàn bộ hóa đơn nhập của nhà cung cấp đó trong khoảng thời gian đã chọn.
  6. Khi nhấn **Xem chi tiết** vào một hóa đơn nhập, hệ thống chuyển sang `ImportInvoiceItemListView.jsp`, gọi `ImportInvoiceDAO.getImportInvoiceDetail(importInvoiceId)` để hiển thị thông tin hóa đơn, nhân viên kho phụ trách và danh sách chi tiết từng mặt hàng, số lượng, đơn giá nhập, thành tiền.

---

## 3. Kiến trúc & Công nghệ Sử dụng
Hệ thống tuân thủ chặt chẽ kiến trúc phân tầng **View – DAO – Model** và thông số trên **Sơ đồ Triển khai (Deployment Diagram)**:

| Tầng / Thành phần | Công nghệ & Phiên bản hỗ trợ | Chi tiết cài đặt trong dự án |
| :--- | :--- | :--- |
| **Client** | Web Browser (Chrome 90+ / Edge 90+ / Firefox 88+) | Giao diện **HTML5 thuần** (Pure HTML Table Layout, không sử dụng framework CSS/JS bên ngoài) |
| **Web Server** | - Ubuntu Server 20.04 – 24.04 LTS (hoặc Windows 10/11)<br>- Apache Tomcat 9.0.x – 10.1.x (JSP 2.3 – 3.1, EL 3.0 – 5.0)<br>- JDK 17 – 25 LTS<br>- MySQL Connector/J 8.0.x – 8.4.x (JDBC 4.2 – 4.3) | - Thư viện đính kèm: `mysql-connector-j-8.3.0.jar`<br>- Gói triển khai: `supermarket.war`<br>- Giao thức: `HTTP, TLS 1.2+, TCP/IP 8080/8443` |
| **Database Server** | - MySQL Server 8.0.x – 8.4.x<br>- Storage Engine: `InnoDB`<br>- Charset / Collation: `utf8mb4` | - Tệp cấu trúc bảng: `database/schema.sql` (19 bảng)<br>- Tệp dữ liệu mẫu: `database/seed.sql`<br>- Giao thức: `JDBC, MySQL protocol, TCP/IP 3306` |

---

## 4. Cấu trúc Thư mục Dự án

```text
PTTK-supermarket-management-system/
├── database/                                  # Kịch bản Cơ sở dữ liệu MySQL
│   ├── schema.sql                             # Khởi tạo cấu trúc 19 bảng chuẩn theo ERD (PK, FK, InnoDB, utf8mb4)
│   └── seed.sql                               # Dữ liệu mẫu phục vụ kiểm thử chức năng tìm kiếm & thống kê
├── sieu_thi_system/                           # Mã nguồn ứng dụng Web (Maven / NetBeans Web Project)
│   ├── src/
│   │   ├── dao/                               # Tầng truy xuất dữ liệu (Data Access Object)
│   │   │   ├── DAO.java                       # Lớp cơ sở quản lý kết nối JDBC tới MySQL
│   │   │   ├── ItemDAO.java                   # Truy vấn tìm kiếm mặt hàng theo tên (Module 1)
│   │   │   ├── SupplierDAO.java               # Truy vấn nhà cung cấp theo mặt hàng (Module 1)
│   │   │   ├── SupplierStatDAO.java           # Thống kê nhà cung cấp theo khoảng thời gian (Module 2)
│   │   │   └── ImportInvoiceDAO.java          # Truy vấn hóa đơn nhập và chi tiết hóa đơn nhập (Module 2)
│   │   └── model/                             # Tầng thực thể nghiệp vụ (Entity / Model)
│   │       ├── User.java                      # Lớp người dùng cơ sở
│   │       ├── Address.java                   # Địa chỉ người dùng
│   │       ├── PhoneNumber.java               # Số điện thoại người dùng
│   │       ├── Staff.java                     # Nhân viên (kế thừa User)
│   │       ├── WarehouseStaff.java            # Nhân viên kho (kế thừa Staff)
│   │       ├── ItemCategory.java              # Danh mục mặt hàng
│   │       ├── Item.java                      # Mặt hàng
│   │       ├── Supplier.java                  # Nhà cung cấp
│   │       ├── SupplierStat.java              # Thống kê nhà cung cấp (kế thừa Supplier)
│   │       ├── ImportInvoice.java             # Hóa đơn nhập hàng
│   │       └── ImportInvoiceDetail.java       # Chi tiết hóa đơn nhập hàng
│   ├── web/                                   # Tầng giao diện người dùng (JSP Views & Tài nguyên tĩnh)
│   │   ├── index.jsp                          # Trang điều hướng trung tâm giữa 2 phân hệ
│   │   ├── images/                            # Hình ảnh minh họa mặt hàng
│   │   ├── view/
│   │   │   ├── Customer/                      # Các trang JSP của Khách hàng (Module 1)
│   │   │   │   ├── HomeView.jsp
│   │   │   │   ├── searchItemView.jsp
│   │   │   │   └── itemDetailView.jsp
│   │   │   ├── Manager/                       # Các trang JSP của Quản lý (Module 2)
│   │   │   │   ├── ManagerHomeView.jsp
│   │   │   │   ├── StatisticsView.jsp
│   │   │   │   ├── SupplierStatisticsView.jsp
│   │   │   │   ├── SupplierImportInvoiceView.jsp
│   │   │   │   └── ImportInvoiceItemListView.jsp
│   │   │   ├── User/
│   │   │   ├── Saler/
│   │   │   └── warehouse/
│   │   ├── META-INF/
│   │   │   └── context.xml                    # Cấu hình Context Path (/supermarket)
│   │   └── WEB-INF/
│   │       ├── web.xml                        # Cấu hình ứng dụng Web & Welcome File
│   │       └── lib/
│   │           └── mysql-connector-j-8.3.0.jar
│   ├── pom.xml                                # Cấu hình biên dịch và đóng gói Maven WAR
│   └── nb-configuration.xml                   # Cấu hình mở nhanh trên Apache NetBeans IDE
├── supermarket.war                            # Gói ứng dụng Web đã biên dịch sẵn sàng triển khai lên Tomcat
└── README.md                                  # Tài liệu hướng dẫn dự án
```

---

## 5. Hướng dẫn Cài đặt & Chạy Chương trình

### Bước 1: Khởi tạo Cơ sở dữ liệu MySQL
Mở **MySQL Workbench** hoặc dòng lệnh `mysql` và chạy lần lượt 2 file trong thư mục `database/`:

```sql
SOURCE database/schema.sql;
SOURCE database/seed.sql;
```
*(Hoặc chạy bằng dòng lệnh với tài khoản `root`):*
```bash
mysql -u root -p --default-character-set=utf8mb4 < database/schema.sql
mysql -u root -p --default-character-set=utf8mb4 < database/seed.sql
```

### Bước 2: Kiểm tra cấu hình kết nối CSDL
Trong file `sieu_thi_system/src/dao/DAO.java`, thông số kết nối mặc định được cấu hình như sau (có thể điều chỉnh `USER` / `PASSWORD` hoặc truyền qua biến môi trường `DB_URL`, `DB_USER`, `DB_PASSWORD` nếu máy cá nhân dùng mật khẩu khác):
- **URL:** `jdbc:mysql://localhost:3306/sieu_thi_db?useSSL=false&allowPublicKeyRetrieval=true&characterEncoding=UTF-8`
- **Database:** `sieu_thi_db`
- **User mặc định:** `root`

### Bước 3: Triển khai và Chạy Ứng dụng

#### Cách 1: Triển khai trực tiếp từ gói `supermarket.war`
1. Sao chép file `supermarket.war` vào thư mục `webapps/` của **Apache Tomcat** (phiên bản 9.0.x – 10.1.x).
2. Khởi động Tomcat (`bin/startup.bat` trên Windows hoặc `bin/startup.sh` trên Linux).
3. Mở trình duyệt và truy cập:
   - Trang điều hướng chung: `http://localhost:8080/supermarket/`
   - Phân hệ Khách hàng (Module 1): `http://localhost:8080/supermarket/view/Customer/HomeView.jsp`
   - Phân hệ Quản lý (Module 2): `http://localhost:8080/supermarket/view/Manager/ManagerHomeView.jsp`

#### Cách 2: Mở và chạy từ mã nguồn `sieu_thi_system` bằng IDE / Maven
1. Mở thư mục `sieu_thi_system` trong **Apache NetBeans**, **IntelliJ IDEA** hoặc **Eclipse**.
2. Để đóng gói lại file `.war` bằng Maven:
   ```bash
   cd sieu_thi_system
   mvn clean package
   ```
   File đóng gói mới sẽ được tạo tại `sieu_thi_system/target/supermarket.war`.
