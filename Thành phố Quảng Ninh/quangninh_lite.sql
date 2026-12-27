-- Data (LITE) for Thành phố Quảng Ninh (id: 10, code: 22) | 54 wards
SET NAMES utf8mb4;
SET time_zone = '+07:00';

CREATE TABLE IF NOT EXISTS `provinces` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(10) NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `name_slug` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_provinces_code` (`code`),
  KEY `idx_provinces_name_slug` (`name_slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `wards` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `local_id` INT UNSIGNED NOT NULL,
  `code` VARCHAR(10) NOT NULL,
  `province_id` INT UNSIGNED NOT NULL,
  `province_code` VARCHAR(10) NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `name_slug` VARCHAR(150) NOT NULL,
  `type` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wards_code` (`code`),
  UNIQUE KEY `uq_wards_province_local_id` (`province_id`, `local_id`),
  KEY `idx_wards_province_id` (`province_id`),
  KEY `idx_wards_province_code` (`province_code`),
  KEY `idx_wards_name_slug` (`name_slug`),
  KEY `idx_wards_type` (`type`),
  CONSTRAINT `fk_wards_province_id`
    FOREIGN KEY (`province_id`) REFERENCES `provinces` (`id`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

START TRANSACTION;

INSERT INTO `provinces` (`id`, `code`, `name`, `name_slug`) VALUES
  (10, '22', 'Thành phố Quảng Ninh', 'thanhphoquangninh')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (721, 1, '06652', 10, '22', 'Phường Hà Tu', 'phuonghatu', 'Phường'),
  (722, 2, '06658', 10, '22', 'Phường Cao Xanh', 'phuongcaoxanh', 'Phường'),
  (723, 3, '06661', 10, '22', 'Phường Việt Hưng', 'phuongviethung', 'Phường'),
  (724, 4, '06673', 10, '22', 'Phường Bãi Cháy', 'phuongbaichay', 'Phường'),
  (725, 5, '06676', 10, '22', 'Phường Hà Lầm', 'phuonghalam', 'Phường'),
  (726, 6, '06685', 10, '22', 'Phường Hồng Gai', 'phuonghonggai', 'Phường'),
  (727, 7, '06688', 10, '22', 'Phường Hạ Long', 'phuonghalong', 'Phường'),
  (728, 8, '06706', 10, '22', 'Phường Tuần Châu', 'phuongtuanchau', 'Phường'),
  (729, 9, '06709', 10, '22', 'Phường Móng Cái 2', 'phuongmongcai2', 'Phường'),
  (730, 10, '06712', 10, '22', 'Phường Móng Cái 1', 'phuongmongcai1', 'Phường'),
  (731, 11, '06724', 10, '22', 'Xã Hải Sơn', 'xahaison', 'Xã'),
  (732, 12, '06733', 10, '22', 'Xã Hải Ninh', 'xahaininh', 'Xã'),
  (733, 13, '06736', 10, '22', 'Phường Móng Cái 3', 'phuongmongcai3', 'Phường'),
  (734, 14, '06757', 10, '22', 'Xã Vĩnh Thực', 'xavinhthuc', 'Xã'),
  (735, 15, '06760', 10, '22', 'Phường Mông Dương', 'phuongmongduong', 'Phường'),
  (736, 16, '06778', 10, '22', 'Phường Quang Hanh', 'phuongquanghanh', 'Phường'),
  (737, 17, '06781', 10, '22', 'Phường Cửa Ông', 'phuongcuaong', 'Phường'),
  (738, 18, '06793', 10, '22', 'Phường Cẩm Phả', 'phuongcampha', 'Phường'),
  (739, 19, '06799', 10, '22', 'Xã Hải Hòa', 'xahaihoa', 'Xã'),
  (740, 20, '06811', 10, '22', 'Phường Uông Bí', 'phuonguongbi', 'Phường'),
  (741, 21, '06820', 10, '22', 'Phường Vàng Danh', 'phuongvangdanh', 'Phường'),
  (742, 22, '06832', 10, '22', 'Phường Yên Tử', 'phuongyentu', 'Phường'),
  (743, 23, '06838', 10, '22', 'Xã Bình Liêu', 'xabinhlieu', 'Xã'),
  (744, 24, '06841', 10, '22', 'Xã Hoành Mô', 'xahoanhmo', 'Xã'),
  (745, 25, '06856', 10, '22', 'Xã Lục Hồn', 'xaluchon', 'Xã'),
  (746, 26, '06862', 10, '22', 'Xã Tiên Yên', 'xatienyen', 'Xã'),
  (747, 27, '06874', 10, '22', 'Xã Điền Xá', 'xadienxa', 'Xã'),
  (748, 28, '06877', 10, '22', 'Xã Đông Ngũ', 'xadongngu', 'Xã'),
  (749, 29, '06886', 10, '22', 'Xã Hải Lạng', 'xahailang', 'Xã'),
  (750, 30, '06895', 10, '22', 'Xã Đầm Hà', 'xadamha', 'Xã'),
  (751, 31, '06913', 10, '22', 'Xã Quảng Tân', 'xaquangtan', 'Xã'),
  (752, 32, '06922', 10, '22', 'Xã Quảng Hà', 'xaquangha', 'Xã'),
  (753, 33, '06931', 10, '22', 'Xã Quảng Đức', 'xaquangduc', 'Xã'),
  (754, 34, '06946', 10, '22', 'Xã Đường Hoa', 'xaduonghoa', 'Xã'),
  (755, 35, '06967', 10, '22', 'Xã Cái Chiên', 'xacaichien', 'Xã'),
  (756, 36, '06970', 10, '22', 'Xã Ba Chẽ', 'xabache', 'Xã'),
  (757, 37, '06979', 10, '22', 'Xã Kỳ Thượng', 'xakythuong', 'Xã'),
  (758, 38, '06985', 10, '22', 'Xã Lương Minh', 'xaluongminh', 'Xã'),
  (759, 39, '06994', 10, '22', 'Đặc khu Vân Đồn', 'dackhuvandon', 'Đặc khu'),
  (760, 40, '07030', 10, '22', 'Phường Hoành Bồ', 'phuonghoanhbo', 'Phường'),
  (761, 41, '07054', 10, '22', 'Xã Quảng La', 'xaquangla', 'Xã'),
  (762, 42, '07060', 10, '22', 'Xã Thống Nhất', 'xathongnhat', 'Xã'),
  (763, 43, '07069', 10, '22', 'Phường Mạo Khê', 'phuongmaokhe', 'Phường'),
  (764, 44, '07081', 10, '22', 'Phường Bình Khê', 'phuongbinhkhe', 'Phường'),
  (765, 45, '07090', 10, '22', 'Phường An Sinh', 'phuongansinh', 'Phường'),
  (766, 46, '07093', 10, '22', 'Phường Đông Triều', 'phuongdongtrieu', 'Phường'),
  (767, 47, '07114', 10, '22', 'Phường Hoàng Quế', 'phuonghoangque', 'Phường'),
  (768, 48, '07132', 10, '22', 'Phường Quảng Yên', 'phuongquangyen', 'Phường'),
  (769, 49, '07135', 10, '22', 'Phường Đông Mai', 'phuongdongmai', 'Phường'),
  (770, 50, '07147', 10, '22', 'Phường Hiệp Hòa', 'phuonghiephoa', 'Phường'),
  (771, 51, '07168', 10, '22', 'Phường Hà An', 'phuonghaan', 'Phường'),
  (772, 52, '07180', 10, '22', 'Phường Liên Hòa', 'phuonglienhoa', 'Phường'),
  (773, 53, '07183', 10, '22', 'Phường Phong Cốc', 'phuongphongcoc', 'Phường'),
  (774, 54, '07192', 10, '22', 'Đặc khu Cô Tô', 'dackhucoto', 'Đặc khu')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
