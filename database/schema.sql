-- ============================================================================
-- SCHEMA.SQL - CẤU TRÚC CƠ SỞ DỮ LIỆU HỆ THỐNG SIÊU THỊ (MODULE 1 & MODULE 2)
-- Tên Database: sieuthi
-- Chuẩn 100% theo ERD Thiết kế Hệ thống: ERD_System_TK.jpg
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `sieuthi` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `sieuthi`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `tblImportInvoiceDetail`;
DROP TABLE IF EXISTS `tblImportInvoice`;
DROP TABLE IF EXISTS `tblItem`;
DROP TABLE IF EXISTS `tblItemCategory`;
DROP TABLE IF EXISTS `tblSupplier`;
DROP TABLE IF EXISTS `tblWarehouseStaff`;
DROP TABLE IF EXISTS `tblStaff`;
DROP TABLE IF EXISTS `tblPhoneNumber`;
DROP TABLE IF EXISTS `tblAddress`;
DROP TABLE IF EXISTS `tblUser`;
SET FOREIGN_KEY_CHECKS = 1;

-- Bảng 1: tblUser (Người dùng hệ thống)
CREATE TABLE `tblUser` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(255) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `fullname` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NULL,
    `dateOfBirth` DATE NULL,
    `registrationDate` DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 2: tblAddress (Địa chỉ người dùng)
CREATE TABLE `tblAddress` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `City` VARCHAR(255) NOT NULL,
    `ward` VARCHAR(255) NOT NULL,
    `detail` VARCHAR(255) NULL,
    `tblUserid1` INT NOT NULL,
    CONSTRAINT `fk_address_user` FOREIGN KEY (`tblUserid1`) REFERENCES `tblUser`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 3: tblPhoneNumber (Số điện thoại người dùng)
CREATE TABLE `tblPhoneNumber` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `phoneNumber` VARCHAR(255) NOT NULL,
    `tblUserid` INT NOT NULL,
    CONSTRAINT `fk_phone_user` FOREIGN KEY (`tblUserid`) REFERENCES `tblUser`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 4: tblStaff (Nhân viên - kế thừa tblUser)
CREATE TABLE `tblStaff` (
    `tblUserid` INT PRIMARY KEY,
    `position` VARCHAR(255) NOT NULL,
    CONSTRAINT `fk_staff_user` FOREIGN KEY (`tblUserid`) REFERENCES `tblUser`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 5: tblWarehouseStaff (Nhân viên kho - kế thừa tblStaff)
CREATE TABLE `tblWarehouseStaff` (
    `tblStafftblUserid` INT PRIMARY KEY,
    CONSTRAINT `fk_warehousestaff_staff` FOREIGN KEY (`tblStafftblUserid`) REFERENCES `tblStaff`(`tblUserid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 6: tblItemCategory (Danh mục mặt hàng)
CREATE TABLE `tblItemCategory` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `categoryName` VARCHAR(255) NOT NULL,
    `description` VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 7: tblSupplier (Nhà cung cấp)
CREATE TABLE `tblSupplier` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `supplierCode` VARCHAR(255) NOT NULL UNIQUE,
    `supplierName` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NULL,
    `address` VARCHAR(255) NULL,
    `phoneNumber` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 8: tblItem (Mặt hàng)
CREATE TABLE `tblItem` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `itemCode` VARCHAR(255) NOT NULL UNIQUE,
    `itemName` VARCHAR(255) NOT NULL,
    `description` VARCHAR(255) NULL,
    `sellingPrice` DOUBLE NOT NULL DEFAULT 0,
    `unit` VARCHAR(255) NOT NULL,
    `stock` INT NOT NULL DEFAULT 0,
    `image` VARCHAR(255) NULL,
    `tblItemCategoryid` INT NOT NULL,
    CONSTRAINT `fk_item_category` FOREIGN KEY (`tblItemCategoryid`) REFERENCES `tblItemCategory`(`id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 9: tblImportInvoice (Hóa đơn / Phiếu nhập hàng)
CREATE TABLE `tblImportInvoice` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `importDate` DATETIME NOT NULL,
    `note` VARCHAR(255) NULL,
    `tblSupplierid` INT NOT NULL,
    `tblWarehouseStafftblStafftblUserid` INT NOT NULL,
    CONSTRAINT `fk_import_supplier` FOREIGN KEY (`tblSupplierid`) REFERENCES `tblSupplier`(`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_import_warehousestaff` FOREIGN KEY (`tblWarehouseStafftblStafftblUserid`) REFERENCES `tblWarehouseStaff`(`tblStafftblUserid`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng 10: tblImportInvoiceDetail (Chi tiết hóa đơn nhập hàng)
CREATE TABLE `tblImportInvoiceDetail` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `quantity` INT NOT NULL DEFAULT 1,
    `importPrice` DOUBLE NOT NULL DEFAULT 0,
    `tblItemid` INT NOT NULL,
    `tblImportInvoiceid` INT NOT NULL,
    CONSTRAINT `fk_detail_item` FOREIGN KEY (`tblItemid`) REFERENCES `tblItem`(`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_detail_invoice` FOREIGN KEY (`tblImportInvoiceid`) REFERENCES `tblImportInvoice`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
