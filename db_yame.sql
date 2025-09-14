-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th9 12, 2025 lúc 04:50 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `db_yame`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_cattagories`
--

CREATE TABLE `tb_cattagories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_cattagories`
--

INSERT INTO `tb_cattagories` (`id`, `name`, `parent_id`) VALUES
(1, 'Áo', NULL),
(2, 'Quần', NULL),
(3, 'Phụ Kiện', NULL),
(4, 'Áo Thun', 1),
(5, 'Áo thun cổ tròn tay ngắn', 4),
(6, 'Áo thun cổ POLO tay ngắn', 4),
(7, 'Áo thun tay dài', 4),
(8, 'Áo thun tanktop', 4),
(9, 'Áo sơ mi', 1),
(10, 'Áo sơ mi tay ngắn', 9),
(11, 'Áo sơ mi tay dài', 9),
(12, 'Áo khoác', 1),
(13, 'Áo Khoác Parka', 12),
(14, 'Áo Khoác Sơ Mi', 12),
(15, 'Áo Khoác Jean', 12),
(16, 'Áo Khoác Kaki', 12),
(17, 'Áo Khoác Dù', 12),
(18, 'Áo Khoác Boomber', 12),
(19, 'Áo Khoác Hoodie', 12),
(20, 'Áo Khoác Thể Thao', 12),
(21, 'Quần Short', 2),
(22, 'Quần Dài', 2),
(23, 'Quần Jean', 2),
(24, 'Quần Lót', 2),
(25, 'Quần Short Thun', 21),
(26, 'Quần Short Boxer', 21),
(27, 'Quần Short  Kaki', 21),
(28, 'Quần Short Cargo', 21),
(29, 'Quần Short  Active', 21),
(30, 'Quần Short Dù', 21),
(31, 'Quần Tây', 22),
(32, 'Quần Jogger', 22),
(33, 'Quần Kaiki', 22),
(34, 'Quần Tactical', 22),
(35, 'Quần Jean Skinny Fit', 23),
(36, 'Quần Jean Slim Fit', 23),
(37, 'Quần Jean Regular Fit', 23),
(38, 'Quần Jean Loose Fit', 23),
(39, 'Quần Jean Jogger Fit', 23),
(40, 'Quần Jean Short', 23),
(41, 'Quần Lót Boxer Ngắn', 24),
(42, 'Quần Lót Boxer Dài', 24),
(43, 'Quần Lót Tam GIác', 24),
(44, 'Nón', 3),
(45, 'Dây NỊt', 3),
(46, 'Ví', 3),
(47, 'Vớ', 3),
(48, 'Balo', 3),
(49, 'Túi Đeo', 3),
(50, 'Dad Hat', 44),
(51, 'Trucker Cap', 44),
(52, 'Baseball Cap', 44),
(53, 'Snap Back', 44),
(54, '5 - Panel Cap', 44),
(55, 'Bucker', 44),
(56, 'Fitted Cap', 44),
(57, 'Dây Nịt Bản 3.5cm', 45),
(58, 'Dây NỊt Bản 3cm', 45),
(59, 'Dây Nịt Da Lộn', 45),
(60, 'Dây Nịt Bện', 45),
(61, 'Dây Nịt Dù', 45),
(62, 'Dây Nịt Co Giãn', 45),
(63, 'Ví Ngang', 46),
(64, 'Ví Đứng', 46),
(65, 'Ví Dài', 46),
(66, 'CardHolder', 46),
(67, 'Ví mini', 46),
(68, 'Ví Thời Trang', 46),
(69, 'Ví Thông Minh', 46),
(70, 'Ví Du Lịch', 46),
(71, 'Vớ Lười', 47),
(72, 'Vớ Cổ Ngắn', 47),
(73, 'Vớ Cổ Cao ', 47),
(74, 'Vớ Thể Thao', 47),
(75, 'Vớ Thời Trang', 47),
(76, 'Essential Backpack', 48),
(77, 'Smart Backpack', 48),
(78, 'Mini Backpack', 48),
(79, 'Travel Backpack', 48),
(80, 'Cross  Bag', 49),
(81, 'Messenger  Bag', 49),
(82, 'Túi Bao Tử', NULL),
(83, 'Tote  Bag', 49),
(84, 'Tablet Pouch', 49),
(85, 'Laptop Sleeve', 49),
(86, 'Gym  Bag', 49),
(87, 'Travel  Bag', 49);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_hinhanh`
--

