-- Data (LITE) for Tỉnh Hà Tĩnh (id: 18, code: 42) | 69 wards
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
  (18, '42', 'Tỉnh Hà Tĩnh', 'tinhhatinh')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (1665, 1, '18073', 18, '42', 'Phường Thành Sen', 'phuongthanhsen', 'Phường'),
  (1666, 2, '18100', 18, '42', 'Phường Trần Phú', 'phuongtranphu', 'Phường'),
  (1667, 3, '18115', 18, '42', 'Phường Bắc Hồng Lĩnh', 'phuongbachonglinh', 'Phường'),
  (1668, 4, '18118', 18, '42', 'Phường Nam Hồng Lĩnh', 'phuongnamhonglinh', 'Phường'),
  (1669, 5, '18133', 18, '42', 'Xã Hương Sơn', 'xahuongson', 'Xã'),
  (1670, 6, '18160', 18, '42', 'Xã Sơn Hồng', 'xasonhong', 'Xã'),
  (1671, 7, '18163', 18, '42', 'Xã Sơn Tiến', 'xasontien', 'Xã'),
  (1672, 8, '18172', 18, '42', 'Xã Sơn Tây', 'xasontay', 'Xã'),
  (1673, 9, '18184', 18, '42', 'Xã Sơn Giang', 'xasongiang', 'Xã'),
  (1674, 10, '18196', 18, '42', 'Xã Sơn Kim 1', 'xasonkim1', 'Xã'),
  (1675, 11, '18199', 18, '42', 'Xã Sơn Kim 2', 'xasonkim2', 'Xã'),
  (1676, 12, '18202', 18, '42', 'Xã Tứ Mỹ', 'xatumy', 'Xã'),
  (1677, 13, '18223', 18, '42', 'Xã Kim Hoa', 'xakimhoa', 'Xã'),
  (1678, 14, '18229', 18, '42', 'Xã Đức Thọ', 'xaductho', 'Xã'),
  (1679, 15, '18244', 18, '42', 'Xã Đức Minh', 'xaducminh', 'Xã'),
  (1680, 16, '18262', 18, '42', 'Xã Đức Quang', 'xaducquang', 'Xã'),
  (1681, 17, '18277', 18, '42', 'Xã Đức Thịnh', 'xaducthinh', 'Xã'),
  (1682, 18, '18304', 18, '42', 'Xã Đức Đồng', 'xaducdong', 'Xã'),
  (1683, 19, '18313', 18, '42', 'Xã Vũ Quang', 'xavuquang', 'Xã'),
  (1684, 20, '18322', 18, '42', 'Xã Mai Hoa', 'xamaihoa', 'Xã'),
  (1685, 21, '18328', 18, '42', 'Xã Thượng Đức', 'xathuongduc', 'Xã'),
  (1686, 22, '18352', 18, '42', 'Xã Nghi Xuân', 'xanghixuan', 'Xã'),
  (1687, 23, '18364', 18, '42', 'Xã Đan Hải', 'xadanhai', 'Xã'),
  (1688, 24, '18373', 18, '42', 'Xã Tiên Điền', 'xatiendien', 'Xã'),
  (1689, 25, '18394', 18, '42', 'Xã Cổ Đạm', 'xacodam', 'Xã'),
  (1690, 26, '18406', 18, '42', 'Xã Can Lộc', 'xacanloc', 'Xã'),
  (1691, 27, '18409', 18, '42', 'Xã Hồng Lộc', 'xahongloc', 'Xã'),
  (1692, 28, '18418', 18, '42', 'Xã Tùng Lộc', 'xatungloc', 'Xã'),
  (1693, 29, '18436', 18, '42', 'Xã Trường Lưu', 'xatruongluu', 'Xã'),
  (1694, 30, '18466', 18, '42', 'Xã Gia Hanh', 'xagiahanh', 'Xã'),
  (1695, 31, '18481', 18, '42', 'Xã Xuân Lộc', 'xaxuanloc', 'Xã'),
  (1696, 32, '18484', 18, '42', 'Xã Đồng Lộc', 'xadongloc', 'Xã'),
  (1697, 33, '18496', 18, '42', 'Xã Hương Khê', 'xahuongkhe', 'Xã'),
  (1698, 34, '18502', 18, '42', 'Xã Hà Linh', 'xahalinh', 'Xã'),
  (1699, 35, '18523', 18, '42', 'Xã Hương Bình', 'xahuongbinh', 'Xã'),
  (1700, 36, '18532', 18, '42', 'Xã Hương Phố', 'xahuongpho', 'Xã'),
  (1701, 37, '18544', 18, '42', 'Xã Hương Xuân', 'xahuongxuan', 'Xã'),
  (1702, 38, '18547', 18, '42', 'Xã Phúc Trạch', 'xaphuctrach', 'Xã'),
  (1703, 39, '18550', 18, '42', 'Xã Hương Đô', 'xahuongdo', 'Xã'),
  (1704, 40, '18562', 18, '42', 'Xã Thạch Hà', 'xathachha', 'Xã'),
  (1705, 41, '18568', 18, '42', 'Xã Lộc Hà', 'xalocha', 'Xã'),
  (1706, 42, '18583', 18, '42', 'Xã Mai Phụ', 'xamaiphu', 'Xã'),
  (1707, 43, '18586', 18, '42', 'Xã Đông Kinh', 'xadongkinh', 'Xã'),
  (1708, 44, '18601', 18, '42', 'Xã Việt Xuyên', 'xavietxuyen', 'Xã'),
  (1709, 45, '18604', 18, '42', 'Xã Thạch Khê', 'xathachkhe', 'Xã'),
  (1710, 46, '18619', 18, '42', 'Xã Đồng Tiến', 'xadongtien', 'Xã'),
  (1711, 47, '18628', 18, '42', 'Xã Thạch Lạc', 'xathachlac', 'Xã'),
  (1712, 48, '18634', 18, '42', 'Xã Toàn Lưu', 'xatoanluu', 'Xã'),
  (1713, 49, '18652', 18, '42', 'Phường Hà Huy Tập', 'phuonghahuytap', 'Phường'),
  (1714, 50, '18667', 18, '42', 'Xã Thạch Xuân', 'xathachxuan', 'Xã'),
  (1715, 51, '18673', 18, '42', 'Xã Cẩm Xuyên', 'xacamxuyen', 'Xã'),
  (1716, 52, '18676', 18, '42', 'Xã Thiên Cầm', 'xathiencam', 'Xã'),
  (1717, 53, '18682', 18, '42', 'Xã Yên Hòa', 'xayenhoa', 'Xã'),
  (1718, 54, '18685', 18, '42', 'Xã Cẩm Bình', 'xacambinh', 'Xã'),
  (1719, 55, '18736', 18, '42', 'Xã Cẩm Hưng', 'xacamhung', 'Xã'),
  (1720, 56, '18739', 18, '42', 'Xã Cẩm Duệ', 'xacamdue', 'Xã'),
  (1721, 57, '18742', 18, '42', 'Xã Cẩm Trung', 'xacamtrung', 'Xã'),
  (1722, 58, '18748', 18, '42', 'Xã Cẩm Lạc', 'xacamlac', 'Xã'),
  (1723, 59, '18754', 18, '42', 'Phường Sông Trí', 'phuongsongtri', 'Phường'),
  (1724, 60, '18766', 18, '42', 'Xã Kỳ Xuân', 'xakyxuan', 'Xã'),
  (1725, 61, '18775', 18, '42', 'Xã Kỳ Anh', 'xakyanh', 'Xã'),
  (1726, 62, '18781', 18, '42', 'Phường Hải Ninh', 'phuonghaininh', 'Phường'),
  (1727, 63, '18787', 18, '42', 'Xã Kỳ Văn', 'xakyvan', 'Xã'),
  (1728, 64, '18790', 18, '42', 'Xã Kỳ Khang', 'xakykhang', 'Xã'),
  (1729, 65, '18814', 18, '42', 'Xã Kỳ Hoa', 'xakyhoa', 'Xã'),
  (1730, 66, '18823', 18, '42', 'Phường Vũng Áng', 'phuongvungang', 'Phường'),
  (1731, 67, '18832', 18, '42', 'Phường Hoành Sơn', 'phuonghoanhson', 'Phường'),
  (1732, 68, '18838', 18, '42', 'Xã Kỳ Lạc', 'xakylac', 'Xã'),
  (1733, 69, '18844', 18, '42', 'Xã Kỳ Thượng', 'xakythuong', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
