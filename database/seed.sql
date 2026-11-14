-- ============================================================================
-- SEED.SQL - DỮ LIỆU MẪU HỆ THỐNG SIÊU THỊ (MODULE 1 & MODULE 2)
-- Dữ liệu mẫu: 28 mặt hàng, 8 nhà cung cấp, 24 phiếu nhập, 64 dòng chi tiết
-- Chạy sau khi đã chạy schema.sql
-- ============================================================================

USE `sieuthi`;

-- A. Người dùng (tblUser)
INSERT INTO `tblUser` (`id`, `username`, `password`, `fullname`, `email`, `dateOfBirth`, `registrationDate`) VALUES
(1, 'admin', 'admin123', 'Quản trị viên Hệ thống', 'admin@sieuthi.vn', '1988-03-15', '2025-01-01'),
(2, 'quanly01', '123456', 'Nguyễn Văn An', 'an.nguyen@sieuthi.vn', '1985-06-20', '2025-01-10'),
(3, 'quanly02', '123456', 'Trần Thị Bình', 'binh.tran@sieuthi.vn', '1990-11-12', '2025-02-01'),
(4, 'kho01', '123456', 'Lê Văn Cường', 'cuong.le@sieuthi.vn', '1992-04-05', '2025-01-15'),
(5, 'kho02', '123456', 'Phạm Thị Dung', 'dung.pham@sieuthi.vn', '1995-09-18', '2025-02-10'),
(6, 'kho03', '123456', 'Hoàng Văn Em', 'em.hoang@sieuthi.vn', '1994-12-25', '2025-03-01'),
(7, 'banhang01', '123456', 'Vũ Thị Giang', 'giang.vu@sieuthi.vn', '1998-07-08', '2025-04-01'),
(8, 'banhang02', '123456', 'Đỗ Văn Hải', 'hai.do@sieuthi.vn', '1999-01-22', '2025-04-15'),
(9, 'khach01', '123456', 'Đặng Đình Hùng', 'hung.dang@gmail.com', '1993-05-14', '2025-05-01'),
(10, 'khach02', '123456', 'Bùi Thị Mai', 'mai.bui@gmail.com', '1997-10-30', '2025-05-10');

-- B. Địa chỉ (tblAddress)
INSERT INTO `tblAddress` (`id`, `City`, `ward`, `detail`, `tblUserid1`) VALUES
(1, 'Hà Nội', 'Mộ Lao', 'Số 10 đường Trần Phú, Hà Đông', 1),
(2, 'Hà Nội', 'Văn Quán', 'Số 25 đường Nguyễn Khuyến, Hà Đông', 2),
(3, 'Hà Nội', 'Thanh Xuân Bắc', 'Tòa nhà Thăng Long, Nguyễn Trãi', 3),
(4, 'Hà Nội', 'Yết Kiêu', 'Số 48 đường Phan Đình Phùng, Hà Đông', 4),
(5, 'Hà Nội', 'Phúc La', 'Khu đô thị Xa La, Hà Đông', 5),
(6, 'Hà Nội', 'Đại Mỗ', 'Số 88 đường Quang Trung, Nam Từ Liêm', 6),
(7, 'Hà Nội', 'Trung Hòa', 'Số 12 đường Hoàng Đạo Thúy, Cầu Giấy', 7),
(8, 'Hà Nội', 'Dịch Vọng', 'Số 55 đường Trần Thái Tông, Cầu Giấy', 8),
(9, 'Hà Nội', 'Bách Khoa', 'Số 102 đường Giải Phóng, Hai Bà Trưng', 9),
(10, 'Hà Nội', 'Kim Liên', 'Số 36 phố Đào Duy Anh, Đống Đa', 10);

-- C. Số điện thoại (tblPhoneNumber)
INSERT INTO `tblPhoneNumber` (`id`, `phoneNumber`, `tblUserid`) VALUES
(1, '0981112233', 1),
(2, '0982223344', 2),
(3, '0983334455', 3),
(4, '0984445566', 4),
(5, '0985556677', 5),
(6, '0986667788', 6),
(7, '0987778899', 7),
(8, '0988889900', 8),
(9, '0912345678', 9),
(10, '0918765432', 10);

-- D. Nhân viên (tblStaff)
INSERT INTO `tblStaff` (`tblUserid`, `position`) VALUES
(2, 'Quản lý siêu thị'),
(3, 'Phó quản lý siêu thị'),
(4, 'Nhân viên kho'),
(5, 'Nhân viên kho'),
(6, 'Nhân viên tiếp nhận kho'),
(7, 'Nhân viên thu ngân'),
(8, 'Nhân viên bán hàng');

