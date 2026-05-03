-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 03, 2026 at 05:44 PM
-- Server version: 8.0.34
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shopaccgame`
--

-- --------------------------------------------------------

--
-- Table structure for table `anhsohuu`
--

CREATE TABLE `anhsohuu` (
  `id_sohuu` int NOT NULL,
  `id_tai_khoan` int NOT NULL,
  `anh` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `anhsohuu`
--

INSERT INTO `anhsohuu` (`id_sohuu`, `id_tai_khoan`, `anh`) VALUES
(17, 1011, 'img/sanpham/20160.jpg'),
(19, 1011, 'img/sanpham/20160.jpg'),
(20, 1001, 'img/sanpham/20160.jpg'),
(21, 1001, 'img/sanpham/20160.jpg'),
(22, 1004, 'img/sanpham/20160.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `banner`
--

CREATE TABLE `banner` (
  `id` int NOT NULL,
  `anh` varchar(1000) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `banner`
--

INSERT INTO `banner` (`id`, `anh`) VALUES
(1, 'img/banner/image-2ea1bf1d-a0d8-44cd-988f-32f4c03b28e2.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `danhmucgame`
--

CREATE TABLE `danhmucgame` (
  `id_danhmuc` int NOT NULL,
  `ten` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL,
  `anh` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL,
  `id_loai_game` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `danhmucgame`
--

INSERT INTO `danhmucgame` (`id_danhmuc`, `ten`, `anh`, `id_loai_game`) VALUES
(1, 'ACC LMHT NHIỀU SKIN 123', 'img/danhmuc/49212118c974ffaee3e2224aa8c97a18.gif', 2),
(38, '123', '', 2),
(39, 'qưe', 'img/danhmuc/test.php', 2);

-- --------------------------------------------------------

--
-- Table structure for table `khuyenmai`
--

CREATE TABLE `khuyenmai` (
  `id_km` int NOT NULL,
  `ten` varchar(1000) COLLATE utf8mb3_unicode_ci NOT NULL,
  `giatri` int NOT NULL DEFAULT '0',
  `ngaytao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `khuyenmai`
--

INSERT INTO `khuyenmai` (`id_km`, `ten`, `giatri`, `ngaytao`) VALUES
(1, 'Giảm giá 30%', 30, '2023-12-01 12:51:29'),
(2, 'Khuyến mãi 22%', 20, '2023-12-01 13:23:14'),
(3, 'Không khuyến mãi', 0, '2023-12-01 13:27:46'),
(4, 'Giá giá 10%', 10, '2023-12-05 11:40:11');

-- --------------------------------------------------------

--
-- Table structure for table `linhthu`
--

