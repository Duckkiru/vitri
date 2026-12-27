-- Data (LITE) for Tỉnh Lai Châu (id: 5, code: 12) | 38 wards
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
  (5, '12', 'Tỉnh Lai Châu', 'tinhlaichau')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (352, 1, '03388', 5, '12', 'Phường Đoàn Kết', 'phuongdoanket', 'Phường'),
  (353, 2, '03390', 5, '12', 'Xã Bình Lư', 'xabinhlu', 'Xã'),
  (354, 3, '03394', 5, '12', 'Xã Sin Suối Hồ', 'xasinsuoiho', 'Xã'),
  (355, 4, '03405', 5, '12', 'Xã Tả Lèng', 'xataleng', 'Xã'),
  (356, 5, '03408', 5, '12', 'Phường Tân Phong', 'phuongtanphong', 'Phường'),
  (357, 6, '03424', 5, '12', 'Xã Bản Bo', 'xabanbo', 'Xã'),
  (358, 7, '03430', 5, '12', 'Xã Khun Há', 'xakhunha', 'Xã'),
  (359, 8, '03433', 5, '12', 'Xã Bum Tở', 'xabumto', 'Xã'),
  (360, 9, '03434', 5, '12', 'Xã Nậm Hàng', 'xanamhang', 'Xã'),
  (361, 10, '03439', 5, '12', 'Xã Thu Lũm', 'xathulum', 'Xã'),
  (362, 11, '03442', 5, '12', 'Xã Pa Ủ', 'xapau', 'Xã'),
  (363, 12, '03445', 5, '12', 'Xã Mường Tè', 'xamuongte', 'Xã'),
  (364, 13, '03451', 5, '12', 'Xã Mù Cả', 'xamuca', 'Xã'),
  (365, 14, '03460', 5, '12', 'Xã Hua Bum', 'xahuabum', 'Xã'),
  (366, 15, '03463', 5, '12', 'Xã Tà Tổng', 'xatatong', 'Xã'),
  (367, 16, '03466', 5, '12', 'Xã Bum Nưa', 'xabumnua', 'Xã'),
  (368, 17, '03472', 5, '12', 'Xã Mường Mô', 'xamuongmo', 'Xã'),
  (369, 18, '03478', 5, '12', 'Xã Sìn Hồ', 'xasinho', 'Xã'),
  (370, 19, '03487', 5, '12', 'Xã Lê Lợi', 'xaleloi', 'Xã'),
  (371, 20, '03503', 5, '12', 'Xã Pa Tần', 'xapatan', 'Xã'),
  (372, 21, '03508', 5, '12', 'Xã Hồng Thu', 'xahongthu', 'Xã'),
  (373, 22, '03517', 5, '12', 'Xã Nậm Tăm', 'xanamtam', 'Xã'),
  (374, 23, '03529', 5, '12', 'Xã Tủa Sín Chải', 'xatuasinchai', 'Xã'),
  (375, 24, '03532', 5, '12', 'Xã Pu Sam Cáp', 'xapusamcap', 'Xã'),
  (376, 25, '03538', 5, '12', 'Xã Nậm Mạ', 'xanamma', 'Xã'),
  (377, 26, '03544', 5, '12', 'Xã Nậm Cuổi', 'xanamcuoi', 'Xã'),
  (378, 27, '03549', 5, '12', 'Xã Phong Thổ', 'xaphongtho', 'Xã'),
  (379, 28, '03562', 5, '12', 'Xã Sì Lở Lầu', 'xasilolau', 'Xã'),
  (380, 29, '03571', 5, '12', 'Xã Dào San', 'xadaosan', 'Xã'),
  (381, 30, '03583', 5, '12', 'Xã Khổng Lào', 'xakhonglao', 'Xã'),
  (382, 31, '03595', 5, '12', 'Xã Than Uyên', 'xathanuyen', 'Xã'),
  (383, 32, '03598', 5, '12', 'Xã Tân Uyên', 'xatanuyen', 'Xã'),
  (384, 33, '03601', 5, '12', 'Xã Mường Khoa', 'xamuongkhoa', 'Xã'),
  (385, 34, '03613', 5, '12', 'Xã Nậm Sỏ', 'xanamso', 'Xã'),
  (386, 35, '03616', 5, '12', 'Xã Pắc Ta', 'xapacta', 'Xã'),
  (387, 36, '03618', 5, '12', 'Xã Mường Than', 'xamuongthan', 'Xã'),
  (388, 37, '03637', 5, '12', 'Xã Mường Kim', 'xamuongkim', 'Xã'),
  (389, 38, '03640', 5, '12', 'Xã Khoen On', 'xakhoenon', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