-- E. Nhân viên kho (tblWarehouseStaff)
INSERT INTO `tblWarehouseStaff` (`tblStafftblUserid`) VALUES
(4),
(5),
(6);

-- F. Danh mục mặt hàng (tblItemCategory)
INSERT INTO `tblItemCategory` (`id`, `categoryName`, `description`) VALUES
(1, 'Nước giải khát & Nước khoáng', 'Các loại nước ngọt có ga, nước khoáng tinh khiết, nước ép trái cây, trà đóng chai'),
(2, 'Mì ăn liền & Lương thực khô', 'Mì ăn liền, miến, phở khô, bún khô, cháo gói các thương hiệu nổi tiếng'),
(3, 'Sữa & Sản phẩm từ sữa', 'Sữa tươi tiệt trùng, sữa chua ăn, sữa đặc có đường, sữa hạt dinh dưỡng'),
(4, 'Gia vị & Dầu ăn', 'Nước mắm, hạt nêm, tương ớt, dầu thực vật, muối tinh sấy'),
(5, 'Hóa mỹ phẩm & Chăm sóc cá nhân', 'Dầu gội đầu, sữa tắm, kem đánh răng, xà phòng kháng khuẩn'),
(6, 'Chất tẩy rửa & Đồ dùng gia đình', 'Bột giặt, nước giặt, nước xả vải, nước rửa chén bát, nước lau sàn'),
(7, 'Bánh kẹo & Cà phê giải khát', 'Bánh quy bơ, bánh xốp, bánh bông lan, kẹo mềm, cà phê hòa tan');

-- G. Nhà cung cấp (tblSupplier)
INSERT INTO `tblSupplier` (`id`, `supplierCode`, `supplierName`, `email`, `address`, `phoneNumber`) VALUES
(1, 'NCC001', 'Công ty TNHH Nước giải khát Suntory PepsiCo Việt Nam', 'contact@pepsico.com.vn', 'Số 88 đường Đồng Khởi, Bến Nghé, Quận 1, TP. Hồ Chí Minh', '02838219450'),
(2, 'NCC002', 'Công ty TNHH Nước Giải Khát Coca-Cola Việt Nam', 'contact@cocacola.com.vn', 'Số 485 Xa lộ Hà Nội, Linh Trung, TP. Thủ Đức, TP. Hồ Chí Minh', '02838961000'),
(3, 'NCC003', 'Công ty Cổ phần Sữa Việt Nam (Vinamilk)', 'vinamilk@vinamilk.com.vn', 'Số 10 Tân Trào, Tân Phú, Quận 7, TP. Hồ Chí Minh', '02854155555'),
(4, 'NCC004', 'Công ty Cổ phần Hàng tiêu dùng Masan', 'consumer@masangroup.com', 'Tầng 12 Central Plaza, 17 Lê Duẩn, Quận 1, TP. Hồ Chí Minh', '02862563862'),
(5, 'NCC005', 'Công ty Cổ phần Acecook Việt Nam', 'acecook@acecookvietnam.com', 'Lô II-3 đường số 11, KCN Tân Bình, Tây Thạnh, Tân Phú, TP. Hồ Chí Minh', '02838154064'),
(6, 'NCC006', 'Công ty TNHH Quốc tế Unilever Việt Nam', 'customercare@unilever.com', 'KCN Tây Bắc Củ Chi, Tân An Hội, Củ Chi, TP. Hồ Chí Minh', '02838236655'),
(7, 'NCC007', 'Công ty Cổ phần Mondelez Kinh Đô Việt Nam', 'mondelez@mondelezinternational.com', '138-142 Hai Bà Trưng, Đa Kao, Quận 1, TP. Hồ Chí Minh', '02838270838'),
(8, 'NCC008', 'Tập đoàn Trung Nguyên Legend', 'contact@trungnguyenlegend.com', '82-84 Bùi Thị Xuân, Bến Thành, Quận 1, TP. Hồ Chí Minh', '02839251852');

