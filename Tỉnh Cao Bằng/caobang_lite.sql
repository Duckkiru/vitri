-- Data (LITE) for Tỉnh Cao Bằng (id: 2, code: 04) | 56 wards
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
  (2, '04', 'Tỉnh Cao Bằng', 'tinhcaobang')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (127, 1, '01273', 2, '04', 'Phường Thục Phán', 'phuongthucphan', 'Phường'),
  (128, 2, '01279', 2, '04', 'Phường Nùng Trí Cao', 'phuongnungtricao', 'Phường'),
  (129, 3, '01288', 2, '04', 'Phường Tân Giang', 'phuongtangiang', 'Phường'),
  (130, 4, '01290', 2, '04', 'Xã Bảo Lâm', 'xabaolam', 'Xã'),
  (131, 5, '01294', 2, '04', 'Xã Lý Bôn', 'xalybon', 'Xã'),
  (132, 6, '01297', 2, '04', 'Xã Nam Quang', 'xanamquang', 'Xã'),
  (133, 7, '01304', 2, '04', 'Xã Quảng Lâm', 'xaquanglam', 'Xã'),
  (134, 8, '01318', 2, '04', 'Xã Yên Thổ', 'xayentho', 'Xã'),
  (135, 9, '01321', 2, '04', 'Xã Bảo Lạc', 'xabaolac', 'Xã'),
  (136, 10, '01324', 2, '04', 'Xã Cốc Pàng', 'xacocpang', 'Xã'),
  (137, 11, '01327', 2, '04', 'Xã Cô Ba', 'xacoba', 'Xã'),
  (138, 12, '01336', 2, '04', 'Xã Khánh Xuân', 'xakhanhxuan', 'Xã'),
  (139, 13, '01339', 2, '04', 'Xã Xuân Trường', 'xaxuantruong', 'Xã'),
  (140, 14, '01351', 2, '04', 'Xã Hưng Đạo', 'xahungdao', 'Xã'),
  (141, 15, '01354', 2, '04', 'Xã Huy Giáp', 'xahuygiap', 'Xã'),
  (142, 16, '01360', 2, '04', 'Xã Sơn Lộ', 'xasonlo', 'Xã'),
  (143, 17, '01363', 2, '04', 'Xã Thông Nông', 'xathongnong', 'Xã'),
  (144, 18, '01366', 2, '04', 'Xã Cần Yên', 'xacanyen', 'Xã'),
  (145, 19, '01387', 2, '04', 'Xã Thanh Long', 'xathanhlong', 'Xã'),
  (146, 20, '01392', 2, '04', 'Xã Trường Hà', 'xatruongha', 'Xã'),
  (147, 21, '01393', 2, '04', 'Xã Lũng Nặm', 'xalungnam', 'Xã'),
  (148, 22, '01414', 2, '04', 'Xã Tổng Cọt', 'xatongcot', 'Xã'),
  (149, 23, '01438', 2, '04', 'Xã Hà Quảng', 'xahaquang', 'Xã'),
  (150, 24, '01447', 2, '04', 'Xã Trà Lĩnh', 'xatralinh', 'Xã'),
  (151, 25, '01456', 2, '04', 'Xã Quang Hán', 'xaquanghan', 'Xã'),
  (152, 26, '01465', 2, '04', 'Xã Quang Trung', 'xaquangtrung', 'Xã'),
  (153, 27, '01477', 2, '04', 'Xã Trùng Khánh', 'xatrungkhanh', 'Xã'),
  (154, 28, '01489', 2, '04', 'Xã Đình Phong', 'xadinhphong', 'Xã'),
  (155, 29, '01501', 2, '04', 'Xã Đàm Thủy', 'xadamthuy', 'Xã'),
  (156, 30, '01525', 2, '04', 'Xã Đoài Dương', 'xadoaiduong', 'Xã'),
  (157, 31, '01537', 2, '04', 'Xã Lý Quốc', 'xalyquoc', 'Xã'),
  (158, 32, '01552', 2, '04', 'Xã Quang Long', 'xaquanglong', 'Xã'),
  (159, 33, '01558', 2, '04', 'Xã Hạ Lang', 'xahalang', 'Xã'),
  (160, 34, '01561', 2, '04', 'Xã Vinh Quý', 'xavinhquy', 'Xã'),
  (161, 35, '01576', 2, '04', 'Xã Quảng Uyên', 'xaquanguyen', 'Xã'),
  (162, 36, '01594', 2, '04', 'Xã Độc Lập', 'xadoclap', 'Xã'),
  (163, 37, '01618', 2, '04', 'Xã Hạnh Phúc', 'xahanhphuc', 'Xã'),
  (164, 38, '01636', 2, '04', 'Xã Bế Văn Đàn', 'xabevandan', 'Xã'),
  (165, 39, '01648', 2, '04', 'Xã Phục Hòa', 'xaphuchoa', 'Xã'),
  (166, 40, '01654', 2, '04', 'Xã Hòa An', 'xahoaan', 'Xã'),
  (167, 41, '01660', 2, '04', 'Xã Nam Tuấn', 'xanamtuan', 'Xã'),
  (168, 42, '01699', 2, '04', 'Xã Nguyễn Huệ', 'xanguyenhue', 'Xã'),
  (169, 43, '01708', 2, '04', 'Xã Bạch Đằng', 'xabachdang', 'Xã'),
  (170, 44, '01726', 2, '04', 'Xã Nguyên Bình', 'xanguyenbinh', 'Xã'),
  (171, 45, '01729', 2, '04', 'Xã Tĩnh Túc', 'xatinhtuc', 'Xã'),
  (172, 46, '01738', 2, '04', 'Xã Ca Thành', 'xacathanh', 'Xã'),
  (173, 47, '01747', 2, '04', 'Xã Minh Tâm', 'xaminhtam', 'Xã'),
  (174, 48, '01768', 2, '04', 'Xã Phan Thanh', 'xaphanthanh', 'Xã'),
  (175, 49, '01774', 2, '04', 'Xã Tam Kim', 'xatamkim', 'Xã'),
  (176, 50, '01777', 2, '04', 'Xã Thành Công', 'xathanhcong', 'Xã'),
  (177, 51, '01786', 2, '04', 'Xã Đông Khê', 'xadongkhe', 'Xã'),
  (178, 52, '01789', 2, '04', 'Xã Canh Tân', 'xacanhtan', 'Xã'),
  (179, 53, '01792', 2, '04', 'Xã Kim Đồng', 'xakimdong', 'Xã'),
  (180, 54, '01795', 2, '04', 'Xã Minh Khai', 'xaminhkhai', 'Xã'),
  (181, 55, '01807', 2, '04', 'Xã Thạch An', 'xathachan', 'Xã'),
  (182, 56, '01822', 2, '04', 'Xã Đức Long', 'xaduclong', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
