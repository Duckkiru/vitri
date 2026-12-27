-- Data for Thành phố Quảng Ninh (id: 10, code: 22) | 54 wards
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
  `latitude` DECIMAL(10, 6) DEFAULT NULL,
  `longitude` DECIMAL(10, 6) DEFAULT NULL,
  `name_en` VARCHAR(150) DEFAULT NULL,
  `note` TEXT DEFAULT NULL,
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

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (721, 1, '06652', 10, '22', 'Phường Hà Tu', 'phuonghatu', 'Phường', 20.962700, 107.159000, NULL, 'Đổi tên thành phường Hà Tu, hợp nhất phường Hà Phong, phường Hà Tu. Bỏ cấp huyện'),
  (722, 2, '06658', 10, '22', 'Phường Cao Xanh', 'phuongcaoxanh', 'Phường', 21.015200, 107.149000, NULL, 'Hợp nhất phường Cao Xanh, phường Hà Khánh. Bỏ cấp huyện'),
  (723, 3, '06661', 10, '22', 'Phường Việt Hưng', 'phuongviethung', 'Phường', 20.990300, 106.980000, NULL, 'Đổi tên thành phường Việt Hưng, hợp nhất phường Việt Hưng, phường Giếng Đáy, 1 phần phường Hà Khẩu. Bỏ cấp huyện'),
  (724, 4, '06673', 10, '22', 'Phường Bãi Cháy', 'phuongbaichay', 'Phường', 20.962000, 107.032000, NULL, 'Hợp nhất phường Bãi Cháy, phường Hùng Thắng. Bỏ cấp huyện'),
  (725, 5, '06676', 10, '22', 'Phường Hà Lầm', 'phuonghalam', 'Phường', 20.966800, 107.123000, NULL, 'Đổi tên thành phường Hà Lầm, hợp nhất phường Hà Lầm, phường Cao Thắng, phường Hà Trung. Bỏ cấp huyện'),
  (726, 6, '06685', 10, '22', 'Phường Hồng Gai', 'phuonghonggai', 'Phường', 20.954100, 107.078000, NULL, 'Đổi tên thành phường Hồng Gai, hợp nhất phường Hồng Gai, phường Bạch Đằng, phường Trần Hưng Đạo. Bỏ cấp huyện'),
  (727, 7, '06688', 10, '22', 'Phường Hạ Long', 'phuonghalong', 'Phường', 20.944400, 107.114000, NULL, 'Đổi tên thành phường Hạ Long, hợp nhất phường Hồng Hà, phường Hồng Hải. Bỏ cấp huyện'),
  (728, 8, '06706', 10, '22', 'Phường Tuần Châu', 'phuongtuanchau', 'Phường', 20.990200, 106.912000, NULL, 'Đổi tên thành phường Tuần Châu, hợp nhất phường Đại Yên, phường Tuần Châu, 1 phần phường Hà Khẩu. Bỏ cấp huyện'),
  (729, 9, '06709', 10, '22', 'Phường Móng Cái 2', 'phuongmongcai2', 'Phường', 21.491900, 107.949000, NULL, 'Đổi tên thành phường Móng Cái 2, hợp nhất phường Ninh Dương, phường Ka Long, xã Vạn Ninh. Bỏ cấp huyện'),
  (730, 10, '06712', 10, '22', 'Phường Móng Cái 1', 'phuongmongcai1', 'Phường', 21.502900, 107.995000, NULL, 'Đổi tên thành phường Móng Cái 1, hợp nhất phường Trần Phú, phường Hải Hòa, phường Bình Ngọc, phường Trà Cổ, xã Hải Xuân. Bỏ cấp huyện'),
  (731, 11, '06724', 10, '22', 'Xã Hải Sơn', 'xahaison', 'Xã', 21.608500, 107.818000, NULL, 'Hợp nhất xã Bắc Sơn, xã Hải Sơn. Bỏ cấp huyện'),
  (732, 12, '06733', 10, '22', 'Xã Hải Ninh', 'xahaininh', 'Xã', 21.536600, 107.799000, NULL, 'Đổi tên thành xã Hải Ninh, hợp nhất xã Quảng Nghĩa, xã Hải Tiến. Bỏ cấp huyện'),
  (733, 13, '06736', 10, '22', 'Phường Móng Cái 3', 'phuongmongcai3', 'Phường', 21.540600, 107.898000, NULL, 'Đổi tên thành phường Móng Cái 3, hợp nhất xã Hải Đông, phường Hải Yên. Bỏ cấp huyện'),
  (734, 14, '06757', 10, '22', 'Xã Vĩnh Thực', 'xavinhthuc', 'Xã', 21.373600, 107.917000, NULL, 'Hợp nhất xã Vĩnh Thực, xã Vĩnh Trung. Bỏ cấp huyện'),
  (735, 15, '06760', 10, '22', 'Phường Mông Dương', 'phuongmongduong', 'Phường', 21.073000, 107.327000, NULL, 'Hợp nhất phường Mông Dương, xã Dương Huy. Bỏ cấp huyện'),
  (736, 16, '06778', 10, '22', 'Phường Quang Hanh', 'phuongquanghanh', 'Phường', 20.999500, 107.212000, NULL, 'Hợp nhất phường Quang Hanh, phường Cẩm Thạch, phường Cẩm Thủy. Bỏ cấp huyện'),
  (737, 17, '06781', 10, '22', 'Phường Cửa Ông', 'phuongcuaong', 'Phường', 21.016400, 107.335000, NULL, 'Đổi tên thành phường Cửa Ông, hợp nhất phường Cửa Ông, phường Cẩm Phú, phường Cẩm Thịnh, phường Cẩm Sơn. Bỏ cấp huyện'),
  (738, 18, '06793', 10, '22', 'Phường Cẩm Phả', 'phuongcampha', 'Phường', 21.018600, 107.288000, NULL, 'Đổi tên thành phường Cẩm Phả, hợp nhất phường Cẩm Trung, phường Cẩm Thành, phường Cẩm Bình, phường Cẩm Tây, phường Cẩm Đông. Bỏ cấp huyện'),
  (739, 19, '06799', 10, '22', 'Xã Hải Hòa', 'xahaihoa', 'Xã', 21.145300, 107.363000, NULL, 'Giữ nguyên mã, điều chỉnh 1 phần diện tích tự nhiên nhập vào xã Hải Lạng. Bỏ cấp huyện'),
  (740, 20, '06811', 10, '22', 'Phường Uông Bí', 'phuonguongbi', 'Phường', 21.024900, 106.766000, NULL, 'Đổi tên thành phường Uông Bí, hợp nhất phường Quang Trung, phường Thanh Sơn, phường Yên Thanh và 1 phần phường Trưng Vương. Bỏ cấp huyện'),
  (741, 21, '06820', 10, '22', 'Phường Vàng Danh', 'phuongvangdanh', 'Phường', 21.086900, 106.810000, NULL, 'Đổi tên thành phường Vàng Danh, hợp nhất từ phường Vàng Danh, phường Bắc Sơn, phường Nam Khê và 1 phần phường Trưng Vương. Bỏ cấp huyện'),
  (742, 22, '06832', 10, '22', 'Phường Yên Tử', 'phuongyentu', 'Phường', 21.116100, 106.756000, NULL, 'Đổi tên thành phường Yên Tử, hợp nhất phường Phương Đông, phường Phương Nam, xã Thượng Yên Công. Bỏ cấp huyện'),
  (743, 23, '06838', 10, '22', 'Xã Bình Liêu', 'xabinhlieu', 'Xã', 21.517200, 107.387000, NULL, 'Đổi loại hình, hợp nhất thị trấn Bình Liêu, xã Húc Động, 1 phần xã Vô Ngại. Bỏ cấp huyện'),
  (744, 24, '06841', 10, '22', 'Xã Hoành Mô', 'xahoanhmo', 'Xã', 21.559200, 107.523000, NULL, 'Hợp nhất xã Đồng Văn, xã Hoành Mô. Bỏ cấp huyện'),
  (745, 25, '06856', 10, '22', 'Xã Lục Hồn', 'xaluchon', 'Xã', 21.573700, 107.438000, NULL, 'Hợp nhất xã Đồng Tâm, xã Lục Hồn. Bỏ cấp huyện'),
  (746, 26, '06862', 10, '22', 'Xã Tiên Yên', 'xatienyen', 'Xã', 21.376000, 107.394000, NULL, 'Đổi loại hình, hợp nhất xã Phong Dụ, xã Tiên Lãng, 1 phần xã Yên Than, 1 phần xã Đại Dực, 1 phần xã Đông Ngũ, 1 phần xã Vô Ngại. Bỏ cấp huyện'),
  (747, 27, '06874', 10, '22', 'Xã Điền Xá', 'xadienxa', 'Xã', 21.433900, 107.291000, NULL, 'Hợp nhất xã Điền Xá, xã Hà Lâu, 1 phần xã Yên Than. Bỏ cấp huyện'),
  (748, 28, '06877', 10, '22', 'Xã Đông Ngũ', 'xadongngu', 'Xã', 21.372300, 107.466000, NULL, 'Hợp nhất xã Đông Hải, 1 phần xã Đông Ngũ, 1 phần xã Đại Dực. Bỏ cấp huyện'),
  (749, 29, '06886', 10, '22', 'Xã Hải Lạng', 'xahailang', 'Xã', 21.264300, 107.384000, NULL, 'Hợp nhất xã Đồng Rui, 1 phần xã Hải Lạng, 1 phần xã Hải Hòa. Bỏ cấp huyện'),
  (750, 30, '06895', 10, '22', 'Xã Đầm Hà', 'xadamha', 'Xã', 21.345200, 107.601000, NULL, 'Đổi loại hình, hợp nhất xã Đầm Hà, xã Tân Bình, xã Đại Bình, xã Tân Lập, thị trấn Đầm Hà. Bỏ cấp huyện'),
  (751, 31, '06913', 10, '22', 'Xã Quảng Tân', 'xaquangtan', 'Xã', 21.417800, 107.545000, NULL, 'Hợp nhất xã Quảng An, xã Dực Yên, xã Quảng Lâm, xã Quảng Tân. Bỏ cấp huyện'),
  (752, 32, '06922', 10, '22', 'Xã Quảng Hà', 'xaquangha', 'Xã', 21.417400, 107.734000, NULL, 'Đổi loại hình, hợp nhất thị trấn Quảng Hà, xã Quảng Minh, xã Quảng Chính, xã Quảng Phong, 1 phần xã Quảng Long. Bỏ cấp huyện'),
  (753, 33, '06931', 10, '22', 'Xã Quảng Đức', 'xaquangduc', 'Xã', 21.548900, 107.710000, NULL, 'Đổi tên thành xã Quảng Đức, hợp nhất xã Quảng Đức, xã Quảng Thành, xã Quảng Thịnh. Bỏ cấp huyện'),
  (754, 34, '06946', 10, '22', 'Xã Đường Hoa', 'xaduonghoa', 'Xã', 21.493300, 107.634000, NULL, 'Đổi tên thành xã Đường Hoa, hợp nhất xã Quảng Sơn, xã Đường Hoa, 1 phần xã Quảng Long. Bỏ cấp huyện'),
  (755, 35, '06967', 10, '22', 'Xã Cái Chiên', 'xacaichien', 'Xã', 21.324000, 107.764000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (756, 36, '06970', 10, '22', 'Xã Ba Chẽ', 'xabache', 'Xã', 21.252700, 107.252000, NULL, 'Đổi loại hình, hợp nhất thị trấn Ba Chẽ, xã Thanh Sơn, xã Nam Sơn, xã Đồn Đạc, 1 phần diện tích xã Hải Lạng. Bỏ cấp huyện'),
  (757, 37, '06979', 10, '22', 'Xã Kỳ Thượng', 'xakythuong', 'Xã', 21.265900, 107.131000, NULL, 'Đổi tên thành xã Kỳ Thượng, hợp nhất xã Thanh Lâm, xã Đạp Thanh, xã Kỳ Thượng. Bỏ cấp huyện'),
  (758, 38, '06985', 10, '22', 'Xã Lương Minh', 'xaluongminh', 'Xã', 21.213400, 107.029000, NULL, 'Hợp nhất xã Lương Minh, xã Đồng Sơn. Bỏ cấp huyện'),
  (759, 39, '06994', 10, '22', 'Đặc khu Vân Đồn', 'dackhuvandon', 'Đặc khu', 21.158400, 107.473000, NULL, 'Đổi tên thành đặc khu Vân Đồn, thành lập đặc khu Vân Đồn trên cơ sở nhập toàn bộ 12 xã, thị trấn thuộc huyện đảo Vân Đồn. Bỏ cấp huyện'),
  (760, 40, '07030', 10, '22', 'Phường Hoành Bồ', 'phuonghoanhbo', 'Phường', 21.066900, 106.985000, NULL, 'Hợp nhất phường Hoành Bồ, xã Sơn Dương, xã Lê Lợi và 1 phần xã Đồng Lâm. Bỏ cấp huyện'),
  (761, 41, '07054', 10, '22', 'Xã Quảng La', 'xaquangla', 'Xã', 21.109200, 106.885000, NULL, 'Hợp nhất xã Bằng Cả, xã Dân Chủ, xã Quảng La, xã Tân Dân. Bỏ cấp huyện'),
  (762, 42, '07060', 10, '22', 'Xã Thống Nhất', 'xathongnhat', 'Xã', 21.082800, 107.125000, NULL, 'Hợp nhất xã Thống Nhất, xã Vũ Oai, Xã Hòa Bình, 1 phần xã Đồng Lâm. Bỏ cấp huyện'),
  (763, 43, '07069', 10, '22', 'Phường Mạo Khê', 'phuongmaokhe', 'Phường', 21.065000, 106.610000, NULL, 'Hợp nhất từ phường Mạo Khê, phường Xuân Sơn, phường Kim Sơn, phường Yên Thọ. Bỏ cấp huyện'),
  (764, 44, '07081', 10, '22', 'Phường Bình Khê', 'phuongbinhkhe', 'Phường', 21.129400, 106.626000, NULL, 'Hợp nhất từ phường Bình Khê, phường Tràng An, xã Tràng Lương. Bỏ cấp huyện'),
  (765, 45, '07090', 10, '22', 'Phường An Sinh', 'phuongansinh', 'Phường', 21.153300, 106.521000, NULL, 'Đổi tên thành phường An Sinh, hợp nhất xã An Sinh, xã Việt Dân, phường Bình Dương. Bỏ cấp huyện'),
  (766, 46, '07093', 10, '22', 'Phường Đông Triều', 'phuongdongtrieu', 'Phường', 21.079300, 106.493000, NULL, 'Đổi tên thành phường Đông Triều, hợp nhất phường Thủy An, xã Nguyễn Huệ, phường Hưng Đạo, phường Hồng Phong và 1 phần của phường Đức Chính. Bỏ cấp huyện'),
  (767, 47, '07114', 10, '22', 'Phường Hoàng Quế', 'phuonghoangque', 'Phường', 21.054700, 106.664000, NULL, 'Hợp nhất từ phường Yên Đức, phường Hoàng Quế, xã Hồng Thái Tây, xã Hồng Thái Đông. Bỏ cấp huyện'),
  (768, 48, '07132', 10, '22', 'Phường Quảng Yên', 'phuongquangyen', 'Phường', 20.933400, 106.817000, NULL, 'Hợp nhất phường Quảng Yên, phường Yên Giang, xã Tiền An. Bỏ cấp huyện'),
  (769, 49, '07135', 10, '22', 'Phường Đông Mai', 'phuongdongmai', 'Phường', 21.000300, 106.855000, NULL, 'Hợp nhất phường Đông Mai và phường Minh Thành. Bỏ cấp huyện'),
  (770, 50, '07147', 10, '22', 'Phường Hiệp Hòa', 'phuonghiephoa', 'Phường', 20.967600, 106.810000, NULL, 'Đổi loại hình, hợp nhất phường Cộng Hòa, xã Sông Khoai, xã Hiệp Hòa. Bỏ cấp huyện'),
  (771, 51, '07168', 10, '22', 'Phường Hà An', 'phuonghaan', 'Phường', 20.925600, 106.886000, NULL, 'Hợp nhất phường Tân An, phường Hà An, xã Hoàng Tân và 1 phần xã Liên Hòa. Bỏ cấp huyện'),
  (772, 52, '07180', 10, '22', 'Phường Liên Hòa', 'phuonglienhoa', 'Phường', 20.860100, 106.825000, NULL, 'Đổi loại hình, hợp nhất phường Phong Hải, xã Liên Vị, xã Tiền Phong, 1 phần xã Liên Hòa. Bỏ cấp huyện'),
  (773, 53, '07183', 10, '22', 'Phường Phong Cốc', 'phuongphongcoc', 'Phường', 20.897300, 106.788000, NULL, 'Hợp nhất phường Phong Cốc, phường Nam Hòa, phường Yên Hải, xã Cẩm La. Bỏ cấp huyện'),
  (774, 54, '07192', 10, '22', 'Đặc khu Cô Tô', 'dackhucoto', 'Đặc khu', 20.990200, 107.757000, NULL, 'Đổi loại hình, thành lập đặc khu Cô Tô trên cơ sở nhập thị trấn Cô Tô, xã Đồng Tiến, xã Thanh Lân. Bỏ cấp huyện')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`),
  `latitude` = VALUES(`latitude`),
  `longitude` = VALUES(`longitude`),
  `name_en` = VALUES(`name_en`),
  `note` = VALUES(`note`);

COMMIT;