-- H. Mặt hàng (tblItem) - Đúng 28 mặt hàng phong phú, thiết thực
INSERT INTO `tblItem` (`id`, `itemCode`, `itemName`, `description`, `sellingPrice`, `unit`, `stock`, `image`, `tblItemCategoryid`) VALUES
(1, 'MH001', 'Nước ngọt Pepsi lon 330ml', 'Nước ngọt có ga vị cola truyền thống sảng khoái mát lạnh.', 11000, 'Lon', 180, 'https://www.cqmart.vn/images/thumbs/0015881_nuoc-ngot-co-gas-pepsi-lon-330ml_2000.jpeg', 1),
(2, 'MH002', 'Nước khoáng Aquafina 500ml', 'Nước uống tinh khiết lọc qua hệ thống thẩm thấu ngược RO.', 7000, 'Chai', 350, 'https://www.lottemart.vn/media/catalog/product/cache/300x300/8/9/8934588063053-1-1_1.jpg', 1),
(3, 'MH003', 'Nước ngọt 7Up vị chanh 330ml', 'Nước giải khát có ga hương chanh tự nhiên, giải tỏa cơn khát tức thì.', 11000, 'Lon', 140, 'https://product.hstatic.net/1000141988/product/nuoc_ngot_7up_huong_chanh_6f65e871be734190a0b49615919100b3_grande.jpg', 1),
(4, 'MH004', 'Trà Ô Long Tea+ Plus 455ml', 'Trà ô long chế biến từ búp trà tươi, giàu chất chống oxy hóa OTPP.', 12000, 'Chai', 200, 'https://brgshopping.vn/web/image/product.template/2926/image?unique=9b9e6fa', 1),
(5, 'MH005', 'Nước ngọt Coca-Cola Original 320ml', 'Hương vị cola nguyên bản sảng khoái, đậm đà được ưa chuộng toàn cầu.', 11000, 'Lon', 220, 'https://www.lottemart.vn/media/catalog/product/cache/300x300/8/9/8935049501503-wc-1.jpg', 1),
(6, 'MH006', 'Nước ngọt Sprite vị chanh lon 320ml', 'Nước ngọt có ga trong suốt mang hương chanh tươi mát bùng nổ vị giác.', 11000, 'Lon', 120, 'https://lh3.googleusercontent.com/iqjgi936GhrgKIKZDUzj-nd0XXABtQ9_baAeJMoHImmg1h5pV88AtBTIq3OUZlAUGE8ybIHUwGdoPRrCy5gw8VV6HuUjd8FD', 1),
(7, 'MH007', 'Sữa trái cây Nutriboost vị cam 297ml', 'Sự kết hợp hoàn hảo giữa sữa bò nguyên chất và nước ép cam giàu vitamin.', 13500, 'Chai', 160, 'https://prod-cdn.pharmacity.io/e-com/images/ecommerce/20241203101225-0-P01508_1.jpg?versionId=_Ui57BW4y25qLBnwBsPRaxViSI1Tjn_2', 1),
(8, 'MH008', 'Sữa tươi tiệt trùng Vinamilk 100% 1L', 'Sữa tươi tiệt trùng nguyên chất giàu canxi và vitamin D3 cho cả gia đình.', 34000, 'Hộp', 95, 'https://www.lottemart.vn/media/catalog/product/cache/300x300/8/9/8934673576390-1.jpg', 3),
(9, 'MH009', 'Sữa chua ăn Vinamilk có đường lốc 4 hộp', 'Sữa chua lên men tự nhiên giàu lợi khuẩn Probiotics tốt cho hệ tiêu hóa.', 28000, 'Lốc', 130, 'https://www.lottemart.vn/media/catalog/product/cache/300x300/8/9/8934673500258-1.jpg', 3),
(10, 'MH010', 'Sữa đặc có đường Ông Thọ đỏ lon 380g', 'Sữa đặc truyền thống sánh đặc, ngọt béo thơm ngon cho pha cà phê và làm bánh.', 25000, 'Lon', 170, 'https://www.lottemart.vn/media/catalog/product/cache/200x200/8/9/8934673312509.jpg', 3),
(11, 'MH011', 'Sữa chua uống Susu hương dâu 110ml', 'Sữa chua uống hương dâu chua ngọt thơm lừng, bổ sung vitamin A cho mắt sáng.', 24000, 'Lốc', 110, 'https://cdn1.concung.com/2019/06/40497-50105-large_mobile/sua-chua-uong-vinamilk-susu-huong-dau-110ml-loc-4-hop.webp', 3),
(12, 'MH012', 'Nước mắm Nam Ngư Đệ Nhị 900ml', 'Nước mắm cá cơm tươi đượm vị mặn mà, màu nâu cánh gián đặc trưng.', 32000, 'Chai', 140, 'https://www.lottemart.vn/media/catalog/product/cache/300x300/8/9/8936017361914-1.jpg', 4),
(13, 'MH013', 'Tương ớt Chinsu chai 250g', 'Vị cay nồng hòa quyện cùng vị tỏi ớt lên men thơm ngon nức mũi.', 15000, 'Chai', 260, 'https://product.hstatic.net/1000141988/product/tuong_ot_chinsu_250_gr_33077cd126fa4e16af3c66b86b75430f_grande.jpg', 4),
(14, 'MH014', 'Mì Omachi xốt bò hầm gói 80g', 'Mì khoai tây dai giòn không lo bị nóng, hòa quyện xốt bò hầm đậm đà.', 9000, 'Gói', 420, 'https://product.hstatic.net/200000401369/product/mi_omachi_sot_bo_ham_b943a8dd40634e86b429108574eecf5d_3ffeadd7c9b24a07b9ef064b8b54d716_grande.jpg', 2),
(15, 'MH015', 'Hạt nêm Chinsu ngọt tôm thơm thịt gói 400g', 'Chiết xuất từ tôm thịt tươi ngon, cho món canh và xào ngọt vị tự nhiên.', 35000, 'Gói', 110, 'https://sieuthihoaba.com.vn/wp-content/uploads/2021/05/hat-nem-ngot-tom-thom-thit-chinsu-goi-400g-201902111303502793.jpg', 4),
(16, 'MH016', 'Mì Hảo Hảo tôm chua cay 75g', 'Mì quốc dân sợi vàng dai bóng cùng gói súp chua chua cay cay quyến rũ.', 4500, 'Gói', 650, 'https://satrafoods.com.vn/uploads/san-pham-cung-loai/8934563138165.jpg', 2),
(17, 'MH017', 'Phở bò Đệ Nhất gói 68g', 'Bánh phở mềm dai chuẩn vị phở Hà Nội cùng nước cốt hầm xương thơm ngọt.', 8500, 'Gói', 280, 'https://satrafoods.com.vn/uploads/Files/pho-bo-de-nhat-68g.jpg', 2),
(18, 'MH018', 'Miến Phú Hương yến tiệc lườn gà gói 210g', 'Sợi miến đậu xanh trong vắt, giòn dai tự nhiên không nát khi nấu canh.', 31000, 'Gói', 90, 'https://satrafoods.com.vn/uploads/Files/mien-phu-huong-500x500.jpg', 2),
(19, 'MH019', 'Mì ly Handy Hảo Hảo tôm chua cay 67g', 'Mì ly tiện lợi kèm nĩa ăn, topping tôm và rau sấy phong phú thơm lừng.', 9500, 'Ly', 180, 'https://lh3.googleusercontent.com/KAArQbJpC_MDjuUWY1pl6yY8Pf8lbOCWtF9r0IpJXPjJt8tui2ZqfOLYgfD3tIP0EXRDJlYBD637qdAwzSlmG8DUQQeDQ04BJQ', 2),
(20, 'MH020', 'Dầu gội Clear thảo dược sạch gàu 630g', 'Tinh chất thảo dược quý giúp đánh bay vảy gàu và nuôi dưỡng da đầu mát lạnh.', 175000, 'Chai', 45, 'https://cdn1.concung.com/2022/04/54410-87327-large_mobile/dau-goi-thao-duoc-clear-630g.webp', 5),
(21, 'MH021', 'Dầu gội Sunsilk mềm mượt diệu kỳ 650g', 'Công thức bồ kết và dầu dưỡng hoa trà cho mái tóc bóng mượt bồng bềnh suốt ngày dài.', 155000, 'Chai', 55, 'https://cdn1.concung.com/2022/03/56162-84737-large_mobile/dau-goi-sunsilk-mem-muot-ky-dieu-650g.webp', 5),
(22, 'MH022', 'Nước giặt OMO Matic cửa trên túi 3.6kg', 'Công nghệ bọt chủ động đánh bay vết bẩn cứng đầu chỉ trong 1 lần giặt.', 185000, 'Túi', 40, 'https://u-shop.vn/images/thumbs/0018575_nuoc-giat-omo-cua-tren-giu-mau-36kg_510.png', 6),
(23, 'MH023', 'Nước rửa chén Sunlight chanh 750g', 'Sức mạnh 100 trái chanh tươi khử mùi tanh triệt để và làm sạch dầu mỡ dính két.', 27000, 'Chai', 190, 'https://satrafoods.com.vn/uploads/Files/sunlight-chanh-chai-750g.JPG', 6),
(24, 'MH024', 'Bánh quy dinh dưỡng AFC rau cải hộp 172g', 'Bánh xốp giòn rụm bổ sung canxi và chất xơ, thích hợp cho bữa xế nhẹ nhàng.', 26000, 'Hộp', 150, 'https://www.lottemart.vn/media/catalog/product/cache/300x300/8/9/8934680025973-1.jpg', 7),
(25, 'MH025', 'Bánh quy Oreo vani cây 133g', 'Bánh quy socola kẹp kem vani trứ danh, thưởng thức theo phong cách xoay-liếm-nhúng.', 18000, 'Cây', 210, 'https://product.hstatic.net/1000288770/product/banh_quy_oreo_nhan_kem_vani_goi_133g_7ce5f869ac6647e98e10594b3c73ad18_grande.jpg', 7),
(26, 'MH026', 'Bánh quy sữa Cosy Marie gói 288g', 'Bánh quy sữa ngọt dịu giòn tan, giàu vitamin và khoáng chất cho cả gia đình.', 32000, 'Gói', 130, 'https://www.cqmart.vn/images/thumbs/0006104_banh-quy-sua-cosy-marie-288g_2000.jpeg', 7),
(27, 'MH027', 'Cà phê hòa tan G7 3in1 hộp 18 gói', 'Hương vị cà phê Robusta Buôn Ma Thuột đậm đà, mùi thơm nồng nàn sảng khoái tỉnh táo.', 62000, 'Hộp', 160, 'https://www.cqmart.vn/images/thumbs/0010652_ca-phe-sua-trung-nguyen-g7-3in1-18-goi_2000.jpeg', 7),
(28, 'MH028', 'Cà phê Sáng Tạo 1 Trung Nguyên gói 340g', 'Cà phê hạt xay Robusta tuyển chọn vị đậm thơm nồng cho gu thưởng thức truyền thống.', 78000, 'Gói', 85, 'https://www.lottemart.vn/media/catalog/product/cache/300x300/8/9/8935024163504.jpg', 7);

