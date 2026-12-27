-- Data (LITE) for Tỉnh Sơn La (id: 6, code: 14) | 75 wards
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
  (6, '14', 'Tỉnh Sơn La', 'tinhsonla')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (390, 1, '03646', 6, '14', 'Phường Tô Hiệu', 'phuongtohieu', 'Phường'),
  (391, 2, '03664', 6, '14', 'Phường Chiềng An', 'phuongchiengan', 'Phường'),
  (392, 3, '03670', 6, '14', 'Phường Chiềng Cơi', 'phuongchiengcoi', 'Phường'),
  (393, 4, '03679', 6, '14', 'Phường Chiềng Sinh', 'phuongchiengsinh', 'Phường'),
  (394, 5, '03688', 6, '14', 'Xã Mường Chiên', 'xamuongchien', 'Xã'),
  (395, 6, '03694', 6, '14', 'Xã Mường Giôn', 'xamuonggion', 'Xã'),
  (396, 7, '03703', 6, '14', 'Xã Quỳnh Nhai', 'xaquynhnhai', 'Xã'),
  (397, 8, '03712', 6, '14', 'Xã Mường Sại', 'xamuongsai', 'Xã'),
  (398, 9, '03721', 6, '14', 'Xã Thuận Châu', 'xathuanchau', 'Xã'),
  (399, 10, '03724', 6, '14', 'Xã Bình Thuận', 'xabinhthuan', 'Xã'),
  (400, 11, '03727', 6, '14', 'Xã Mường É', 'xamuonge', 'Xã'),
  (401, 12, '03754', 6, '14', 'Xã Chiềng La', 'xachiengla', 'Xã'),
  (402, 13, '03757', 6, '14', 'Xã Mường Khiêng', 'xamuongkhieng', 'Xã'),
  (403, 14, '03760', 6, '14', 'Xã Mường Bám', 'xamuongbam', 'Xã'),
  (404, 15, '03763', 6, '14', 'Xã Long Hẹ', 'xalonghe', 'Xã'),
  (405, 16, '03781', 6, '14', 'Xã Co Mạ', 'xacoma', 'Xã'),
  (406, 17, '03784', 6, '14', 'Xã Nậm Lầu', 'xanamlau', 'Xã'),
  (407, 18, '03799', 6, '14', 'Xã Muổi Nọi', 'xamuoinoi', 'Xã'),
  (408, 19, '03808', 6, '14', 'Xã Mường La', 'xamuongla', 'Xã'),
  (409, 20, '03814', 6, '14', 'Xã Chiềng Lao', 'xachienglao', 'Xã'),
  (410, 21, '03820', 6, '14', 'Xã Ngọc Chiến', 'xangocchien', 'Xã'),
  (411, 22, '03847', 6, '14', 'Xã Mường Bú', 'xamuongbu', 'Xã'),
  (412, 23, '03850', 6, '14', 'Xã Chiềng Hoa', 'xachienghoa', 'Xã'),
  (413, 24, '03856', 6, '14', 'Xã Bắc Yên', 'xabacyen', 'Xã'),
  (414, 25, '03862', 6, '14', 'Xã Xím Vàng', 'xaximvang', 'Xã'),
  (415, 26, '03868', 6, '14', 'Xã Tà Xùa', 'xataxua', 'Xã'),
  (416, 27, '03871', 6, '14', 'Xã Pắc Ngà', 'xapacnga', 'Xã'),
  (417, 28, '03880', 6, '14', 'Xã Tạ Khoa', 'xatakhoa', 'Xã'),
  (418, 29, '03892', 6, '14', 'Xã Chiềng Sại', 'xachiengsai', 'Xã'),
  (419, 30, '03901', 6, '14', 'Xã Suối Tọ', 'xasuoito', 'Xã'),
  (420, 31, '03907', 6, '14', 'Xã Mường Cơi', 'xamuongcoi', 'Xã'),
  (421, 32, '03910', 6, '14', 'Xã Phù Yên', 'xaphuyen', 'Xã'),
  (422, 33, '03922', 6, '14', 'Xã Gia Phù', 'xagiaphu', 'Xã'),
  (423, 34, '03943', 6, '14', 'Xã Mường Bang', 'xamuongbang', 'Xã'),
  (424, 35, '03958', 6, '14', 'Xã Tường Hạ', 'xatuongha', 'Xã'),
  (425, 36, '03961', 6, '14', 'Xã Kim Bon', 'xakimbon', 'Xã'),
  (426, 37, '03970', 6, '14', 'Xã Tân Phong', 'xatanphong', 'Xã'),
  (427, 38, '03979', 6, '14', 'Phường Mộc Sơn', 'phuongmocson', 'Phường'),
  (428, 39, '03980', 6, '14', 'Phường Mộc Châu', 'phuongmocchau', 'Phường'),
  (429, 40, '03982', 6, '14', 'Phường Thảo Nguyên', 'phuongthaonguyen', 'Phường'),
  (430, 41, '03985', 6, '14', 'Xã Chiềng Sơn', 'xachiengson', 'Xã'),
  (431, 42, '03997', 6, '14', 'Xã Tân Yên', 'xatanyen', 'Xã'),
  (432, 43, '04000', 6, '14', 'Xã Đoàn Kết', 'xadoanket', 'Xã'),
  (433, 44, '04006', 6, '14', 'Xã Song Khủa', 'xasongkhua', 'Xã'),
  (434, 45, '04018', 6, '14', 'Xã Tô Múa', 'xatomua', 'Xã'),
  (435, 46, '04033', 6, '14', 'Phường Vân Sơn', 'phuongvanson', 'Phường'),
  (436, 47, '04045', 6, '14', 'Xã Lóng Sập', 'xalongsap', 'Xã'),
  (437, 48, '04048', 6, '14', 'Xã Vân Hồ', 'xavanho', 'Xã'),
  (438, 49, '04057', 6, '14', 'Xã Xuân Nha', 'xaxuannha', 'Xã'),
  (439, 50, '04075', 6, '14', 'Xã Yên Châu', 'xayenchau', 'Xã'),
  (440, 51, '04078', 6, '14', 'Xã Chiềng Hặc', 'xachienghac', 'Xã'),
  (441, 52, '04087', 6, '14', 'Xã Yên Sơn', 'xayenson', 'Xã'),
  (442, 53, '04096', 6, '14', 'Xã Lóng Phiêng', 'xalongphieng', 'Xã'),
  (443, 54, '04099', 6, '14', 'Xã Phiêng Khoài', 'xaphiengkhoai', 'Xã'),
  (444, 55, '04105', 6, '14', 'Xã Mai Sơn', 'xamaison', 'Xã'),
  (445, 56, '04108', 6, '14', 'Xã Chiềng Sung', 'xachiengsung', 'Xã'),
  (446, 57, '04117', 6, '14', 'Xã Mường Chanh', 'xamuongchanh', 'Xã'),
  (447, 58, '04123', 6, '14', 'Xã Chiềng Mung', 'xachiengmung', 'Xã'),
  (448, 59, '04132', 6, '14', 'Xã Chiềng Mai', 'xachiengmai', 'Xã'),
  (449, 60, '04136', 6, '14', 'Xã Tà Hộc', 'xatahoc', 'Xã'),
  (450, 61, '04144', 6, '14', 'Xã Phiêng Cằm', 'xaphiengcam', 'Xã'),
  (451, 62, '04159', 6, '14', 'Xã Phiêng Pằn', 'xaphiengpan', 'Xã'),
  (452, 63, '04168', 6, '14', 'Xã Sông Mã', 'xasongma', 'Xã'),
  (453, 64, '04171', 6, '14', 'Xã Bó Sinh', 'xabosinh', 'Xã'),
  (454, 65, '04183', 6, '14', 'Xã Mường Lầm', 'xamuonglam', 'Xã'),
  (455, 66, '04186', 6, '14', 'Xã Nậm Ty', 'xanamty', 'Xã'),
  (456, 67, '04195', 6, '14', 'Xã Chiềng Sơ', 'xachiengso', 'Xã'),
  (457, 68, '04204', 6, '14', 'Xã Chiềng Khoong', 'xachiengkhoong', 'Xã'),
  (458, 69, '04210', 6, '14', 'Xã Huổi Một', 'xahuoimot', 'Xã'),
  (459, 70, '04219', 6, '14', 'Xã Mường Hung', 'xamuonghung', 'Xã'),
  (460, 71, '04222', 6, '14', 'Xã Chiềng Khương', 'xachiengkhuong', 'Xã'),
  (461, 72, '04228', 6, '14', 'Xã Púng Bánh', 'xapungbanh', 'Xã'),
  (462, 73, '04231', 6, '14', 'Xã Sốp Cộp', 'xasopcop', 'Xã'),
  (463, 74, '04240', 6, '14', 'Xã Mường Lèo', 'xamuongleo', 'Xã'),
  (464, 75, '04246', 6, '14', 'Xã Mường Lạn', 'xamuonglan', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