CREATE TABLE `tb_hinhanh` (
  `id` int(11) NOT NULL,
  `id_product` int(11) DEFAULT NULL,
  `images` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_hinhanh`
--

INSERT INTO `tb_hinhanh` (`id`, `id_product`, `images`) VALUES
(11, 18, 'ao-polo-seventy-seven-19.webp'),
(13, 14, 'ao-thun-the-beginner-m001-d-.webp'),
(14, 12, 'ao-thun-seventy-seven-04-h.webp'),
(15, 13, 'ao-thun-seventy-seven-10-den.webp'),
(16, 17, 'ao-thun-seventy-seven-13-be.webp'),
(17, 16, 'ao-thun-seventy-seven-04.webp'),
(18, 15, 'ao-thun-seventy-seven-04-xam-ghi.webp'),
(19, 10, '10.1.webp\r\n'),
(20, 10, '10.2.webp\r\n'),
(21, 10, '10.3.jpg'),
(22, 10, '10.4.jpg\r\n'),
(23, 10, '10.5.jpg'),
(24, 11, '11.1.webp'),
(26, 11, '11.2.webp'),
(27, 11, '11.3.webp'),
(28, 11, '11.4.webp'),
(29, 11, '11.5.webp');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_mausac`
--

CREATE TABLE `tb_mausac` (
  `id` int(11) NOT NULL,
  `id_product` int(11) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_mausac`
--

INSERT INTO `tb_mausac` (`id`, `id_product`, `name`) VALUES
(14, 10, 'Đen'),
(17, 11, 'Trắng'),
(19, 12, 'Hồng'),
(20, 12, 'Trắng'),
(21, 12, 'Đen'),
(22, 13, 'Hồng'),
(23, 13, 'Trắng'),
(24, 13, 'Đen'),
(25, 15, 'Trắng'),
(26, 15, 'Đen'),
(27, 15, 'Hồng'),
(28, 16, 'Hồng'),
(29, 16, 'Đen'),
(30, 16, 'Trắng'),
(31, 17, 'Đen'),
(32, 17, 'Hồng'),
(33, 17, 'Trắng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_order`
--

CREATE TABLE `tb_order` (
  `id` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `date` date NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `total` double NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_order`
--

INSERT INTO `tb_order` (`id`, `id_user`, `date`, `status`, `total`, `payment_method`) VALUES
(1, 2, '2025-09-01', 'Đang xử lý', 498000, 'COD'),
(2, 2, '2025-09-03', 'Hoàn thành', 399000, 'Online'),
(3, 4, '2025-09-04', 'Đang giao', 499000, 'COD'),
(4, 5, '2025-09-05', 'Hoàn thành', 599000, 'Online'),
(5, 2, '2025-09-06', 'Đang xử lý', 350000, 'COD');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_order_items`
--

CREATE TABLE `tb_order_items` (
  `id` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `price_ban` double NOT NULL,
  `soluong` int(11) NOT NULL,
  `id_size` int(11) DEFAULT NULL,
  `id_mausac` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_role`
--

CREATE TABLE `tb_role` (
  `id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_role`
--

INSERT INTO `tb_role` (`id`, `role_name`) VALUES
(1, 'Admin'),
(2, 'Khách hàng'),
(3, 'Nhân viên');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_sanpham`
--

CREATE TABLE `tb_sanpham` (
  `id` int(11) NOT NULL,
  `price` double NOT NULL,
  `name` varchar(100) NOT NULL,
  `des` text DEFAULT NULL,
  `id_cattagories` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_sanpham`
--

INSERT INTO `tb_sanpham` (`id`, `price`, `name`, `des`, `id_cattagories`) VALUES
(10, 157000, 'Áo Thun Seventy Seven 13 Đen', 'Mã số: #0023217\n\nÁo thun raglan dáng rộng vải Pique, mềm mại, co giãn thoáng mát,\nLoại sản phẩm:  Áo Thun Cổ Tròn Tay Ngắn\nMàu sắc : Đen\nHình thức: Dáng Rộng\nChất liệu:   Pique \nThành phần:  95% Polyester 5% Spandex\nPhong cách: Năng động, thoải mái và trẻ trung.\nNhân dịp: Hàng ngày\nCổ áo: Cổ tròn\nChiều dài áo dài tay : Tay Ngắn\nBộ sưu tập: Seventy Seven', 5),
(11, 157000, 'Áo Thun Seventy Seven 13 Trắng', 'Mã số: #0023219\r\n\r\nÁo Thun Dáng Rộng Tay Ngắn Seventy Seven 13\r\nLoại sản phẩm:  Áo Thun Cổ Tròn Tay Ngắn\r\nMàu sắc : Trắng\r\nHình thức: Dáng Rộng\r\nChất liệu:   Pique \r\nThành phần:  95% Polyester 5% Spandex\r\nPhong cách: Năng động, thoải mái và trẻ trung.\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Ngắn\r\nBộ sưu tập: Seventy Seven', 5),
(12, 157000, 'Áo Thun Seventy Seven 04 Hồng', 'Mã số: #0022716\r\n\r\nÁo Thun Dáng Vừa Tay Ngắn Seventy Seven 04\r\nLoại sản phẩm:  Áo thun cổ tròn tay ngắn\r\nMàu sắc : Hồng\r\nKiểu dáng: Dáng Vừa\r\nChất liệu:   Cotton 4S \r\nThành phần: 92% Cotton, 8% Spandex\r\nPhong cách:  Thời trang tối giản\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Ngắn\r\nBộ sưu tập: Seventy Seven', 5),
(13, 157000, 'Áo Thun Seventy Seven 10 Đen', 'Mã số: #0023213\r\n\r\nÁo Thun Dáng Rộng Tay Ngắn Seventy Seven 10\r\nLoại sản phẩm:  Áo Thun Cổ Tròn Tay Ngắn\r\nMàu sắc : Đen\r\nHình thức: Dáng Rộng\r\nChất liệu:   Waffle\r\nThành phần:  100% Polyester\r\nPhong cách: Đơn giản, thoải mái\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Ngắn\r\nBộ sưu tập: Seventy Seven', 5),
(14, 157000, 'Áo Thun The Beginner M001 Đỏ', 'Mã số: #0024476\r\n\r\nÁo Thun Cổ Tròn Tay Ngắn The Beginner M001\r\nLoại sản phẩm:  Áo thun thể thao tay ngắn\r\nMàu sắc :   Đỏ\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Ngắn\r\nBộ sưu tập: The Beginner', 5),
(15, 157000, 'Áo Thun Seventy Seven 04 Xám Ghi', 'Mã số: #0022720\r\n\r\nÁo Thun Vừa Tay Ngắn Seventy Seven 04\r\nLoại sản phẩm:  Áo thun cổ tròn tay ngắn\r\nMàu sắc :  Xám Ghi\r\nKiểu dáng: Dáng Vừa\r\nChất liệu:   Cotton 4S \r\nThành phần: 92% Cotton, 8% Spandex\r\nPhong cách:  Thời trang tối giản\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Ngắn\r\nBộ sưu tập: Seventy Seven\r\nBảng thông số sản phẩm\r\n', 5),
(16, 157000, 'Áo Thun Seventy Seven 04 Trắng', 'Mã số: #0022719\r\n\r\nÁo Thun Dáng Vừa Tay Ngắn Seventy Seven 04\r\nLoại sản phẩm:  Áo thun cổ tròn tay ngắn\r\nMàu sắc : Trắng\r\nKiểu dáng: Dáng Vừa\r\nChất liệu:   Cotton 4S \r\nThành phần: 92% Cotton, 8% Spandex\r\nPhong cách:  Thời trang tối giản\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Ngắn\r\nBộ sưu tập: Seventy Seven\r\nBảng thông số sản phẩm', 5),
(17, 157000, 'Áo Thun Seventy Seven 13 Be', 'Mã số: #0023221\r\n\r\nÁo Thun Dáng Rộng Tay Ngắn Seventy Seven 13\r\nLoại sản phẩm:  Áo Thun Cổ Tròn Tay Ngắn\r\nMàu sắc : Be\r\nHình thức: Dáng Rộng\r\nChất liệu:   Pique \r\nThành phần:  95% Polyester 5% Spandex\r\nPhong cách: Năng động, thoải mái và trẻ trung.\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Ngắn\r\nBộ sưu tập: Seventy Seven', 5),
(18, 227000, 'Áo Polo Seventy Seven 19 Đen Trắng', 'Mã số: #0023244\r\n\r\nÁo Polo Dáng Vừa Tay Ngắn Seventy Seven 19\r\nKiểu sản phẩm: Áo Polo Tay Ngắn\r\nMàu sắc: Đen Trắng\r\nKiểu dáng: Dáng vừa\r\nChất liệu: vải Pique (cá sấu 4 chiều)\r\nThành phần: 95% Polyester và 5% Spandex\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài tay áo: Tay ngắn\r\nBộ sưu tập: Seventy Seven', 6),
(19, 177000, 'Áo Polo Non Branded 03 Trắng', 'Mã số: #0023744\r\n\r\nÁo Polo Dáng Vừa Tay Ngắn Non Branded 03\r\nKiểu sản phẩm: Áo Polo Tay Ngắn \r\nMàu sắc: Trắng\r\nKiểu Dáng: Dáng vừa\r\nChất liệu: Vải Pique \r\nThành phần: 95% Polyester 5% Spandex\r\nPhong Cách: thời trang đơn giản, lịch lãm \r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài tay áo: Tay ngắn\r\nBộ sưu tập:  Non Branded', 6),
(20, 197000, 'Áo Polo No Style 78 Đen', 'Mã số: #0021849\r\n\r\nÁo Polo Dáng Vừa Tay Ngắn No Style 78\r\nKiểu sản phẩm: Áo Polo Tay Ngắn \r\nMàu sắc: Đen\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Cá Sấu Tici 4 chiều\r\nThành phần: 61% Polyester, 33% Cotton, 6% Spandex.\r\nPhong Cách: trẻ trung, năng động, thoải mái\r\nCổ áo: Cổ bẻ\r\nChiều dài tay áo: Tay ngắn\r\nBộ sưu tập: No Style', 6),
(21, 177000, 'Áo Polo Non Branded 03 Xanh Xám', 'Mã số: #0023745\r\n\r\nÁo Polo Dáng Vừa Tay Ngắn Non Branded 03\r\nKiểu sản phẩm: Áo Polo Tay Ngắn \r\nMàu sắc: Xanh Xám\r\nKiểu Dáng: Dáng vừa\r\nChất liệu: Vải Pique \r\nThành phần: 95% Polyester 5% Spandex\r\nPhong Cách: Đơn giản, lịch lãm \r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài tay áo: Tay ngắn\r\nBộ sưu tập:  Non Branded', 6),
(22, 177000, 'Áo Polo Non Branded 03 Đen', 'Mã số: #0023742\r\n\r\nÁo Polo Dáng Vừa Tay Ngắn Non Branded 03\r\nKiểu sản phẩm: Áo Polo Tay Ngắn \r\nMàu sắc: Đen\r\nKiểu Dáng: Dáng vừa\r\nChất liệu: Vải Pique \r\nThành phần: 95% Polyester 5% Spandex\r\nPhong Cách: thời trang đơn giản, lịch lãm \r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài tay áo: Tay ngắn\r\nBộ sưu tập:  Non Branded', 6),
(23, 287000, 'Áo Polo No Style M128 Nâu', 'Thông tin sản phẩm\r\nKiểu sản phẩm: Áo Polo Tay Ngắn \r\nMàu sắc: Nâu\r\nKiểu dáng: Dáng Rộng\r\nChất liệu: Dệt kim Jacquard\r\nThành phần: 97% Polyester 3% Spandex\r\nPhong cách: Năng động trẻ trung\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài tay áo: Tay ngắn\r\nBộ sưu tập:  No Style ', 6),
(24, 227000, 'Áo Polo Seventy Seven 17 Trắng', 'Mã số: #0023237\r\n\r\nÁo Polo Dáng Rộng Tay Ngắn Seventy Seven 17\r\nKiểu sản phẩm: Áo Polo Tay Ngắn \r\nMàu sắc: Trắng\r\nKiểu dáng: Dáng rộng \r\nChất liệu: Vải Pique\r\nThành phần: 95% Polyester và 5% Spandex\r\nPhong Cách: Thời trang trung tính, dễ phối dễ lựa chọn\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ Bé\r\nChiều dài áo dài tay: Tay ngắn\r\nBộ sưu tập:  Seventy Seven', 6),
(25, 227000, 'Áo Polo Seventy Seven 19 Trắng Xám', 'Mã số: #0023247\r\n\r\nÁo Polo Dáng Vừa Tay Ngắn Seventy Seven 19\r\nKiểu sản phẩm: Áo Polo Tay Ngắn\r\nMàu sắc: Trắng Xám\r\nKiểu dáng: Dáng vừa\r\nChất liệu: vải Pique (cá sấu 4 chiều)\r\nThành phần: 95% Polyester và 5% Spandex\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài tay áo: Tay ngắn\r\nBộ sưu tập: Seventy Seven', 6),
(26, 197000, 'Áo Thun The Beginner M003 Đen', 'Mã số: #0024481\r\n\r\nÁo Thun Tay Dài The Beginner M003\r\nLoại sản phẩm: Áo thun thể thao tay dài\r\nMàu sắc : Đen\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: The Beginner', 7),
(27, 327000, 'Áo Thun Sweater Mềm Mịn Mát Cool Touch 05 Xám', 'Mã số: #0022622\r\n\r\nÁo thun tay dài dáng vừa Cool Touch mềm mịn mát, co giãn tốt.\r\nLoại sản phẩm:  Áo thun tay dài\r\nMàu sắc : Xám\r\nKiểu dáng: Dáng vừa.\r\nChất liệu: Minizurry 4S with High TPI - Cool Touch\r\nThành phần: 94% Cotton, 6% Spandex\r\nPhong cách: Đơn giản, thoải mái\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: Cool Touch', 7),
(28, 327000, 'Áo Thun Sweater Mềm Mịn Mát Cool Touch 05 Đen', 'Mã số: #0022624\r\n\r\nÁo thun tay dài dáng vừa Cool Touch mềm mịn mát, co giãn tốt.\r\nLoại sản phẩm:  Áo thun tay dài\r\nMàu sắc : Đen\r\nKiểu dáng: Dáng vừa.\r\nChất liệu: Minizurry 4S with High TPI - Cool Touch\r\nThành phần: 94% Cotton, 6% Spandex\r\nPhong cách: Đơn giản, thoải mái\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: Cool Touch', 7),
(29, 197000, 'Áo Thun The Beginner M003 Xanh Xám', 'Mã số: #0024483\r\n\r\nÁo Thun Tay Dài The Beginner M003\r\n\r\nLoại sản phẩm: Áo thun thể thao tay dài\r\nMàu sắc : Xanh xám\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: The Beginner\r\n\r\n', 7),
(30, 197000, 'Áo Thun The Beginner M003 Xám', 'Mã số: #0024482\r\n\r\nÁo Thun Tay Dài The Beginner M003\r\nLoại sản phẩm: Áo thun thể thao tay dài\r\nMàu sắc : Xám\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: The Beginner', 7),
(31, 357000, 'Áo Thun No Style M20 Đỏ', 'Mã số: #0023346\r\n\r\nÁo thun Sweater No Style M20\r\nLoại sản phẩm:  Áo thun tay dài\r\nMàu sắc : Đỏ\r\nKiểu dáng: Oversize\r\nChất liệu: Cotton double face\r\nThành phần: 87% Cotton, 13% Polyester.\r\nPhong cách: Năng động, cá tính\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: No Style', 7),
(32, 357000, 'Áo Thun No Style M20 Đen', 'Mã số: #0023342\r\n\r\nÁo thun Sweater No Style M20\r\nLoại sản phẩm:  Áo thun tay dài\r\nMàu sắc : Đen\r\nKiểu dáng: Oversize\r\nChất liệu: Cotton double face\r\nThành phần: 87% Cotton, 13% Polyester.\r\nPhong cách: Năng động, cá tính\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: No Style', 7),
(33, 357000, 'Áo Thun No Style M20 Be', 'Mã số: #0023344\r\n\r\nÁo thun Sweater No Style M20\r\nLoại sản phẩm:  Áo thun tay dài\r\nMàu sắc : Be\r\nKiểu dáng: Oversize\r\nChất liệu: Cotton double face\r\nThành phần: 87% Cotton, 13% Polyester.\r\nPhong cách: Năng động, cá tính\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Tay Dài\r\nBộ sưu tập: No Style', 7),
(34, 147000, 'Áo Thun The Beginner M004 Đen', 'Mã số: #0024484\r\n\r\nÁo thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Đen\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(35, 147000, 'Áo Thun The Beginner M004 Xám', 'Mã số: #0024486\r\n\r\nÁo Thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Xám\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(36, 147000, 'Áo Thun The Beginner M004 Đỏ', 'Mã số: #0024485\r\n\r\nÁo Thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Đỏ\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(37, 147000, 'Áo Thun Non Branded 02 Trắng', 'Mã số: #0024485\r\n\r\nÁo Thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Đỏ\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(38, 147000, 'Áo Thun Non Branded 02 Đen', 'Mã số: #0024485\r\n\r\nÁo Thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Đỏ\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(39, 147000, 'Áo Thun Non Branded 02 Xám Trắng', 'Mã số: #0024485\r\n\r\nÁo Thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Đỏ\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(40, 147000, 'Áo Thun Seventy Seven 14 Đen', 'Mã số: #0024485\r\n\r\nÁo Thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Đỏ\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(41, 147000, 'Áo Thun Non Branded 02 Xám', 'Mã số: #0024485\r\n\r\nÁo Thun 3 Lỗ The Beginner M004\r\nLoại sản phẩm: Áo Thun 3 Lỗ Nam Ultra Thin\r\nMàu sắc : Đỏ\r\nHình thức: Tiêu Chuẩn\r\nChất liệu: Diamond Pique Polyester\r\nThành phần:  100% Polyester\r\nPhong cách: Thể Thao năng động\r\nNhân dịp: Hàng ngày\r\nCổ áo: Cổ tròn\r\nChiều dài áo dài tay : Không Tay\r\nBộ sưu tập: The Beginner', 8),
(42, 197000, 'Áo Sơ Mi Non Branded 33 Xanh Dương', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(43, 197000, 'Áo Sơ Mi Non Branded 33 Trắng', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(44, 197000, 'Áo Sơ Mi Non Branded 33 Đen', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(45, 197000, 'Áo Sơ Mi Non Branded 33 Nâu', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(46, 257000, 'Áo Sơ Mi Seventy Seven 22 Be', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(47, 197000, 'Áo Sơ Mi Non Branded 33 Hồng', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(48, 197000, 'Áo Sơ Mi Non Branded 33 Xám Trắng', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(49, 257000, 'Áo Sơ Mi Seventy Seven 22 Xanh Rêu', 'Mã số: #0024146\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Ngắn Non Branded 33\r\nLoại sản phẩm: Áo sơ mi cổ bẻ tay ngắn\r\nMàu sắc: Xanh Dương\r\nHình thức: Dáng rộng\r\nChất liệu: Modal Fabric\r\nThành Phần: 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài ty áo: Tay ngắn\r\nBộ sưu tập: Non Branded', 10),
(50, 197000, 'Áo Sơ Mi Non Branded 19 Trắng', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(51, 197000, 'Áo Sơ Mi Non Branded 19 Đen', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(52, 197000, 'Áo Sơ Mi Non Branded 19 Nâu Nhạt', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(53, 197000, 'Áo Sơ Mi Non Branded 19 Xanh Dương', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(54, 197000, 'Áo Sơ Mi Non Branded 19 Xám Trắng', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(55, 197000, 'Áo Sơ Mi Non Branded 19 Hồng', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(56, 427000, 'Áo Sơ Mi Tay Dài Vải Bamboo Kháng Khuẩn WRINKLE FREE 07 Đen', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(57, 297000, 'Áo Sơ Mi Non Branded 38 Đen', 'Mã số: #0024012\r\n\r\nÁo Sơ Mi Cổ Bẻ Tay Dài Non Branded 19\r\nKiểu sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Trắng\r\nHình thức: Dáng vừa\r\nChất liệu: Modal Fabric\r\nThành phần:  thành phần 12% Modal 88% Polyester\r\nNhân dịp: Hằng ngày\r\nCổ áo: Cổ bẻ\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 11),
(58, 327000, 'Áo Khoác Non Branded 04 Xám Nhạt', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(59, 297000, 'Áo Khoác Non Branded 13 Xanh Đen', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(60, 357000, 'Áo Khoác Non Branded 13 Xanh Đen', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(61, 259000, 'Áo Khoác Non Branded 04 Hồng', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(62, 327000, 'Áo Khoác Non Branded 04 Trắng', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(63, 259000, 'Áo Khoác No Style M52 Xanh Đen', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(64, 259000, 'Áo Khoác Non Branded 04 Đen', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(65, 327000, 'Áo Khoác Non Branded 04 Xanh Rêu', 'Mã số: #0024038\r\n\r\nÁo Ngắn Gió Vừa Non Branded 04\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc: Xám nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Dù\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Non Branded', 13),
(66, 457000, 'Áo Sơ Mi No Style M65 Nâu', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(67, 457000, 'Áo Sơ Mi No Style M65 Nâu Đậm', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(68, 327000, 'Áo Sơ Mi No Style M62 Nâu', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(69, 457000, 'Áo Sơ Mi Tay Dài Kaki Co Giãn No Style M64 Xám', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(70, 457000, 'Áo Sơ Mi Tay Dài Kaki Co Giãn No Style M64 Be', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(71, 457000, 'Áo Sơ Mi Tay Dài Kaki Co Giãn No Style M64 Đen', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(72, 359000, 'Áo Sơ Mi No Style M65 Xanh Rêu', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(73, 359000, 'Áo Sơ Mi No Style M65 Đen', 'Mã số: #0023631\r\n\r\nÁo Sơ Mi Họa Tiết No Style M65\r\nLoại sản phẩm: Áo sơ mi cổ tay dài\r\nMàu sắc: Nâu\r\nHình thức: Dáng rộng\r\nChất liệu: Corduroy\r\nThành phần: 100% Cotton\r\nNhân dịp: Hằng ngày\r\nÁo cổ : Áo cổ bẻ\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 14),
(74, 447000, 'Áo Khoác Jean Phối Nón The Original 039 Xanh Nhạt', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(75, 447000, 'Áo Khoác Jean Phối Nón The Original 039 Xanh Dương', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(76, 357000, 'Áo Khoác The Original 36 Xanh Nhạt', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(77, 497000, 'Áo Khoác Jean Thấm Hút Multi-Color Jean 73 Xanh Rêu', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(78, 497000, 'Áo Khoác Jean Thấm Hút Multi-Color Jean 73 Đen', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(79, 597000, 'Áo Khoác No Style M57 Xanh Dương', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(80, 357000, 'Áo Khoác Jean Phối Nón The Original 039 Xanh Đậm', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(81, 357000, 'Áo Khoác The Original 36 Xanh Đậm', 'Mã số: #0024664\r\n\r\nÁo khoác jean 2 in 1 dáng rộng, mềm mại, nón hoodie\r\nLoại sản phẩm : Áo khoác Jean\r\nMàu sắc: Xanh Nhạt\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Jean\r\nThành phần: 100% Cotton\r\nĐộ co giãn: Co giãn thư giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Original', 15),
(82, 297000, 'Áo Khoác Kaki Chống Nắng Bền Bỉ Seventy Seven 08 Xám', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(83, 297000, 'Áo Khoác Kaki Chống Nắng Bền Bỉ Seventy Seven 08 Đen', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(84, 357000, 'Áo Khoác Kaki Corduroy Ít Nhăn Seventy Seven 37 Kem', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(85, 357000, 'Áo Khoác Kaki Corduroy Ít Nhăn Seventy Seven 37 Xanh Rêu', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(86, 297000, 'Áo Khoác Kaki Chống Nắng Bền Bỉ Seventy Seven 08 Xanh Rêu', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(87, 297000, 'Áo Khoác Kaki Chống Nắng Bền Bỉ Seventy Seven 08 Vàng', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(88, 299700, 'Áo Khoác Kaki Chống Nắng Bền Bỉ Seventy Seven 08 Kem', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(89, 357000, 'Áo Khoác Kaki Corduroy Ít Nhăn Seventy Seven 37 Đen', 'Mã số: #0023209\r\n\r\nÁo khoác kaki chống nắng, bền bỉ, giữ ấm, nhiều màu sắc.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Khaki\r\nThành phần: 87% Polyester 13% Cotton\r\nĐộ co giãn: Không có độ co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 16),
(90, 297000, 'Áo Khoác Gió Trượt Nước Seventy Seven 40 Xanh Đen', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(91, 557000, 'Áo Khoác No Style M58 Nâu Đỏ', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(92, 297000, 'Áo Khoác Gió Trượt Nước Seventy Seven 40 Đen', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(93, 557000, 'Áo Khoác No Style M58 Xanh Rêu', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(94, 557000, 'Áo Khoác No Style M59 Nâu Nhạt', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(95, 297000, 'Áo Khoác Gió Trượt Nước Seventy Seven 40 Kem', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(96, 297000, 'Áo Khoác Gió Trượt Nước Seventy Seven 40 Xám Trắng', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(97, 557000, 'Áo Khoác No Style M59 Be', 'Mã số: #0023195\r\n\r\nÁo Khoác Dù dáng rộng, siêu nhẹ, trượt nước nhanh khô.\r\nKiểu sản phẩm : Áo khoác không nón\r\nMàu sắc: Xanh Đen\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Vải Parachute\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Không co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven', 17),
(98, 697000, 'Áo Khoác Bomber Vải Pique Co Giãn No Style M45 Xám Ghi', 'Mã số: #0023458\r\n\r\nÁo Khoác Bomber dáng rộng, vải thun Pique co giãn, phối dây viền tương phản.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám Ghi\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Pique\r\nThành phần: 92% Polyester và 8% Spandex, và vải lót là 85% Polyester và 15% Cotton\r\nĐộ co giãn: Thun co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 18),
(99, 557000, 'Áo Khoác No Style M44 Xanh Rêu', 'Mã số: #0023458\r\n\r\nÁo Khoác Bomber dáng rộng, vải thun Pique co giãn, phối dây viền tương phản.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám Ghi\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Pique\r\nThành phần: 92% Polyester và 8% Spandex, và vải lót là 85% Polyester và 15% Cotton\r\nĐộ co giãn: Thun co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 18),
(100, 597000, 'Áo Khoác Bomber Corduroy Mềm Mịn No Style M42 Đen', 'Mã số: #0023458\r\n\r\nÁo Khoác Bomber dáng rộng, vải thun Pique co giãn, phối dây viền tương phản.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám Ghi\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Pique\r\nThành phần: 92% Polyester và 8% Spandex, và vải lót là 85% Polyester và 15% Cotton\r\nĐộ co giãn: Thun co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 18),
(101, 557000, 'Áo Khoác No Style M44 Xanh Dương', 'Mã số: #0023458\r\n\r\nÁo Khoác Bomber dáng rộng, vải thun Pique co giãn, phối dây viền tương phản.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám Ghi\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Pique\r\nThành phần: 92% Polyester và 8% Spandex, và vải lót là 85% Polyester và 15% Cotton\r\nĐộ co giãn: Thun co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 18),
(102, 697000, 'Áo Khoác Bomber Vải Pique Co Giãn No Style M45 Đen', 'Mã số: #0023458\r\n\r\nÁo Khoác Bomber dáng rộng, vải thun Pique co giãn, phối dây viền tương phản.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám Ghi\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Pique\r\nThành phần: 92% Polyester và 8% Spandex, và vải lót là 85% Polyester và 15% Cotton\r\nĐộ co giãn: Thun co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 18),
(103, 597000, 'Áo Khoác Bomber Corduroy Mềm Mịn No Style M42 Xanh Đen', 'Mã số: #0023458\r\n\r\nÁo Khoác Bomber dáng rộng, vải thun Pique co giãn, phối dây viền tương phản.\r\n\r\nLoại sản phẩm : Áo khoác không nón\r\nMàu sắc: Xám Ghi\r\nKiểu dáng: Dáng rộng\r\nChất liệu: Pique\r\nThành phần: 92% Polyester và 8% Spandex, và vải lót là 85% Polyester và 15% Cotton\r\nĐộ co giãn: Thun co giãn\r\nNhân dịp: Hằng ngày\r\nChiều dài tay áo: Tay dài\r\nBộ sưu tập: No Style', 18),
(104, 287000, 'Áo Khoác Hoodie Waffle Thoáng Khí Seventy Seven 39 Xám', 'Mã số: #0023191\r\n\r\nÁo khoác Hoodie chống nắng ít nhăn, bền màu, trẻ trung năng động.\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc:  Xám\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Waffle\r\nThành phần: 100% Polyester\r\nKỹ thuật: Họa tiết 2D\r\nĐộ co giãn: Co giãn tốt\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven ', 19),
(105, 287000, 'Áo Khoác Hoodie Waffle Thoáng Khí Seventy Seven 39 Đen', 'Mã số: #0023191\r\n\r\nÁo khoác Hoodie chống nắng ít nhăn, bền màu, trẻ trung năng động.\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc:  Xám\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Waffle\r\nThành phần: 100% Polyester\r\nKỹ thuật: Họa tiết 2D\r\nĐộ co giãn: Co giãn tốt\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven ', 19),
(106, 287000, 'Áo Khoác Hoodie Waffle Thoáng Khí Seventy Seven 39 Nâu Đất', 'Mã số: #0023191\r\n\r\nÁo khoác Hoodie chống nắng ít nhăn, bền màu, trẻ trung năng động.\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc:  Xám\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Waffle\r\nThành phần: 100% Polyester\r\nKỹ thuật: Họa tiết 2D\r\nĐộ co giãn: Co giãn tốt\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven ', 19),
(107, 197000, 'Áo Khoác Hoodie Waffle Thoáng Khí Seventy Seven 39 Be', 'Mã số: #0023191\r\n\r\nÁo khoác Hoodie chống nắng ít nhăn, bền màu, trẻ trung năng động.\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc:  Xám\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Waffle\r\nThành phần: 100% Polyester\r\nKỹ thuật: Họa tiết 2D\r\nĐộ co giãn: Co giãn tốt\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven ', 19),
(108, 287000, 'Áo Khoác Hoodie Waffle Thoáng Khí Seventy Seven 39 Xanh Đen', 'Mã số: #0023191\r\n\r\nÁo khoác Hoodie chống nắng ít nhăn, bền màu, trẻ trung năng động.\r\nLoại sản phẩm : Áo khoác có nón\r\nMàu sắc:  Xám\r\nKiểu dáng: Dáng vừa\r\nChất liệu: Vải Waffle\r\nThành phần: 100% Polyester\r\nKỹ thuật: Họa tiết 2D\r\nĐộ co giãn: Co giãn tốt\r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: Seventy Seven ', 19),
(109, 327000, 'Áo Khoác The Beginner M006 Đen', 'Mã số: #0024496\r\n\r\nÁo Khoác Thể Thao The Beginner M006\r\nLoại sản phẩm: Áo khoác thể thao nam\r\nMàu sắc: Đen\r\nKiểu dáng: Dáng vừa\r\nChất liệu:  Double Face Diamond Polyester\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Co giãn tốt \r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Beginner', 20),
(110, 259100, 'Áo Khoác The Beginner M006 Xanh Rêu', 'Mã số: #0024496\r\n\r\nÁo Khoác Thể Thao The Beginner M006\r\nLoại sản phẩm: Áo khoác thể thao nam\r\nMàu sắc: Đen\r\nKiểu dáng: Dáng vừa\r\nChất liệu:  Double Face Diamond Polyester\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Co giãn tốt \r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Beginner', 20),
(111, 259000, 'Áo Khoác The Beginner M006 Đỏ', 'Mã số: #0024496\r\n\r\nÁo Khoác Thể Thao The Beginner M006\r\nLoại sản phẩm: Áo khoác thể thao nam\r\nMàu sắc: Đen\r\nKiểu dáng: Dáng vừa\r\nChất liệu:  Double Face Diamond Polyester\r\nThành phần: 100% Polyester\r\nĐộ co giãn: Co giãn tốt \r\nNhân dịp: Hằng ngày\r\nChiều dài áo dài tay: Tay dài\r\nBộ sưu tập: The Beginner', 20);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_size`
--

CREATE TABLE `tb_size` (
  `id` int(11) NOT NULL,
  `id_product` int(11) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_size`
--

INSERT INTO `tb_size` (`id`, `id_product`, `name`) VALUES
(16, 10, 'X'),
(17, 10, 'L'),
(18, 10, 'XL'),
(19, 10, 'XXL'),
(20, 11, 'L'),
(21, 11, 'XL'),
(22, 11, 'XXL'),
(23, 13, 'L'),
(24, 13, 'XL'),
(25, 13, 'XXL'),
(26, 15, 'L'),
(27, 15, 'XL'),
(28, 15, 'XXL'),
(29, 16, 'L'),
(30, 16, 'XL'),
(31, 16, 'XXL'),
(32, 17, 'L'),
(33, 17, 'XL'),
(34, 17, 'XXL'),
(35, 12, 'L'),
(36, 12, 'XL'),
(37, 12, 'XXL'),
(38, 18, 'L'),
(39, 18, 'XL'),
(40, 18, 'XXL');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_user`
--

CREATE TABLE `tb_user` (
  `id` int(11) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_user`
--

INSERT INTO `tb_user` (`id`, `user_name`, `password`, `email`, `address`, `phone`) VALUES
(1, 'admin', '123456', 'admin@example.com', 'Hà Nội', '0123456789'),
(2, 'khach1', '123456', 'khach1@example.com', 'TP. Hồ Chí Minh', '0987654321'),
(3, 'nhanvien1', '123456', 'nv1@example.com', 'Đà Nẵng', '0911223344'),
(4, 'khach2', '123456', 'khach2@example.com', 'Hải Phòng', '0909123456'),
(5, 'khach3', '123456', 'khach3@example.com', 'Cần Thơ', '0933123456'),
(6, 'nhanvien2', '123456', 'nv2@example.com', 'Huế', '0977123456');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_user_role`
--

CREATE TABLE `tb_user_role` (
  `id_user` int(11) NOT NULL,
  `id_role` int(11) NOT NULL,
  `module` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_user_role`
--

INSERT INTO `tb_user_role` (`id_user`, `id_role`, `module`) VALUES
(1, 1, 'Quản trị hệ thống'),
(2, 2, 'Mua hàng'),
(3, 3, 'Quản lý đơn hàng'),
(4, 2, 'Mua hàng'),
(5, 2, 'Mua hàng'),
(6, 3, 'Hỗ trợ khách hàng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tb_voucher`
--

CREATE TABLE `tb_voucher` (
  `id` int(11) NOT NULL,
  `code` varchar(50) DEFAULT NULL,
  `id_product` int(11) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `solan_sd` int(11) DEFAULT 1,
  `type_voucher` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tb_voucher`
--

INSERT INTO `tb_voucher` (`id`, `code`, `id_product`, `name`, `solan_sd`, `type_voucher`) VALUES
(1, 'SALE10', 10, 'Giảm 10% toàn bộ đơn hàng', 10, 'percent'),
(2, 'FREESHIP', NULL, 'Miễn phí vận chuyển', 200, 'ship'),
(3, 'DISCOUNT50', NULL, 'Giảm 50k cho quần jeans', 50, 'money');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `tb_cattagories`
--
ALTER TABLE `tb_cattagories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Chỉ mục cho bảng `tb_hinhanh`
--
ALTER TABLE `tb_hinhanh`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_product` (`id_product`);

--
-- Chỉ mục cho bảng `tb_mausac`
--
ALTER TABLE `tb_mausac`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_product` (`id_product`);

--
-- Chỉ mục cho bảng `tb_order`
--
ALTER TABLE `tb_order`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_user` (`id_user`);

--
-- Chỉ mục cho bảng `tb_order_items`
--
ALTER TABLE `tb_order_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ux_order_product_variant` (`id_order`,`id_product`,`id_size`,`id_mausac`),
  ADD KEY `id_product` (`id_product`),
  ADD KEY `id_size` (`id_size`),
  ADD KEY `id_mausac` (`id_mausac`);

--
-- Chỉ mục cho bảng `tb_role`
--
ALTER TABLE `tb_role`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tb_sanpham`
--
ALTER TABLE `tb_sanpham`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_cattagories` (`id_cattagories`);

--
-- Chỉ mục cho bảng `tb_size`
--
ALTER TABLE `tb_size`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_product` (`id_product`);

--
-- Chỉ mục cho bảng `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tb_user_role`
--
ALTER TABLE `tb_user_role`
  ADD PRIMARY KEY (`id_user`,`id_role`),
  ADD KEY `id_role` (`id_role`);

--
-- Chỉ mục cho bảng `tb_voucher`
--
ALTER TABLE `tb_voucher`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_product` (`id_product`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `tb_cattagories`
--
ALTER TABLE `tb_cattagories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT cho bảng `tb_hinhanh`
--
ALTER TABLE `tb_hinhanh`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT cho bảng `tb_mausac`
--
ALTER TABLE `tb_mausac`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT cho bảng `tb_order`
--
ALTER TABLE `tb_order`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `tb_order_items`
--
ALTER TABLE `tb_order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `tb_role`
--
ALTER TABLE `tb_role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `tb_sanpham`
--
ALTER TABLE `tb_sanpham`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT cho bảng `tb_size`
--
ALTER TABLE `tb_size`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT cho bảng `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `tb_voucher`
--
ALTER TABLE `tb_voucher`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `tb_cattagories`
--
ALTER TABLE `tb_cattagories`
  ADD CONSTRAINT `tb_cattagories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `tb_cattagories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_hinhanh`
--
ALTER TABLE `tb_hinhanh`
  ADD CONSTRAINT `tb_hinhanh_ibfk_1` FOREIGN KEY (`id_product`) REFERENCES `tb_sanpham` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_mausac`
--
ALTER TABLE `tb_mausac`
  ADD CONSTRAINT `tb_mausac_ibfk_1` FOREIGN KEY (`id_product`) REFERENCES `tb_sanpham` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_order`
--
ALTER TABLE `tb_order`
  ADD CONSTRAINT `tb_order_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `tb_user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_order_items`
--
ALTER TABLE `tb_order_items`
  ADD CONSTRAINT `tb_order_items_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `tb_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_order_items_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `tb_sanpham` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_order_items_ibfk_3` FOREIGN KEY (`id_size`) REFERENCES `tb_size` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_order_items_ibfk_4` FOREIGN KEY (`id_mausac`) REFERENCES `tb_mausac` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_sanpham`
--
ALTER TABLE `tb_sanpham`
  ADD CONSTRAINT `tb_sanpham_ibfk_1` FOREIGN KEY (`id_cattagories`) REFERENCES `tb_cattagories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_size`
--
ALTER TABLE `tb_size`
  ADD CONSTRAINT `tb_size_ibfk_1` FOREIGN KEY (`id_product`) REFERENCES `tb_sanpham` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_user_role`
--
ALTER TABLE `tb_user_role`
  ADD CONSTRAINT `tb_user_role_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `tb_user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tb_user_role_ibfk_2` FOREIGN KEY (`id_role`) REFERENCES `tb_role` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `tb_voucher`
--
ALTER TABLE `tb_voucher`
  ADD CONSTRAINT `tb_voucher_ibfk_1` FOREIGN KEY (`id_product`) REFERENCES `tb_sanpham` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
