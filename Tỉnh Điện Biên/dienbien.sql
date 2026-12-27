-- Data for Tỉnh Điện Biên (id: 4, code: 11) | 45 wards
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
  (4, '11', 'Tỉnh Điện Biên', 'tinhdienbien')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (307, 1, '03127', 4, '11', 'Phường Điện Biên Phủ', 'phuongdienbienphu', 'Phường', 21.409500, 103.046000, NULL, 'Đổi tên từ phường Him Lam thành phường Điện Biên Phủ, hợp nhất các phường Him Lam, Tân Thanh, Mường Thanh, Thanh Bình, Thanh Trường và xã Thanh Minh . Bỏ cấp huyện'),
  (308, 2, '03151', 4, '11', 'Phường Mường Lay', 'phuongmuonglay', 'Phường', 22.020300, 103.174000, NULL, 'Đổi tên từ phường Na Lay thành phường Mường Lay, hợp nhất phường Sông Đà, phường Na Lay, xã Lay Nưa và xã Sá Tổng. Bỏ cấp huyện'),
  (309, 3, '03158', 4, '11', 'Xã Sín Thầu', 'xasinthau', 'Xã', 22.379800, 102.293000, NULL, 'Đổi tên từ xã Leng Su Sìn thành xã Sín Thầu, hợp nhất các xã Sen Thượng, Leng Su Sìn và Sín Thầu . Bỏ cấp huyện'),
  (310, 4, '03160', 4, '11', 'Xã Mường Nhé', 'xamuongnhe', 'Xã', 22.220000, 102.427000, NULL, 'Hợp nhất các xã Nậm Vì, Chung Chải và Mường Nhé. Bỏ cấp huyện'),
  (311, 5, '03162', 4, '11', 'Xã Nậm Kè', 'xanamke', 'Xã', 22.099700, 102.608000, 'Nam Ke commune', 'Hợp nhất xã Pá Mỳ và xã Nậm Kè. Bỏ cấp huyện'),
  (312, 6, '03163', 4, '11', 'Xã Mường Toong', 'xamuongtoong', 'Xã', 22.157600, 102.696000, NULL, 'Hợp nhất xã Huổi Lếch và xã Mường Toong. Bỏ cấp huyện'),
  (313, 7, '03164', 4, '11', 'Xã Quảng Lâm', 'xaquanglam', 'Xã', 21.995600, 102.611000, 'Quang Lam Commune', 'Hợp nhất xã Na Cô Sa và xã Quảng Lâm. Bỏ cấp huyện'),
  (314, 8, '03166', 4, '11', 'Xã Mường Chà', 'xamuongcha', 'Xã', 21.967900, 102.799000, NULL, 'Đổi tên từ xã Chà Cang thành xã Mường Chà, hợp nhất các xã Chà Cang, Chà Nưa, Nậm Tin và Pa Tần. Bỏ cấp huyện'),
  (315, 9, '03169', 4, '11', 'Xã Nà Hỳ', 'xanahy', 'Xã', 21.836600, 102.724000, NULL, 'Hợp nhất các xã Nà Khoa, Nậm Nhừ, Nậm Chua và Nà Hỳ. Bỏ cấp huyện'),
  (316, 10, '03172', 4, '11', 'Xã Na Sang', 'xanasang', 'Xã', 21.774200, 103.068000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Mường Chà thành xã Na Sang, hợp nhất thị trấn Mường Chà và các xã Ma Thì Hồ, Sa Lông, Na Sang. Bỏ cấp huyện'),
  (317, 11, '03175', 4, '11', 'Xã Chà Tở', 'xachato', 'Xã', 21.988000, 102.939000, NULL, 'Hợp nhất xã Nậm Khăn và xã Chà Tở. Bỏ cấp huyện'),
  (318, 12, '03176', 4, '11', 'Xã Nà Bủng', 'xanabung', 'Xã', 21.721800, 102.714000, NULL, 'Đổi tên từ xã Vàng Đán thành xã Nà Bủng, hợp nhất xã Vàng Đán và xã Nà Bủng. Bỏ cấp huyện'),
  (319, 13, '03181', 4, '11', 'Xã Mường Tùng', 'xamuongtung', 'Xã', 21.946200, 103.080000, NULL, 'Hợp nhất xã Huổi Lèng và xã Mường Tùng. Bỏ cấp huyện'),
  (320, 14, '03193', 4, '11', 'Xã Pa Ham', 'xapaham', 'Xã', 21.888800, 103.216000, NULL, 'Hợp nhất xã Hừa Ngài và xã Pa Ham. Bỏ cấp huyện'),
  (321, 15, '03194', 4, '11', 'Xã Nậm Nèn', 'xanamnen', 'Xã', 21.785000, 103.215000, NULL, 'Hợp nhất xã Huổi Mí và xã Nậm Nèn. Bỏ cấp huyện'),
  (322, 16, '03199', 4, '11', 'Xã Si Pa Phìn', 'xasipaphin', 'Xã', 21.806900, 102.921000, NULL, 'Hợp nhất xã Phìn Hồ và xã Si Pa Phìn. Bỏ cấp huyện'),
  (323, 17, '03202', 4, '11', 'Xã Mường Pồn', 'xamuongpon', 'Xã', 21.593100, 103.032000, NULL, 'Đổi tên từ xã Mường Mươn thành xã Mường Pồn, hợp nhất xã Mường Mươn và xã Mường Pồn. Bỏ cấp huyện'),
  (324, 18, '03203', 4, '11', 'Xã Na Son', 'xanason', 'Xã', 21.250600, 103.180000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Điện Biên Đông thành xã Na Son, hợp nhất thị trấn Điện Biên Đông, xã Keo Lôm và xã Na Son. Bỏ cấp huyện'),
  (325, 19, '03208', 4, '11', 'Xã Xa Dung', 'xaxadung', 'Xã', 21.322300, 103.299000, NULL, 'Đổi tên từ xã Phì Nhừ thành xã Xa Dung, hợp nhất xã Phì Nhừ và xã Xa Dung. Bỏ cấp huyện'),
  (326, 20, '03214', 4, '11', 'Xã Mường Luân', 'xamuongluan', 'Xã', 21.247400, 103.385000, NULL, 'Hợp nhất các xã Chiềng Sơ, Luân Giói và Mường Luân. Bỏ cấp huyện'),
  (327, 21, '03217', 4, '11', 'Xã Tủa Chùa', 'xatuachua', 'Xã', 21.823600, 103.360000, NULL, 'Đổi loại hình từ thị trấn Tủa Chùa thành xã Tủa Chùa, hợp nhất thị trấn Tủa Chùa, xã Mường Báng và xã Nà Tòng. Bỏ cấp huyện'),
  (328, 22, '03220', 4, '11', 'Xã Tủa Thàng', 'xatuathang', 'Xã', 22.000000, 103.434000, NULL, 'Đổi tên từ xã Huổi Só thành xã Tủa Thàng, hợp nhất xã Huổi Só và xã Tủa Thàng. Bỏ cấp huyện'),
  (329, 23, '03226', 4, '11', 'Xã Sín Chải', 'xasinchai', 'Xã', 22.056800, 103.331000, NULL, 'Đổi tên từ xã Tả Sìn Thàng thành xã Sín Chải, hợp nhất các xã Tả Sìn Thàng, Lao Xả Phình và Sín Chải. Bỏ cấp huyện'),
  (330, 24, '03241', 4, '11', 'Xã Sính Phình', 'xasinhphinh', 'Xã', 21.939000, 103.339000, NULL, 'Hợp nhất các xã Trung Thu, Tả Phìn và Sính Phình. Bỏ cấp huyện'),
  (331, 25, '03244', 4, '11', 'Xã Sáng Nhè', 'xasangnhe', 'Xã', 21.845600, 103.462000, NULL, 'Đổi tên từ xã Xá Nhè thành xã Sáng Nhè, hợp nhất các xã Xá Nhè, Mường Đun và Phình Sáng. Bỏ cấp huyện'),
  (332, 26, '03253', 4, '11', 'Xã Tuần Giáo', 'xatuangiao', 'Xã', 21.631300, 103.434000, NULL, 'Đổi loại hình từ thị trấn Tuần Giáo thành xã Tuần Giáo, hợp nhất thị trấn Tuần Giáo, xã Quài Cang và xã Quài Nưa. Bỏ cấp huyện'),
  (333, 27, '03256', 4, '11', 'Xã Mường Ảng', 'xamuongang', 'Xã', 21.491500, 103.214000, NULL, 'Đổi loại hình từ thị trấn Mường Ảng thành xã Mường Ảng, hợp nhất thị trấn Mường Ảng, xã Ẳng Nưa và xã Ẳng Cang. Bỏ cấp huyện'),
  (334, 28, '03260', 4, '11', 'Xã Pú Nhung', 'xapunhung', 'Xã', 21.719500, 103.494000, NULL, 'Đổi tên từ xã Rạng Đông thành xã Pú Nhung, hợp nhất xã Rạng Đông, Ta Ma và Pú Nhung. Bỏ cấp huyện'),
  (335, 29, '03268', 4, '11', 'Xã Mường Mùn', 'xamuongmun', 'Xã', 21.723600, 103.297000, NULL, 'Hợp nhất các xã Mùn Chung, Pú Xi và Mường Mùn. Bỏ cấp huyện'),
  (336, 30, '03283', 4, '11', 'Xã Chiềng Sinh', 'xachiengsinh', 'Xã', 21.620100, 103.340000, NULL, 'Đổi tên từ xã Nà Sáy thành xã Chiềng Sinh, hợp nhất các xã Nà Sáy, Mường Thín, Mường Khong và Chiềng Sinh. Bỏ cấp huyện'),
  (337, 31, '03295', 4, '11', 'Xã Quài Tở', 'xaquaito', 'Xã', 21.552000, 103.466000, NULL, 'Hợp nhất các xã Tỏa Tình, Tênh Phông và Quài Tở. Bỏ cấp huyện'),
  (338, 32, '03301', 4, '11', 'Xã Búng Lao', 'xabunglao', 'Xã', 21.538800, 103.306000, NULL, 'Hợp nhất các xã Ẳng Tở, Chiềng Đông và Búng Lao. Bỏ cấp huyện'),
  (339, 33, '03313', 4, '11', 'Xã Mường Lạn', 'xamuonglan', 'Xã', 21.454500, 103.314000, NULL, 'Hợp nhất các xã Nặm Lịch, Xuân Lao và Mường Lạn. Bỏ cấp huyện'),
  (340, 34, '03316', 4, '11', 'Xã Nà Tấu', 'xanatau', 'Xã', 21.572400, 103.154000, NULL, 'Hợp nhất các xã Mường Đăng, Ngối Cáy và Nà Tấu. Bỏ cấp huyện'),
  (341, 35, '03325', 4, '11', 'Xã Mường Phăng', 'xamuongphang', 'Xã', 21.466000, 103.104000, NULL, 'Hợp nhất các xã Nà Nhạn, Pá Khoang và Mường Phăng. Bỏ cấp huyện'),
  (342, 36, '03328', 4, '11', 'Xã Thanh Nưa', 'xathanhnua', 'Xã', 21.428300, 102.960000, NULL, 'Đổi tên từ xã Thanh Luông thành xã Thanh Nưa, hợp nhất các xã Hua Thanh, Thanh Luông, Thanh Hưng, Thanh Chăn và Thanh Nưa. Bỏ cấp huyện'),
  (343, 37, '03334', 4, '11', 'Phường Mường Thanh', 'phuongmuongthanh', 'Phường', 21.362700, 103.034000, NULL, 'Đổi tên từ phường Thanh Xương thành phường Mường Thanh, hợp nhất phường Noong Bua, phường Nam Thanh và xã Thanh Xương . Bỏ cấp huyện'),
  (344, 38, '03349', 4, '11', 'Xã Thanh Yên', 'xathanhyen', 'Xã', 21.306200, 102.921000, NULL, 'Đổi tên từ xã Noong Luống thành xã Thanh Yên, hợp nhất các xã Noong Luống, Pa Thơm và Thanh Yên. Bỏ cấp huyện'),
  (345, 39, '03352', 4, '11', 'Xã Thanh An', 'xathanhan', 'Xã', 21.306700, 103.039000, NULL, 'Đổi tên từ xã Noong Hẹt thành xã Thanh An, hợp nhất các xã Noong Hẹt, Sam Mứn và Thanh An. Bỏ cấp huyện'),
  (346, 40, '03356', 4, '11', 'Xã Sam Mứn', 'xasammun', 'Xã', 21.218200, 102.953000, NULL, 'Đổi tên từ xã Pom Lót thành xã Sam Mứn, hợp nhất xã Pom Lót và xã Na Ư. Bỏ cấp huyện'),
  (347, 41, '03358', 4, '11', 'Xã Núa Ngam', 'xanuangam', 'Xã', 21.172000, 103.043000, NULL, 'Hợp nhất các xã Hẹ Muông, Na Tông và Núa Ngam. Bỏ cấp huyện'),
  (348, 42, '03368', 4, '11', 'Xã Mường Nhà', 'xamuongnha', 'Xã', 20.974500, 103.166000, NULL, 'Đổi tên từ xã Phu Luông thành xã Mường Nhà, hợp nhất các xã Mường Lói, Phu Luông và Mường Nhà . Bỏ cấp huyện'),
  (349, 43, '03370', 4, '11', 'Xã Pu Nhi', 'xapunhi', 'Xã', 21.350500, 103.144000, NULL, 'Hợp nhất xã Nong U và xã Pu Nhi. Bỏ cấp huyện'),
  (350, 44, '03382', 4, '11', 'Xã Phình Giàng', 'xaphinhgiang', 'Xã', 21.120700, 103.220000, NULL, 'Hợp nhất xã Pú Hồng và xã Phình Giàng. Bỏ cấp huyện'),
  (351, 45, '03385', 4, '11', 'Xã Tìa Dình', 'xatiadinh', 'Xã', 21.139300, 103.341000, NULL, 'Đổi tên từ xã Háng Lìa thành xã Tìa Dình, hợp nhất xã Háng Lìa và xã Tìa Dình . Bỏ cấp huyện')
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
