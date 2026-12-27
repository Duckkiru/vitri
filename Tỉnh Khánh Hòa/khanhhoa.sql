-- Data for Tỉnh Khánh Hòa (id: 24, code: 56) | 65 wards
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
  (24, '56', 'Tỉnh Khánh Hòa', 'tinhkhanhhoa')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (2177, 1, '22333', 24, '56', 'Phường Bắc Nha Trang', 'phuongbacnhatrang', 'Phường', 12.322100, 109.171000, NULL, 'Đổi tên từ xã Vĩnh Phước thành phường Bắc Nha Trang, hợp nhất các phường Vĩnh Hòa, Vĩnh Hải, Vĩnh Phước, Vĩnh Thọ, xã Vĩnh Lương và xã Vĩnh Phương . Bỏ cấp huyện'),
  (2178, 2, '22366', 24, '56', 'Phường Nha Trang', 'phuongnhatrang', 'Phường', 12.232000, 109.196000, NULL, 'Đổi tên từ phường Tân Tiến thành phường Nha Trang, hợp nhất các phường Vạn Thạnh, Lộc Thọ, Vĩnh Nguyên, Tân Tiến và Phước Hòa. Bỏ cấp huyện'),
  (2179, 3, '22390', 24, '56', 'Phường Tây Nha Trang', 'phuongtaynhatrang', 'Phường', 12.261100, 109.157000, NULL, 'Đổi loại hình, đổi tên thành phường Tây Nha Trang, hợp nhất phường Ngọc Hiệp, phường Phương Sài và các xã Vĩnh Ngọc, Vĩnh Thạnh, Vĩnh Hiệp, Vĩnh Trung. Bỏ cấp huyện'),
  (2180, 4, '22402', 24, '56', 'Phường Nam Nha Trang', 'phuongnamnhatrang', 'Phường', 12.194700, 109.168000, NULL, 'Đổi loại hình, đổi tên thành phường Nam Nha Trang, hợp nhất các phường Phước Hải, Phước Long, Vĩnh Trường, xã Vĩnh Thái và xã Phước Đồng. Bỏ cấp huyện'),
  (2181, 5, '22411', 24, '56', 'Phường Bắc Cam Ranh', 'phuongbaccamranh', 'Phường', 11.936400, 109.238000, NULL, 'Đổi tên từ phường Cam Phúc Bắc thành phường Bắc Cam Ranh, hợp nhất phường Cam Nghĩa, phường Cam Phúc Bắc và xã Cam Thành Nam . Bỏ cấp huyện'),
  (2182, 6, '22420', 24, '56', 'Phường Cam Ranh', 'phuongcamranh', 'Phường', 11.932300, 109.168000, NULL, 'Đổi tên phường Cam Phú thành phường Cam Ranh, hợp nhất các phường Cam Phú, Cam Lộc và Cam Phúc Nam. Bỏ cấp huyện'),
  (2183, 7, '22423', 24, '56', 'Phường Ba Ngòi', 'phuongbangoi', 'Phường', 11.937700, 109.110000, NULL, 'Hợp nhất phường Ba Ngòi, xã Cam Phước Đông. Bỏ cấp huyện'),
  (2184, 8, '22432', 24, '56', 'Phường Cam Linh', 'phuongcamlinh', 'Phường', 11.901900, 109.158000, NULL, 'Hợp nhất các phường Cam Thuận, Cam Lợi và Cam Linh. Bỏ cấp huyện'),
  (2185, 9, '22435', 24, '56', 'Xã Cam Hiệp', 'xacamhiep', 'Xã', 12.072100, 109.056000, NULL, 'Đổi tên từ xã Cam Tân thành xã Cam Hiệp, hợp nhất xã Sơn Tân, 1 phần xã Cam Hiệp Bắc, 1 phần xã Cam Hiệp Nam, 1 phần xã Cam Hòa, 1 phần xã Cam Tân, 1 phần xã Suối Tân. Bỏ cấp huyện'),
  (2186, 10, '22453', 24, '56', 'Xã Cam Lâm', 'xacamlam', 'Xã', 12.085600, 109.149000, NULL, 'Đổi loại hình, đổi tên thành xã Cam Lâm, hợp nhất thị trấn Cam Đức, các xã Cam Hải Đông, Cam Hải Tây, Cam Thành Bắc và một phần diện tích, quy mô dân số của các xã Cam Hiệp Bắc, Cam Hiệp Nam, Cam Hòa, Cam Tân, Cam An Bắc, Cam An Nam, Suối Tân. Bỏ cấp huyện'),
  (2187, 11, '22465', 24, '56', 'Xã Cam An', 'xacaman', 'Xã', 11.995900, 109.061000, NULL, 'Đổi tên từ xã Cam An Bắc thành xã Cam An, hợp nhất xã Cam Phước Tây, 1 phần xã Cam An Bắc, 1 phần xã Cam An Nam. Bỏ cấp huyện'),
  (2188, 12, '22480', 24, '56', 'Xã Nam Cam Ranh', 'xanamcamranh', 'Xã', 11.858600, 109.112000, NULL, 'Đổi tên thành phường Nam Cam Ranh, hợp nhất xã Cam Lập, xã Cam bình, xã Cam Thịnh Đông, xã Cam Thịnh Tây. Bỏ cấp huyện'),
  (2189, 13, '22489', 24, '56', 'Xã Vạn Ninh', 'xavanninh', 'Xã', 12.734400, 109.162000, NULL, 'Đổi loại hình, đổi tên thành xã Vạn Ninh, hợp nhất thị trấn Vạn Giã, xã Vạn Phú, xã Vạn Lương. Bỏ cấp huyện'),
  (2190, 14, '22498', 24, '56', 'Xã Tu Bông', 'xatubong', 'Xã', 12.792100, 109.275000, NULL, 'Đổi tên từ xã Vạn Long thành xã Tu Bông, hợp nhất xã Vạn Khánh, xã Vạn Long, xã Vạn Phước. Bỏ cấp huyện'),
  (2191, 15, '22504', 24, '56', 'Xã Đại Lãnh', 'xadailanh', 'Xã', 12.698300, 109.388000, NULL, 'Đổi tên từ xã Vạn Thọ thành xã Đại Lãnh, hợp nhất xã Vạn Thạnh, xã Đại Lãnh, xã Vạn Thọ. Bỏ cấp huyện'),
  (2192, 16, '22516', 24, '56', 'Xã Vạn Thắng', 'xavanthang', 'Xã', 12.766600, 109.216000, NULL, 'Hợp nhất xã Vạn Thắng, xã Vạn Bình. Bỏ cấp huyện'),
  (2193, 17, '22525', 24, '56', 'Xã Vạn Hưng', 'xavanhung', 'Xã', 12.652100, 109.159000, NULL, 'Hợp nhất xã Vạn Hưng, xã Xuân Sơn. Bỏ cấp huyện'),
  (2194, 18, '22528', 24, '56', 'Phường Ninh Hòa', 'phuongninhhoa', 'Phường', 12.508700, 109.139000, NULL, 'Đổi tên từ phường Ninh Hiệp thành phường Ninh Hòa, hợp nhất phường Ninh Hiệp, phường Ninh Đa, xã Ninh Đông, xã Ninh Phụng. Bỏ cấp huyện'),
  (2195, 19, '22546', 24, '56', 'Xã Bắc Ninh Hòa', 'xabacninhhoa', 'Xã', 12.653800, 109.099000, NULL, 'Đổi tên từ xã Ninh Thọ thành xã Bắc Ninh Hòa, hợp nhất xã Ninh An, xã Ninh Sơn, xã Ninh Thọ. Bỏ cấp huyện'),
  (2196, 20, '22552', 24, '56', 'Xã Tây Ninh Hòa', 'xatayninhhoa', 'Xã', 12.564900, 108.958000, NULL, 'Đổi tên từ xã Ninh Sim thành xã Tây Ninh Hòa, hợp nhất xã Ninh Tây và xã Ninh Sim. Bỏ cấp huyện'),
  (2197, 21, '22558', 24, '56', 'Xã Hòa Trí', 'xahoatri', 'Xã', 12.547500, 109.094000, NULL, 'Đổi tên từ xã Ninh Thân thành xã Hòa Trí, hợp nhất xã Ninh Thượng, xã Ninh Trung, xã Ninh Thân. Bỏ cấp huyện'),
  (2198, 22, '22561', 24, '56', 'Phường Đông Ninh Hòa', 'phuongdongninhhoa', 'Phường', 12.400700, 109.305000, NULL, 'Đổi tên phường Ninh Diêm thành phường Đông Ninh Hòa, hợp nhất phường Ninh Diêm, phường Ninh Hải, phường Ninh Thủy, xã Ninh Phước. Bỏ cấp huyện'),
  (2199, 23, '22576', 24, '56', 'Xã Tân Định', 'xatandinh', 'Xã', 12.497800, 109.052000, NULL, 'Đổi tên từ xã Ninh Bình thành xã Tân Định, hợp nhất xã Ninh Xuân, xã Ninh Quang, xã Ninh Bình. Bỏ cấp huyện'),
  (2200, 24, '22591', 24, '56', 'Phường Hòa Thắng', 'phuonghoathang', 'Phường', 12.466300, 109.193000, NULL, 'Đổi tên từ phường Ninh Giang thành phường Hòa Thắng, hợp nhất phường Ninh Giang, phường Ninh Hà, xã Ninh Phú. Bỏ cấp huyện'),
  (2201, 25, '22597', 24, '56', 'Xã Nam Ninh Hòa', 'xanamninhhoa', 'Xã', 12.419900, 109.077000, NULL, 'Đổi tên từ xã Ninh Hưng thành xã Nam Ninh Hòa, hợp nhất xã Ninh Lộc, xã Ninh Ích, xã Ninh Hưng, xã Ninh Tân. Bỏ cấp huyện'),
  (2202, 26, '22609', 24, '56', 'Xã Khánh Vĩnh', 'xakhanhvinh', 'Xã', 12.178200, 108.915000, NULL, 'Đổi loại hình, hợp nhất thị trấn Khánh Vĩnh, xã Sông Cầu, xã Khánh Phú. Bỏ cấp huyện'),
  (2203, 27, '22612', 24, '56', 'Xã Trung Khánh Vĩnh', 'xatrungkhanhvinh', 'Xã', 12.426600, 108.807000, NULL, 'Đổi tên từ xã Khánh Hiệp thành xã Trung Khánh Vĩnh, hợp nhất xã Khánh Trung, xã Khánh Hiệp. Bỏ cấp huyện'),
  (2204, 28, '22615', 24, '56', 'Xã Bắc Khánh Vĩnh', 'xabackhanhvinh', 'Xã', 12.405400, 108.960000, NULL, 'Đổi tên từ xã Khánh Bình thành xã Bắc Khánh Vĩnh, hợp nhất xã Khánh Bình, xã Khánh Đông. Bỏ cấp huyện'),
  (2205, 29, '22624', 24, '56', 'Xã Tây Khánh Vĩnh', 'xataykhanhvinh', 'Xã', 12.310700, 108.778000, NULL, 'Đổi tên từ xã Khánh Thượng thành xã Tây Khánh Vĩnh, hợp nhất xã Giang Ly, xã Khánh Thượng, xã Khánh Nam. Bỏ cấp huyện'),
  (2206, 30, '22648', 24, '56', 'Xã Nam Khánh Vĩnh', 'xanamkhanhvinh', 'Xã', 12.209400, 108.816000, NULL, 'Đổi tên từ xã Sơn Thái thành xã Nam Khánh Vĩnh, hợp nhất xã Cầu Bà, xã Khánh Thành, xã Liên Sang, xã Sơn Thái. Bỏ cấp huyện'),
  (2207, 31, '22651', 24, '56', 'Xã Diên Khánh', 'xadienkhanh', 'Xã', 12.243200, 109.109000, NULL, 'Đổi loại hình, hợp nhất thị trấn Diên Khánh, xã Diên An, xã Diên Toàn. Bỏ cấp huyện'),
  (2208, 32, '22657', 24, '56', 'Xã Diên Điền', 'xadiendien', 'Xã', 12.302200, 109.096000, NULL, 'Hợp nhất xã Diên Điền, xã Diên Sơn, xã Diên Phú. Bỏ cấp huyện'),
  (2209, 33, '22660', 24, '56', 'Xã Diên Lâm', 'xadienlam', 'Xã', 12.321000, 109.018000, NULL, 'Đổi tên từ xã Xuân Đồng thành xã Diên Lâm, hợp nhất xã Diên Lâm, xã Xuân Đồng. Bỏ cấp huyện'),
  (2210, 34, '22672', 24, '56', 'Xã Diên Thọ', 'xadientho', 'Xã', 12.239800, 108.993000, NULL, 'Hợp nhất xã Diên Thọ, xã Diên Tân, xã Diên Phước. Bỏ cấp huyện'),
  (2211, 35, '22678', 24, '56', 'Xã Diên Lạc', 'xadienlac', 'Xã', 12.254200, 109.078000, NULL, 'Hợp nhất xã Diên Thạnh, xã Diên Lạc, xã Diên Hòa. Bỏ cấp huyện'),
  (2212, 36, '22702', 24, '56', 'Xã Suối Hiệp', 'xasuoihiep', 'Xã', 12.211900, 109.048000, NULL, 'Hợp nhất xã Suối Hiệp, xã Suối Tiên, xã Bình Lộc. Bỏ cấp huyện'),
  (2213, 37, '22708', 24, '56', 'Xã Suối Dầu', 'xasuoidau', 'Xã', 12.145600, 109.043000, NULL, 'Đổi tên xã Suối Cát thành xã Suối Dầu, hợp nhất xã Suối Cát, 1 phần xã Cam Hòa, 1 phần xã Cam Tân,1 phần xã Suối Tân. Bỏ cấp huyện'),
  (2214, 38, '22714', 24, '56', 'Xã Khánh Sơn', 'xakhanhson', 'Xã', 12.020300, 108.912000, NULL, 'Đổi loại hình, đổi tên thành xã Khánh Sơn, hợp nhất thị trấn Tô Hạp, xã Sơn Hiệp, xã Sơn Bình. Bỏ cấp huyện'),
  (2215, 39, '22720', 24, '56', 'Xã Tây Khánh Sơn', 'xataykhanhson', 'Xã', 12.074000, 108.842000, NULL, 'Đổi tên từ xã Sơn Lâm thành xã Tây Khánh Sơn, hợp nhất xã Sơn Lâm, xã Thành Sơn. Bỏ cấp huyện'),
  (2216, 40, '22732', 24, '56', 'Xã Đông Khánh Sơn', 'xadongkhanhson', 'Xã', 11.992400, 108.981000, NULL, 'Đổi tên từ xã Ba Cụm Bắc thành xã Đông Khánh Sơn, hợp nhất xã Sơn Trung, xã Ba Cụm Bắc, xã Ba Cụm Nam. Bỏ cấp huyện'),
  (2217, 41, '22736', 24, '56', 'Đặc khu Trường Sa', 'dackhutruongsa', 'Đặc khu', 9.221500, 113.656000, NULL, 'Đổi loại hình từ thị trấn Trường Sa thành đặc khu Trường Sa, hợp nhất thị trấn Trường Sa, xã Song Tử Tây, xã Sinh Tồn. Bỏ cấp huyện'),
  (2218, 42, '22738', 24, '56', 'Phường Đô Vinh', 'phuongdovinh', 'Phường', 11.638200, 108.928000, NULL, 'Hợp nhất phường Đô Vinh, xã Nhơn Sơn. Bỏ cấp huyện'),
  (2219, 43, '22741', 24, '56', 'Phường Bảo An', 'phuongbaoan', 'Phường', 11.596400, 108.974000, NULL, 'Đổi tên từ phường Phước Mỹ thành phường Bảo An, hợp nhất phường Phước Mỹ, phường Bảo An, xã Thành Hải. Bỏ cấp huyện'),
  (2220, 44, '22759', 24, '56', 'Phường Phan Rang', 'phuongphanrang', 'Phường', 11.563900, 108.992000, NULL, 'Đổi tên từ phường Kinh Dinh thành phường Phan Rang, hợp nhất phường Kinh Dinh, phường Phủ Hà, phường Đài Sơn, phường Đạo Long. Bỏ cấp huyện'),
  (2221, 45, '22780', 24, '56', 'Phường Đông Hải', 'phuongdonghai', 'Phường', 11.559800, 109.015000, NULL, 'Đổi tên từ phường Mỹ Bình thành phường Đông Hải, hợp nhất phường Mỹ Bình, phường Mỹ Đông, phường Mỹ Hải, phường Đông Hải . Bỏ cấp huyện'),
  (2222, 46, '22786', 24, '56', 'Xã Bác Ái Tây', 'xabacaitay', 'Xã', 11.994900, 108.762000, NULL, 'Đổi tên từ xã Phước Hòa thành xã Bác Ái Tây, hợp nhất xã Phước Hòa, xã Phước Tân, xã Phước Bình. Bỏ cấp huyện'),
  (2223, 47, '22795', 24, '56', 'Xã Bác Ái', 'xabacai', 'Xã', 11.815600, 108.831000, NULL, 'Đổi tên từ xã Phước Thắng thành xã Bác Ái, hợp nhất xã Phước Tiến, xã Phước Thắng, xã Phước Chính. Bỏ cấp huyện'),
  (2224, 48, '22801', 24, '56', 'Xã Bác Ái Đông', 'xabacaidong', 'Xã', 11.869000, 108.956000, NULL, 'Đổi tên từ xã Phước Đại thành xã Bác Ái Đông, hợp nhất xã Phước Đại, xã Phước Thành. Bỏ cấp huyện'),
  (2225, 49, '22810', 24, '56', 'Xã Ninh Sơn', 'xaninhson', 'Xã', 11.752300, 108.746000, NULL, 'Đổi loại hình, đổi tên thành xã Ninh Sơn, hợp nhất thị trấn Tân Sơn, xã Quảng Sơn. Bỏ cấp huyện'),
  (2226, 50, '22813', 24, '56', 'Xã Lâm Sơn', 'xalamson', 'Xã', 11.837100, 108.707000, NULL, 'Hợp nhất xã Lương Sơn, xã Lâm Sơn. Bỏ cấp huyện'),
  (2227, 51, '22822', 24, '56', 'Xã Mỹ Sơn', 'xamyson', 'Xã', 11.708500, 108.891000, NULL, 'Hợp nhất xã Phước Trung, xã Mỹ Sơn. Bỏ cấp huyện'),
  (2228, 52, '22828', 24, '56', 'Xã Anh Dũng', 'xaanhdung', 'Xã', 11.620200, 108.675000, NULL, 'Đổi tên từ xã Ma Nới thành xã Anh Dũng, hợp nhất xã Ma Nới, xã Hòa Sơn. Bỏ cấp huyện'),
  (2229, 53, '22834', 24, '56', 'Phường Ninh Chử', 'phuongninhchu', 'Phường', 11.599200, 109.018000, NULL, 'Đổi loại hình, đổi tên thành phường Ninh Chử, hợp nhất phường Văn Hải, thị trấn Khánh Hải. Bỏ cấp huyện'),
  (2230, 54, '22840', 24, '56', 'Xã Công Hải', 'xaconghai', 'Xã', 11.795500, 109.089000, NULL, 'Hợp nhất xã Phước Chiến, xã Công Hải. Bỏ cấp huyện'),
  (2231, 55, '22846', 24, '56', 'Xã Vĩnh Hải', 'xavinhhai', 'Xã', 11.683200, 109.154000, NULL, 'Hợp nhất xã Nhơn Hải, xã Thanh Hải, xã Vĩnh Hải. Bỏ cấp huyện'),
  (2232, 56, '22849', 24, '56', 'Xã Thuận Bắc', 'xathuanbac', 'Xã', 11.731500, 109.039000, NULL, 'Đổi tên từ xã Lợi Hải thành xã Thuận Bắc, hợp nhất xã Bắc Phong, xã Phước Kháng, xã Lợi Hải. Bỏ cấp huyện'),
  (2233, 57, '22852', 24, '56', 'Xã Ninh Hải', 'xaninhhai', 'Xã', 11.657300, 109.082000, NULL, 'Đổi tên xã Phương Hải thành xã Ninh Hải, hợp nhất xã Phương Hải, xã Tri Hải, xã Bắc Sơn. Bỏ cấp huyện'),
  (2234, 58, '22861', 24, '56', 'Xã Xuân Hải', 'xaxuanhai', 'Xã', 11.646200, 108.997000, NULL, 'Đóng mã do sáp nhập vào xã Xuân Hải mới. Bỏ cấp huyện'),
  (2235, 59, '22870', 24, '56', 'Xã Ninh Phước', 'xaninhphuoc', 'Xã', 11.527200, 108.954000, NULL, 'Đổi loại hình, đổi tên thành xã Ninh Phước, hợp nhất thị trấn Phước Dân, xã Phước Thuận, xã Phước Hải. Bỏ cấp huyện'),
  (2236, 60, '22873', 24, '56', 'Xã Phước Hậu', 'xaphuochau', 'Xã', 11.608000, 108.872000, NULL, 'Đổi tên từ xã Phước Sơn thành xã Phước Hậu, hợp nhất xã Phước Vinh, xã Phước Sơn, xã Phước Hậu. Bỏ cấp huyện'),
  (2237, 61, '22888', 24, '56', 'Xã Phước Dinh', 'xaphuocdinh', 'Xã', 11.427000, 108.977000, NULL, 'Đổi tên từ xã An Hải thành xã Phước Dinh; hợp nhất xã An Hải, xã Phước Dinh, 1 phần xã Đông Hải. Bỏ cấp huyện'),
  (2238, 62, '22891', 24, '56', 'Xã Phước Hữu', 'xaphuochuu', 'Xã', 11.566900, 108.831000, NULL, 'Hợp nhất xã Phước Thái, xã Phước Hữu. Bỏ cấp huyện'),
  (2239, 63, '22897', 24, '56', 'Xã Thuận Nam', 'xathuannam', 'Xã', 11.437100, 108.885000, NULL, 'Đổi tên từ xã Phước Nam thành xã Thuận Nam, hợp nhất xã Phước Nam, xã Phước Ninh, xã Phước Minh. Bỏ cấp huyện'),
  (2240, 64, '22900', 24, '56', 'Xã Phước Hà', 'xaphuocha', 'Xã', 11.489900, 108.771000, NULL, 'Đổi tên từ xã Nhị Hà thành xã Phước Hà, hợp nhất xã Nhị Hà, xã Phước Hà. Bỏ cấp huyện'),
  (2241, 65, '22909', 24, '56', 'Xã Cà Ná', 'xacana', 'Xã', 11.351300, 108.910000, NULL, 'Đổi tên từ xã Phước Diêm thành xã Cà Ná, hợp nhất xã Phước Diêm, xã Cà Ná. Bỏ cấp huyện')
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