-- I. Hóa đơn / Phiếu nhập hàng (tblImportInvoice) - Đúng 24 phiếu nhập
INSERT INTO `tblImportInvoice` (`id`, `importDate`, `note`, `tblSupplierid`, `tblWarehouseStafftblStafftblUserid`) VALUES
(1, '2026-01-12 08:30:00', 'Nhập bổ sung giải khát dịp Tết Dương lịch', 1, 4),
(2, '2026-01-25 09:15:00', 'Nhập đợt 1 sữa tươi và sữa đặc đón Tết Nguyên Đán', 3, 5),
(3, '2026-02-05 10:00:00', 'Nhập nước giải khát Pepsi và nước khoáng đầu xuân', 1, 4),
(4, '2026-02-12 14:20:00', 'Nhập mì Hảo Hảo và phở Đệ Nhất phục vụ sau Tết', 5, 5),
(5, '2026-02-18 08:45:00', 'Nhập định kỳ sữa tươi 1L và sữa chua dinh dưỡng Vinamilk', 3, 6),
(6, '2026-02-25 15:30:00', 'Nhập gia vị nước mắm Nam Ngư và tương ớt Masan', 4, 4),
(7, '2026-03-02 09:00:00', 'Nhập bổ sung nước ngọt Coca-Cola và Sprite lon', 2, 5),
(8, '2026-03-08 11:10:00', 'Nhập đợt hóa mỹ phẩm dầu gội Clear và bột giặt OMO Unilever', 6, 6),
(9, '2026-03-15 13:40:00', 'Nhập bánh quy dinh dưỡng AFC và bánh Oreo Kinh Đô', 7, 4),
(10, '2026-03-22 16:00:00', 'Nhập cà phê hòa tan G7 và Sáng Tạo Trung Nguyên', 8, 5),
(11, '2026-03-29 08:15:00', 'Nhập định kỳ nước giải khát Pepsi và trà Ô Long Tea+', 1, 6),
(12, '2026-04-03 10:30:00', 'Nhập bổ sung sữa tươi 1L và sữa chua Vinamilk đợt tháng 4', 3, 4),
(13, '2026-04-09 14:00:00', 'Nhập mì Hảo Hảo tôm chua cay và miến Phú Hương Acecook', 5, 5),
(14, '2026-04-15 09:45:00', 'Nhập mì Omachi bò hầm và nước mắm Nam Ngư Masan', 4, 6),
(15, '2026-04-20 15:15:00', 'Nhập nước cam Nutriboost và nước ngọt Coca-Cola', 2, 4),
(16, '2026-04-25 11:00:00', 'Nhập dầu gội Clear thảo dược và nước rửa chén Sunlight Unilever', 6, 5),
(17, '2026-04-29 13:20:00', 'Nhập bánh quy Cosy Marie và bánh AFC rau cải chuẩn bị lễ 30/4', 7, 6),
(18, '2026-05-02 10:10:00', 'Nhập cà phê G7 hộp 18 gói chuẩn bị kỳ nghỉ lễ Trung Nguyên', 8, 4),
(19, '2026-05-04 14:50:00', 'Nhập nước giải khát Pepsi và nước khoáng Aquafina đầu tháng 5', 1, 5),
(20, '2026-05-05 16:30:00', 'Nhập sữa đặc Ông Thọ đỏ và sữa tươi tiệt trùng Vinamilk', 3, 6),
(21, '2026-05-15 09:00:00', 'Nhập gia vị Chinsu và tương ớt Masan giữa tháng 5', 4, 4),
(22, '2026-05-25 14:15:00', 'Nhập bổ sung mì Hảo Hảo và mì ly Acecook cuối tháng 5', 5, 5),
(23, '2026-06-05 10:45:00', 'Nhập đợt hóa phẩm Sunsilk và Sunlight Unilever đầu tháng 6', 6, 6),
(24, '2026-06-18 15:30:00', 'Nhập nước ngọt Coca-Cola và Nutriboost giải nhiệt hè 2026', 2, 4);

