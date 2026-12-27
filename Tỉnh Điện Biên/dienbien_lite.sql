-- Data (LITE) for Tỉnh Điện Biên (id: 4, code: 11) | 45 wards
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
  (4, '11', 'Tỉnh Điện Biên', 'tinhdienbien')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (307, 1, '03127', 4, '11', 'Phường Điện Biên Phủ', 'phuongdienbienphu', 'Phường'),
  (308, 2, '03151', 4, '11', 'Phường Mường Lay', 'phuongmuonglay', 'Phường'),
  (309, 3, '03158', 4, '11', 'Xã Sín Thầu', 'xasinthau', 'Xã'),
  (310, 4, '03160', 4, '11', 'Xã Mường Nhé', 'xamuongnhe', 'Xã'),
  (311, 5, '03162', 4, '11', 'Xã Nậm Kè', 'xanamke', 'Xã'),
  (312, 6, '03163', 4, '11', 'Xã Mường Toong', 'xamuongtoong', 'Xã'),
  (313, 7, '03164', 4, '11', 'Xã Quảng Lâm', 'xaquanglam', 'Xã'),
  (314, 8, '03166', 4, '11', 'Xã Mường Chà', 'xamuongcha', 'Xã'),
  (315, 9, '03169', 4, '11', 'Xã Nà Hỳ', 'xanahy', 'Xã'),
  (316, 10, '03172', 4, '11', 'Xã Na Sang', 'xanasang', 'Xã'),
  (317, 11, '03175', 4, '11', 'Xã Chà Tở', 'xachato', 'Xã'),
  (318, 12, '03176', 4, '11', 'Xã Nà Bủng', 'xanabung', 'Xã'),
  (319, 13, '03181', 4, '11', 'Xã Mường Tùng', 'xamuongtung', 'Xã'),
  (320, 14, '03193', 4, '11', 'Xã Pa Ham', 'xapaham', 'Xã'),
  (321, 15, '03194', 4, '11', 'Xã Nậm Nèn', 'xanamnen', 'Xã'),
  (322, 16, '03199', 4, '11', 'Xã Si Pa Phìn', 'xasipaphin', 'Xã'),
  (323, 17, '03202', 4, '11', 'Xã Mường Pồn', 'xamuongpon', 'Xã'),
  (324, 18, '03203', 4, '11', 'Xã Na Son', 'xanason', 'Xã'),
  (325, 19, '03208', 4, '11', 'Xã Xa Dung', 'xaxadung', 'Xã'),
  (326, 20, '03214', 4, '11', 'Xã Mường Luân', 'xamuongluan', 'Xã'),
  (327, 21, '03217', 4, '11', 'Xã Tủa Chùa', 'xatuachua', 'Xã'),
  (328, 22, '03220', 4, '11', 'Xã Tủa Thàng', 'xatuathang', 'Xã'),
  (329, 23, '03226', 4, '11', 'Xã Sín Chải', 'xasinchai', 'Xã'),
  (330, 24, '03241', 4, '11', 'Xã Sính Phình', 'xasinhphinh', 'Xã'),
  (331, 25, '03244', 4, '11', 'Xã Sáng Nhè', 'xasangnhe', 'Xã'),
  (332, 26, '03253', 4, '11', 'Xã Tuần Giáo', 'xatuangiao', 'Xã'),
  (333, 27, '03256', 4, '11', 'Xã Mường Ảng', 'xamuongang', 'Xã'),
  (334, 28, '03260', 4, '11', 'Xã Pú Nhung', 'xapunhung', 'Xã'),
  (335, 29, '03268', 4, '11', 'Xã Mường Mùn', 'xamuongmun', 'Xã'),
  (336, 30, '03283', 4, '11', 'Xã Chiềng Sinh', 'xachiengsinh', 'Xã'),
  (337, 31, '03295', 4, '11', 'Xã Quài Tở', 'xaquaito', 'Xã'),
  (338, 32, '03301', 4, '11', 'Xã Búng Lao', 'xabunglao', 'Xã'),
  (339, 33, '03313', 4, '11', 'Xã Mường Lạn', 'xamuonglan', 'Xã'),
  (340, 34, '03316', 4, '11', 'Xã Nà Tấu', 'xanatau', 'Xã'),
  (341, 35, '03325', 4, '11', 'Xã Mường Phăng', 'xamuongphang', 'Xã'),
  (342, 36, '03328', 4, '11', 'Xã Thanh Nưa', 'xathanhnua', 'Xã'),
  (343, 37, '03334', 4, '11', 'Phường Mường Thanh', 'phuongmuongthanh', 'Phường'),
  (344, 38, '03349', 4, '11', 'Xã Thanh Yên', 'xathanhyen', 'Xã'),
  (345, 39, '03352', 4, '11', 'Xã Thanh An', 'xathanhan', 'Xã'),
  (346, 40, '03356', 4, '11', 'Xã Sam Mứn', 'xasammun', 'Xã'),
  (347, 41, '03358', 4, '11', 'Xã Núa Ngam', 'xanuangam', 'Xã'),
  (348, 42, '03368', 4, '11', 'Xã Mường Nhà', 'xamuongnha', 'Xã'),
  (349, 43, '03370', 4, '11', 'Xã Pu Nhi', 'xapunhi', 'Xã'),
  (350, 44, '03382', 4, '11', 'Xã Phình Giàng', 'xaphinhgiang', 'Xã'),
  (351, 45, '03385', 4, '11', 'Xã Tìa Dình', 'xatiadinh', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
