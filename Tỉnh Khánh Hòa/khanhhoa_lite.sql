-- Data (LITE) for Tỉnh Khánh Hòa (id: 24, code: 56) | 65 wards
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
  (24, '56', 'Tỉnh Khánh Hòa', 'tinhkhanhhoa')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (2177, 1, '22333', 24, '56', 'Phường Bắc Nha Trang', 'phuongbacnhatrang', 'Phường'),
  (2178, 2, '22366', 24, '56', 'Phường Nha Trang', 'phuongnhatrang', 'Phường'),
  (2179, 3, '22390', 24, '56', 'Phường Tây Nha Trang', 'phuongtaynhatrang', 'Phường'),
  (2180, 4, '22402', 24, '56', 'Phường Nam Nha Trang', 'phuongnamnhatrang', 'Phường'),
  (2181, 5, '22411', 24, '56', 'Phường Bắc Cam Ranh', 'phuongbaccamranh', 'Phường'),
  (2182, 6, '22420', 24, '56', 'Phường Cam Ranh', 'phuongcamranh', 'Phường'),
  (2183, 7, '22423', 24, '56', 'Phường Ba Ngòi', 'phuongbangoi', 'Phường'),
  (2184, 8, '22432', 24, '56', 'Phường Cam Linh', 'phuongcamlinh', 'Phường'),
  (2185, 9, '22435', 24, '56', 'Xã Cam Hiệp', 'xacamhiep', 'Xã'),
  (2186, 10, '22453', 24, '56', 'Xã Cam Lâm', 'xacamlam', 'Xã'),
  (2187, 11, '22465', 24, '56', 'Xã Cam An', 'xacaman', 'Xã'),
  (2188, 12, '22480', 24, '56', 'Xã Nam Cam Ranh', 'xanamcamranh', 'Xã'),
  (2189, 13, '22489', 24, '56', 'Xã Vạn Ninh', 'xavanninh', 'Xã'),
  (2190, 14, '22498', 24, '56', 'Xã Tu Bông', 'xatubong', 'Xã'),
  (2191, 15, '22504', 24, '56', 'Xã Đại Lãnh', 'xadailanh', 'Xã'),
  (2192, 16, '22516', 24, '56', 'Xã Vạn Thắng', 'xavanthang', 'Xã'),
  (2193, 17, '22525', 24, '56', 'Xã Vạn Hưng', 'xavanhung', 'Xã'),
  (2194, 18, '22528', 24, '56', 'Phường Ninh Hòa', 'phuongninhhoa', 'Phường'),
  (2195, 19, '22546', 24, '56', 'Xã Bắc Ninh Hòa', 'xabacninhhoa', 'Xã'),
  (2196, 20, '22552', 24, '56', 'Xã Tây Ninh Hòa', 'xatayninhhoa', 'Xã'),
  (2197, 21, '22558', 24, '56', 'Xã Hòa Trí', 'xahoatri', 'Xã'),
  (2198, 22, '22561', 24, '56', 'Phường Đông Ninh Hòa', 'phuongdongninhhoa', 'Phường'),
  (2199, 23, '22576', 24, '56', 'Xã Tân Định', 'xatandinh', 'Xã'),
  (2200, 24, '22591', 24, '56', 'Phường Hòa Thắng', 'phuonghoathang', 'Phường'),
  (2201, 25, '22597', 24, '56', 'Xã Nam Ninh Hòa', 'xanamninhhoa', 'Xã'),
  (2202, 26, '22609', 24, '56', 'Xã Khánh Vĩnh', 'xakhanhvinh', 'Xã'),
  (2203, 27, '22612', 24, '56', 'Xã Trung Khánh Vĩnh', 'xatrungkhanhvinh', 'Xã'),
  (2204, 28, '22615', 24, '56', 'Xã Bắc Khánh Vĩnh', 'xabackhanhvinh', 'Xã'),
  (2205, 29, '22624', 24, '56', 'Xã Tây Khánh Vĩnh', 'xataykhanhvinh', 'Xã'),
  (2206, 30, '22648', 24, '56', 'Xã Nam Khánh Vĩnh', 'xanamkhanhvinh', 'Xã'),
  (2207, 31, '22651', 24, '56', 'Xã Diên Khánh', 'xadienkhanh', 'Xã'),
  (2208, 32, '22657', 24, '56', 'Xã Diên Điền', 'xadiendien', 'Xã'),
  (2209, 33, '22660', 24, '56', 'Xã Diên Lâm', 'xadienlam', 'Xã'),
  (2210, 34, '22672', 24, '56', 'Xã Diên Thọ', 'xadientho', 'Xã'),
  (2211, 35, '22678', 24, '56', 'Xã Diên Lạc', 'xadienlac', 'Xã'),
  (2212, 36, '22702', 24, '56', 'Xã Suối Hiệp', 'xasuoihiep', 'Xã'),
  (2213, 37, '22708', 24, '56', 'Xã Suối Dầu', 'xasuoidau', 'Xã'),
  (2214, 38, '22714', 24, '56', 'Xã Khánh Sơn', 'xakhanhson', 'Xã'),
  (2215, 39, '22720', 24, '56', 'Xã Tây Khánh Sơn', 'xataykhanhson', 'Xã'),
  (2216, 40, '22732', 24, '56', 'Xã Đông Khánh Sơn', 'xadongkhanhson', 'Xã'),
  (2217, 41, '22736', 24, '56', 'Đặc khu Trường Sa', 'dackhutruongsa', 'Đặc khu'),
  (2218, 42, '22738', 24, '56', 'Phường Đô Vinh', 'phuongdovinh', 'Phường'),
  (2219, 43, '22741', 24, '56', 'Phường Bảo An', 'phuongbaoan', 'Phường'),
  (2220, 44, '22759', 24, '56', 'Phường Phan Rang', 'phuongphanrang', 'Phường'),
  (2221, 45, '22780', 24, '56', 'Phường Đông Hải', 'phuongdonghai', 'Phường'),
  (2222, 46, '22786', 24, '56', 'Xã Bác Ái Tây', 'xabacaitay', 'Xã'),
  (2223, 47, '22795', 24, '56', 'Xã Bác Ái', 'xabacai', 'Xã'),
  (2224, 48, '22801', 24, '56', 'Xã Bác Ái Đông', 'xabacaidong', 'Xã'),
  (2225, 49, '22810', 24, '56', 'Xã Ninh Sơn', 'xaninhson', 'Xã'),
  (2226, 50, '22813', 24, '56', 'Xã Lâm Sơn', 'xalamson', 'Xã'),
  (2227, 51, '22822', 24, '56', 'Xã Mỹ Sơn', 'xamyson', 'Xã'),
  (2228, 52, '22828', 24, '56', 'Xã Anh Dũng', 'xaanhdung', 'Xã'),
  (2229, 53, '22834', 24, '56', 'Phường Ninh Chử', 'phuongninhchu', 'Phường'),
  (2230, 54, '22840', 24, '56', 'Xã Công Hải', 'xaconghai', 'Xã'),
  (2231, 55, '22846', 24, '56', 'Xã Vĩnh Hải', 'xavinhhai', 'Xã'),
  (2232, 56, '22849', 24, '56', 'Xã Thuận Bắc', 'xathuanbac', 'Xã'),
  (2233, 57, '22852', 24, '56', 'Xã Ninh Hải', 'xaninhhai', 'Xã'),
  (2234, 58, '22861', 24, '56', 'Xã Xuân Hải', 'xaxuanhai', 'Xã'),
  (2235, 59, '22870', 24, '56', 'Xã Ninh Phước', 'xaninhphuoc', 'Xã'),
  (2236, 60, '22873', 24, '56', 'Xã Phước Hậu', 'xaphuochau', 'Xã'),
  (2237, 61, '22888', 24, '56', 'Xã Phước Dinh', 'xaphuocdinh', 'Xã'),
  (2238, 62, '22891', 24, '56', 'Xã Phước Hữu', 'xaphuochuu', 'Xã'),
  (2239, 63, '22897', 24, '56', 'Xã Thuận Nam', 'xathuannam', 'Xã'),
  (2240, 64, '22900', 24, '56', 'Xã Phước Hà', 'xaphuocha', 'Xã'),
  (2241, 65, '22909', 24, '56', 'Xã Cà Ná', 'xacana', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
