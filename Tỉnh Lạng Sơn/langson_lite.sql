-- Data (LITE) for Tỉnh Lạng Sơn (id: 9, code: 20) | 65 wards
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
  (9, '20', 'Tỉnh Lạng Sơn', 'tinhlangson')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (656, 1, '05977', 9, '20', 'Phường Đông Kinh', 'phuongdongkinh', 'Phường'),
  (657, 2, '05983', 9, '20', 'Phường Lương Văn Tri', 'phuongluongvantri', 'Phường'),
  (658, 3, '05986', 9, '20', 'Phường Tam Thanh', 'phuongtamthanh', 'Phường'),
  (659, 4, '06001', 9, '20', 'Xã Đoàn Kết', 'xadoanket', 'Xã'),
  (660, 5, '06004', 9, '20', 'Xã Quốc Khánh', 'xaquockhanh', 'Xã'),
  (661, 6, '06019', 9, '20', 'Xã Tân Tiến', 'xatantien', 'Xã'),
  (662, 7, '06037', 9, '20', 'Xã Kháng Chiến', 'xakhangchien', 'Xã'),
  (663, 8, '06040', 9, '20', 'Xã Thất Khê', 'xathatkhe', 'Xã'),
  (664, 9, '06046', 9, '20', 'Xã Tràng Định', 'xatrangdinh', 'Xã'),
  (665, 10, '06058', 9, '20', 'Xã Quốc Việt', 'xaquocviet', 'Xã'),
  (666, 11, '06073', 9, '20', 'Xã Hoa Thám', 'xahoatham', 'Xã'),
  (667, 12, '06076', 9, '20', 'Xã Quý Hòa', 'xaquyhoa', 'Xã'),
  (668, 13, '06079', 9, '20', 'Xã Hồng Phong', 'xahongphong', 'Xã'),
  (669, 14, '06085', 9, '20', 'Xã Thiện Hòa', 'xathienhoa', 'Xã'),
  (670, 15, '06091', 9, '20', 'Xã Thiện Thuật', 'xathienthuat', 'Xã'),
  (671, 16, '06103', 9, '20', 'Xã Thiện Long', 'xathienlong', 'Xã'),
  (672, 17, '06112', 9, '20', 'Xã Bình Gia', 'xabinhgia', 'Xã'),
  (673, 18, '06115', 9, '20', 'Xã Tân Văn', 'xatanvan', 'Xã'),
  (674, 19, '06124', 9, '20', 'Xã Na Sầm', 'xanasam', 'Xã'),
  (675, 20, '06148', 9, '20', 'Xã Thụy Hùng', 'xathuyhung', 'Xã'),
  (676, 21, '06151', 9, '20', 'Xã Hội Hoan', 'xahoihoan', 'Xã'),
  (677, 22, '06154', 9, '20', 'Xã Văn Lãng', 'xavanlang', 'Xã'),
  (678, 23, '06172', 9, '20', 'Xã Hoàng Văn Thụ', 'xahoangvanthu', 'Xã'),
  (679, 24, '06184', 9, '20', 'Xã Đồng Đăng', 'xadongdang', 'Xã'),
  (680, 25, '06187', 9, '20', 'Phường Kỳ Lừa', 'phuongkylua', 'Phường'),
  (681, 26, '06196', 9, '20', 'Xã Ba Sơn', 'xabason', 'Xã'),
  (682, 27, '06211', 9, '20', 'Xã Cao Lộc', 'xacaoloc', 'Xã'),
  (683, 28, '06220', 9, '20', 'Xã Công Sơn', 'xacongson', 'Xã'),
  (684, 29, '06253', 9, '20', 'Xã Văn Quan', 'xavanquan', 'Xã'),
  (685, 30, '06280', 9, '20', 'Xã Điềm He', 'xadiemhe', 'Xã'),
  (686, 31, '06286', 9, '20', 'Xã Khánh Khê', 'xakhanhkhe', 'Xã'),
  (687, 32, '06298', 9, '20', 'Xã Yên Phúc', 'xayenphuc', 'Xã'),
  (688, 33, '06313', 9, '20', 'Xã Tri Lễ', 'xatrile', 'Xã'),
  (689, 34, '06316', 9, '20', 'Xã Tân Đoàn', 'xatandoan', 'Xã'),
  (690, 35, '06325', 9, '20', 'xã Bắc Sơn', 'xabacson', 'Xã'),
  (691, 36, '06337', 9, '20', 'Xã Tân Tri', 'xatantri', 'Xã'),
  (692, 37, '06349', 9, '20', 'Xã Hưng Vũ', 'xahungvu', 'Xã'),
  (693, 38, '06364', 9, '20', 'Xã Vũ Lễ', 'xavule', 'Xã'),
  (694, 39, '06367', 9, '20', 'Xã Vũ Lăng', 'xavulang', 'Xã'),
  (695, 40, '06376', 9, '20', 'Xã Nhất Hòa', 'xanhathoa', 'Xã'),
  (696, 41, '06385', 9, '20', 'Xã Hữu Lũng', 'xahuulung', 'Xã'),
  (697, 42, '06391', 9, '20', 'Xã Yên Bình', 'xayenbinh', 'Xã'),
  (698, 43, '06400', 9, '20', 'Xã Hữu Liên', 'xahuulien', 'Xã'),
  (699, 44, '06415', 9, '20', 'Xã Vân Nham', 'xavannham', 'Xã'),
  (700, 45, '06427', 9, '20', 'Xã Cai Kinh', 'xacaikinh', 'Xã'),
  (701, 46, '06436', 9, '20', 'Xã Thiện Tân', 'xathientan', 'Xã'),
  (702, 47, '06445', 9, '20', 'Xã Tân Thành', 'xatanthanh', 'Xã'),
  (703, 48, '06457', 9, '20', 'Xã Tuấn Sơn', 'xatuanson', 'Xã'),
  (704, 49, '06463', 9, '20', 'Xã Chi Lăng', 'xachilang', 'Xã'),
  (705, 50, '06475', 9, '20', 'Xã Bằng Mạc', 'xabangmac', 'Xã'),
  (706, 51, '06481', 9, '20', 'Xã Chiến Thắng', 'xachienthang', 'Xã'),
  (707, 52, '06496', 9, '20', 'Xã Nhân Lý', 'xanhanly', 'Xã'),
  (708, 53, '06505', 9, '20', 'Xã Vạn Linh', 'xavanlinh', 'Xã'),
  (709, 54, '06517', 9, '20', 'Xã Quan Sơn', 'xaquanson', 'Xã'),
  (710, 55, '06526', 9, '20', 'Xã Na Dương', 'xanaduong', 'Xã'),
  (711, 56, '06529', 9, '20', 'Xã Lộc Bình', 'xalocbinh', 'Xã'),
  (712, 57, '06541', 9, '20', 'Xã Mẫu Sơn', 'xamauson', 'Xã'),
  (713, 58, '06565', 9, '20', 'Xã Khuất Xá', 'xakhuatxa', 'Xã'),
  (714, 59, '06577', 9, '20', 'Xã Thống Nhất', 'xathongnhat', 'Xã'),
  (715, 60, '06601', 9, '20', 'Xã Lợi Bác', 'xaloibac', 'Xã'),
  (716, 61, '06607', 9, '20', 'Xã Xuân Dương', 'xaxuanduong', 'Xã'),
  (717, 62, '06613', 9, '20', 'Xã Đình Lập', 'xadinhlap', 'Xã'),
  (718, 63, '06616', 9, '20', 'Xã Thái Bình', 'xathaibinh', 'Xã'),
  (719, 64, '06625', 9, '20', 'Xã Kiên Mộc', 'xakienmoc', 'Xã'),
  (720, 65, '06637', 9, '20', 'Xã Châu Sơn', 'xachauson', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