-- J. Chi tiết hóa đơn nhập hàng (tblImportInvoiceDetail) - Đúng 64 dòng chi tiết
INSERT INTO `tblImportInvoiceDetail` (`id`, `quantity`, `importPrice`, `tblItemid`, `tblImportInvoiceid`) VALUES
(1, 200, 8500, 1, 1),
(2, 300, 5200, 2, 1),
(3, 150, 8500, 3, 1),
(4, 100, 27500, 8, 2),
(5, 150, 19500, 10, 2),
(6, 250, 8500, 1, 3),
(7, 400, 5200, 2, 3),
(8, 180, 9200, 4, 3),
(9, 800, 3400, 16, 4),
(10, 300, 6500, 17, 4),
(11, 200, 7300, 19, 4),
(12, 120, 27500, 8, 5),
(13, 150, 22000, 9, 5),
(14, 100, 18500, 11, 5),
(15, 150, 25000, 12, 6),
(16, 250, 11500, 13, 6),
(17, 400, 6900, 14, 6),
(18, 300, 8500, 5, 7),
(19, 180, 8500, 6, 7),
(20, 150, 10500, 7, 7),
(21, 50, 142000, 20, 8),
(22, 60, 125000, 21, 8),
(23, 40, 150000, 22, 8),
(24, 160, 20500, 24, 9),
(25, 200, 14000, 25, 9),
(26, 140, 25500, 26, 9),
(27, 180, 49000, 27, 10),
(28, 90, 62000, 28, 10),
(29, 300, 8500, 1, 11),
(30, 200, 8500, 3, 11),
(31, 220, 9200, 4, 11),
(32, 150, 27500, 8, 12),
(33, 180, 22000, 9, 12),
(34, 200, 19500, 10, 12),
(35, 1000, 3400, 16, 13),
(36, 350, 6500, 17, 13),
(37, 120, 24500, 18, 13),
(38, 180, 25000, 12, 14),
(39, 500, 6900, 14, 14),
(40, 120, 28000, 15, 14),
(41, 350, 8500, 5, 15),
(42, 200, 8500, 6, 15),
(43, 180, 10500, 7, 15),
(44, 60, 142000, 20, 16),
(45, 50, 150000, 22, 16),
(46, 220, 21000, 23, 16),
(47, 180, 20500, 24, 17),
(48, 250, 14000, 25, 17),
(49, 160, 25500, 26, 17),
(50, 200, 49000, 27, 18),
(51, 100, 62000, 28, 18),
(52, 250, 8500, 1, 19),
(53, 350, 5200, 2, 19),
(54, 100, 27500, 8, 20),
(55, 160, 19500, 10, 20),
(56, 120, 18500, 11, 20),
(57, 200, 11500, 13, 21),
(58, 100, 28000, 15, 21),
(59, 600, 3400, 16, 22),
(60, 150, 7300, 19, 22),
(61, 50, 125000, 21, 23),
(62, 180, 21000, 23, 23),
(63, 250, 8500, 5, 24),
(64, 120, 10500, 7, 24);