CREATE TABLE `linhthu` (
  `id` int NOT NULL,
  `ten` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL,
  `anh` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `linhthu`
--

INSERT INTO `linhthu` (`id`, `ten`, `anh`) VALUES
(1, 'Grizzle 3*', 'img/linhthu/55013.png'),
(3, 'Tinh Khuyển Bạch Linh 1*', 'img/linhthu/72010.png'),
(4, 'Tinh Khuyển Bạch Linh 1*', 'img/linhthu/65016.png');

-- --------------------------------------------------------

--
-- Table structure for table `linhthusohuu`
--

CREATE TABLE `linhthusohuu` (
  `id_tai_khoan` int NOT NULL,
  `id` int NOT NULL,
  `id_sohuu` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `linhthusohuu`
--

INSERT INTO `linhthusohuu` (`id_tai_khoan`, `id`, `id_sohuu`) VALUES
(1001, 1, 2),
(1001, 3, 3),
(1001, 4, 4);

-- --------------------------------------------------------

--
-- Table structure for table `loaitaikhoan`
--

CREATE TABLE `loaitaikhoan` (
  `id_loai_game` int NOT NULL,
  `ten` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `loaitaikhoan`
--

INSERT INTO `loaitaikhoan` (`id_loai_game`, `ten`) VALUES
(2, 'Liên Minh Huyền Thoại'),
(3, 'Đấu Trường Chân Lí');

-- --------------------------------------------------------

--
-- Table structure for table `phanquyen`
--

CREATE TABLE `phanquyen` (
  `maquyen` int NOT NULL,
  `tenquyen` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `phanquyen`
--

INSERT INTO `phanquyen` (`maquyen`, `tenquyen`) VALUES
(1, 'Người dùng'),
(2, 'Admin'),
(3, 'Nhân Viên');

-- --------------------------------------------------------

--
-- Table structure for table `taikhoangame`
--

CREATE TABLE `taikhoangame` (
  `id_tai_khoan` int NOT NULL,
  `taikhoan` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL,
  `matkhau` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL,
  `anh` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL,
  `rank` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL,
  `giahientai` int NOT NULL,
  `id_danhmuc` int NOT NULL,
  `trangthai` int NOT NULL DEFAULT '1',
  `ngaytao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sl_tuong` int NOT NULL DEFAULT '0',
  `sl_trang_phuc` int NOT NULL DEFAULT '0',
  `sl_linh_thu` int NOT NULL DEFAULT '0',
  `id_km` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `taikhoangame`
--

INSERT INTO `taikhoangame` (`id_tai_khoan`, `taikhoan`, `matkhau`, `anh`, `rank`, `giahientai`, `id_danhmuc`, `trangthai`, `ngaytao`, `sl_tuong`, `sl_trang_phuc`, `sl_linh_thu`, `id_km`) VALUES
(1001, 'phuocdiaca', 'phuoc123', 'img/sanpham/20160.jpg', 'Đồng 1', 100000, 1, 0, '2023-11-12 03:34:18', 100, 52, 24, 2),
(1003, 'ngotanphuoc2', 'phuoc123', 'img/sanpham/20160.jpg', 'Đồng', 50000, 1, 0, '2023-11-13 02:34:40', 0, 0, 0, 1),
(1004, 'ngotanphuoc4', 'phuoc123', 'img/sanpham/20160.jpg', 'Sắt', 40000, 1, 0, '2023-11-13 02:52:53', 6, 0, 0, 1),
(1005, 'ngotanphuoc5', 'phuoc123', 'https://cdns.diongame.com/static/image-a9ee5991-a9c4-41be-9af4-17e9dfdb5636.jpeg', 'Đồng', 200000, 1, 0, '2023-11-13 02:53:49', 0, 0, 0, 1),
(1006, 'ngotanphuoc6', 'phuoc123', 'https://cdns.diongame.com/static/image-a9ee5991-a9c4-41be-9af4-17e9dfdb5636.jpeg', 'Đồng', 50000, 1, 0, '2023-11-13 02:55:03', 0, 0, 0, 3),
(1008, 'ngotanphuoc7', 'phuoc123', 'https://cdns.diongame.com/static/image-a9ee5991-a9c4-41be-9af4-17e9dfdb5636.jpeg', 'Đồng', 200000, 1, 0, '2023-11-13 02:57:51', 0, 0, 0, 1),
(1009, 'ngotanphuoc8', 'phuoc123', 'https://cdns.diongame.com/static/image-a9ee5991-a9c4-41be-9af4-17e9dfdb5636.jpeg', 'Sắt', 50000, 1, 1, '2023-11-13 02:58:32', 0, 0, 0, 1),
(1010, 'ngotanphuoc9', 'phuoc123', 'https://cdns.diongame.com/static/image-a9ee5991-a9c4-41be-9af4-17e9dfdb5636.jpeg', 'Đồng', 150000, 1, 1, '2023-11-13 02:59:03', 0, 0, 0, 1),
(1011, 'ngotanphuoc10', 'phuoc123', 'https://cdns.diongame.com/static/image-678b9e5f-a38a-41a5-b7c2-931e15e2c62f.jpeg', 'Đồng', 100000, 1, 0, '2023-11-13 05:13:54', 0, 0, 0, 1),
(5014, 'ưq123', 'qưeqw', '', 'sắt', 100000, 1, 0, '2024-01-06 09:40:58', 12, 2, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `taikhoannguoidung`
--

CREATE TABLE `taikhoannguoidung` (
  `taikhoan` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '0',
  `matkhau` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL,
  `sodu` int NOT NULL DEFAULT '0',
  `maquyen` int NOT NULL,
  `ngaytao` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `taikhoannguoidung`
--

INSERT INTO `taikhoannguoidung` (`taikhoan`, `matkhau`, `email`, `sodu`, `maquyen`, `ngaytao`) VALUES
('Phước TEst', '8baadb24f3f7c58bec37a07adf567c52', 'hongdien630@gmail.com', 0, 1, '2024-09-27 12:58:06'),
('phuoc123', '202cb962ac59075b964b07152d234b70', 'phuocngopro1@gmail.com', 860000, 2, '2024-09-27 11:18:44');

-- --------------------------------------------------------

--
-- Table structure for table `thongtinshopacc`
--

CREATE TABLE `thongtinshopacc` (
  `anhlogo` varchar(1000) COLLATE utf8mb3_unicode_ci NOT NULL,
  `thongbao` varchar(1000) COLLATE utf8mb3_unicode_ci NOT NULL,
  `id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `thongtinshopacc`
--

INSERT INTO `thongtinshopacc` (`anhlogo`, `thongbao`, `id`) VALUES
('img/logo/96d6f2e7e1f705ab5e59c84a6dc009b2.png', 'SALE HÈ TÀI KHOẢN GIÁ RẺ - CAM KẾT TÀI KHOẢN ĐÃ LIÊN KẾT RIOT - TÀI KHOẢN ĐƯỢC BẢO HÀNH CHỌN ĐỜI!!', 1);

-- --------------------------------------------------------

--
-- Table structure for table `thongtintaikhoandaban`
--

CREATE TABLE `thongtintaikhoandaban` (
  `taikhoan` varchar(50) COLLATE utf8mb3_unicode_ci NOT NULL,
  `id_tai_khoan` int NOT NULL,
  `ngaymua` datetime NOT NULL,
  `gia` int NOT NULL,
  `id_km` int NOT NULL,
  `id_hoa_don` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `thongtintaikhoandaban`
--

INSERT INTO `thongtintaikhoandaban` (`taikhoan`, `id_tai_khoan`, `ngaymua`, `gia`, `id_km`, `id_hoa_don`) VALUES
('phuoc123', 1008, '2026-01-11 19:18:43', 140000, 1, 7);

-- --------------------------------------------------------

--
-- Table structure for table `trangphuc`
--

CREATE TABLE `trangphuc` (
  `id` int NOT NULL,
  `ten` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL,
  `anh` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `trangphuc`
--

INSERT INTO `trangphuc` (`id`, `ten`, `anh`) VALUES
(2, 'Alistar Đen', 'img/trangphuc/AlistarLoadScreen_1 (1).jpg');

-- --------------------------------------------------------

--
-- Table structure for table `trangphucsohuu`
--

CREATE TABLE `trangphucsohuu` (
  `id_tai_khoan` int NOT NULL,
  `id` int NOT NULL,
  `id_sohuu` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `trangphucsohuu`
--

INSERT INTO `trangphucsohuu` (`id_tai_khoan`, `id`, `id_sohuu`) VALUES
(1001, 2, 6);

-- --------------------------------------------------------

--
-- Table structure for table `tuong`
--

CREATE TABLE `tuong` (
  `id` int NOT NULL,
  `ten` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL,
  `anh` varchar(100) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `tuong`
--

INSERT INTO `tuong` (`id`, `ten`, `anh`) VALUES
(3, 'Galio', 'img/tuong/3.png'),
(4, 'Alistar', 'img/tuong/12.png'),
(7, 'Annie', 'img/tuong/1.png'),
(8, 'Vladimir', 'img/tuong/8.png'),
(9, 'Kayle', 'img/tuong/10.png'),
(10, 'Olaf', 'img/tuong/2.png'),
(11, 'Fiddle Stick', 'img/tuong/9.png');

-- --------------------------------------------------------

--
-- Table structure for table `tuongsohuu`
--

CREATE TABLE `tuongsohuu` (
  `id_tai_khoan` int NOT NULL,
  `id` int NOT NULL,
  `id_sohuu` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `tuongsohuu`
--

INSERT INTO `tuongsohuu` (`id_tai_khoan`, `id`, `id_sohuu`) VALUES
(1001, 3, 2),
(1001, 4, 8),
(1001, 7, 10),
(1001, 8, 11),
(1003, 4, 13),
(1004, 3, 15),
(1004, 4, 16),
(1004, 7, 17),
(1004, 8, 18),
(1004, 9, 19),
(1001, 11, 20),
(1001, 9, 21),
(1001, 10, 22);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anhsohuu`
--
ALTER TABLE `anhsohuu`
  ADD PRIMARY KEY (`id_sohuu`),
  ADD KEY `id_tai_khoan` (`id_tai_khoan`);

--
-- Indexes for table `banner`
--
ALTER TABLE `banner`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `danhmucgame`
--
ALTER TABLE `danhmucgame`
  ADD PRIMARY KEY (`id_danhmuc`),
  ADD KEY `id_danhmuc` (`id_danhmuc`),
  ADD KEY `id_loai_game` (`id_loai_game`);

--
-- Indexes for table `khuyenmai`
--
ALTER TABLE `khuyenmai`
  ADD PRIMARY KEY (`id_km`);

--
-- Indexes for table `linhthu`
--
ALTER TABLE `linhthu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `linhthusohuu`
--
ALTER TABLE `linhthusohuu`
  ADD PRIMARY KEY (`id_sohuu`),
  ADD KEY `linhthusohuu_ibfk_1` (`id`),
  ADD KEY `linhthusohuu_ibfk_2` (`id_tai_khoan`);

--
-- Indexes for table `loaitaikhoan`
--
ALTER TABLE `loaitaikhoan`
  ADD PRIMARY KEY (`id_loai_game`);

--
-- Indexes for table `phanquyen`
--
ALTER TABLE `phanquyen`
  ADD PRIMARY KEY (`maquyen`);

--
-- Indexes for table `taikhoangame`
--
ALTER TABLE `taikhoangame`
  ADD PRIMARY KEY (`id_tai_khoan`),
  ADD KEY `taikhoangame_ibfk_1` (`id_danhmuc`),
  ADD KEY `id_km` (`id_km`);

--
-- Indexes for table `taikhoannguoidung`
--
ALTER TABLE `taikhoannguoidung`
  ADD PRIMARY KEY (`taikhoan`),
  ADD KEY `taikhoannguoidung_ibfk_1` (`maquyen`);

--
-- Indexes for table `thongtinshopacc`
--
ALTER TABLE `thongtinshopacc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `thongtintaikhoandaban`
--
ALTER TABLE `thongtintaikhoandaban`
  ADD PRIMARY KEY (`id_hoa_don`),
  ADD KEY `thongtintaikhoandaban_ibfk_1` (`taikhoan`),
  ADD KEY `thongtintaikhoandaban_ibfk_2` (`id_tai_khoan`),
  ADD KEY `id_km` (`id_km`);

--
-- Indexes for table `trangphuc`
--
ALTER TABLE `trangphuc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trangphucsohuu`
--
ALTER TABLE `trangphucsohuu`
  ADD PRIMARY KEY (`id_sohuu`),
  ADD KEY `trangphucsohuu_ibfk_1` (`id`),
  ADD KEY `trangphucsohuu_ibfk_2` (`id_tai_khoan`);

--
-- Indexes for table `tuong`
--
ALTER TABLE `tuong`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tuongsohuu`
--
ALTER TABLE `tuongsohuu`
  ADD PRIMARY KEY (`id_sohuu`),
  ADD KEY `tuongsohuu_ibfk_1` (`id_tai_khoan`),
  ADD KEY `tuongsohuu_ibfk_2` (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `anhsohuu`
--
ALTER TABLE `anhsohuu`
  MODIFY `id_sohuu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `banner`
--
ALTER TABLE `banner`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `danhmucgame`
--
ALTER TABLE `danhmucgame`
  MODIFY `id_danhmuc` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `khuyenmai`
--
ALTER TABLE `khuyenmai`
  MODIFY `id_km` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `linhthu`
--
ALTER TABLE `linhthu`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `linhthusohuu`
--
ALTER TABLE `linhthusohuu`
  MODIFY `id_sohuu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `loaitaikhoan`
--
ALTER TABLE `loaitaikhoan`
  MODIFY `id_loai_game` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `phanquyen`
--
ALTER TABLE `phanquyen`
  MODIFY `maquyen` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `taikhoangame`
--
ALTER TABLE `taikhoangame`
  MODIFY `id_tai_khoan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5015;

--
-- AUTO_INCREMENT for table `thongtinshopacc`
--
ALTER TABLE `thongtinshopacc`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `thongtintaikhoandaban`
--
ALTER TABLE `thongtintaikhoandaban`
  MODIFY `id_hoa_don` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `trangphuc`
--
ALTER TABLE `trangphuc`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `trangphucsohuu`
--
ALTER TABLE `trangphucsohuu`
  MODIFY `id_sohuu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tuong`
--
ALTER TABLE `tuong`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tuongsohuu`
--
ALTER TABLE `tuongsohuu`
  MODIFY `id_sohuu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `anhsohuu`
--
ALTER TABLE `anhsohuu`
  ADD CONSTRAINT `anhsohuu_ibfk_1` FOREIGN KEY (`id_tai_khoan`) REFERENCES `taikhoangame` (`id_tai_khoan`) ON DELETE CASCADE ON UPDATE RESTRICT;

--
-- Constraints for table `linhthusohuu`
--
ALTER TABLE `linhthusohuu`
  ADD CONSTRAINT `linhthusohuu_ibfk_1` FOREIGN KEY (`id`) REFERENCES `linhthu` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  ADD CONSTRAINT `linhthusohuu_ibfk_2` FOREIGN KEY (`id_tai_khoan`) REFERENCES `taikhoangame` (`id_tai_khoan`) ON DELETE CASCADE ON UPDATE RESTRICT;

--
-- Constraints for table `taikhoangame`
--
ALTER TABLE `taikhoangame`
  ADD CONSTRAINT `taikhoangame_ibfk_1` FOREIGN KEY (`id_danhmuc`) REFERENCES `danhmucgame` (`id_danhmuc`) ON DELETE CASCADE ON UPDATE RESTRICT,
  ADD CONSTRAINT `taikhoangame_ibfk_2` FOREIGN KEY (`id_km`) REFERENCES `khuyenmai` (`id_km`) ON DELETE CASCADE ON UPDATE RESTRICT;

--
-- Constraints for table `taikhoannguoidung`
--
ALTER TABLE `taikhoannguoidung`
  ADD CONSTRAINT `taikhoannguoidung_ibfk_1` FOREIGN KEY (`maquyen`) REFERENCES `phanquyen` (`maquyen`) ON DELETE CASCADE ON UPDATE RESTRICT;

--
-- Constraints for table `thongtintaikhoandaban`
--
ALTER TABLE `thongtintaikhoandaban`
  ADD CONSTRAINT `thongtintaikhoandaban_ibfk_1` FOREIGN KEY (`taikhoan`) REFERENCES `taikhoannguoidung` (`taikhoan`) ON DELETE CASCADE ON UPDATE RESTRICT,
  ADD CONSTRAINT `thongtintaikhoandaban_ibfk_2` FOREIGN KEY (`id_tai_khoan`) REFERENCES `taikhoangame` (`id_tai_khoan`) ON DELETE CASCADE ON UPDATE RESTRICT,
  ADD CONSTRAINT `thongtintaikhoandaban_ibfk_3` FOREIGN KEY (`id_km`) REFERENCES `khuyenmai` (`id_km`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `trangphucsohuu`
--
ALTER TABLE `trangphucsohuu`
  ADD CONSTRAINT `trangphucsohuu_ibfk_1` FOREIGN KEY (`id`) REFERENCES `trangphuc` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  ADD CONSTRAINT `trangphucsohuu_ibfk_2` FOREIGN KEY (`id_tai_khoan`) REFERENCES `taikhoangame` (`id_tai_khoan`) ON DELETE CASCADE ON UPDATE RESTRICT;

--
-- Constraints for table `tuongsohuu`
--
ALTER TABLE `tuongsohuu`
  ADD CONSTRAINT `tuongsohuu_ibfk_1` FOREIGN KEY (`id_tai_khoan`) REFERENCES `taikhoangame` (`id_tai_khoan`) ON DELETE CASCADE ON UPDATE RESTRICT,
  ADD CONSTRAINT `tuongsohuu_ibfk_2` FOREIGN KEY (`id`) REFERENCES `tuong` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
