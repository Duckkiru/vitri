-- Data for Tỉnh Cao Bằng (id: 2, code: 04) | 56 wards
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
  (2, '04', 'Tỉnh Cao Bằng', 'tinhcaobang')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (127, 1, '01273', 2, '04', 'Phường Thục Phán', 'phuongthucphan', 'Phường', 22.678300, 106.189000, NULL, 'Đổi tên thành Phường Thục Phán, hợp nhất phường Sông Hiến, Đề Thám, Hợp Giang, xã Hưng Đạo và xã Hoàng Tung . Bỏ cấp huyện'),
  (128, 2, '01279', 2, '04', 'Phường Nùng Trí Cao', 'phuongnungtricao', 'Phường', 22.697000, 106.240000, NULL, 'Đổi tên thành phường Nùng Trí Cao, hợp nhất các phường phường Ngọc Xuân, phường Sông Bằng và xã Vĩnh Quang. Bỏ cấp huyện'),
  (129, 3, '01288', 2, '04', 'Phường Tân Giang', 'phuongtangiang', 'Phường', 22.615000, 106.276000, NULL, 'Đổi tên thành phường Tân Giang, hợp nhất phường Tân Giang, Duyệt Trung, Hòa Chung, xã Chu Trinh và xã Lê Chung. Bỏ cấp huyện'),
  (130, 4, '01290', 2, '04', 'Xã Bảo Lâm', 'xabaolam', 'Xã', 22.821400, 105.545000, NULL, 'Đổi tên thành xã Bảo Lâm, hợp nhất thị trấn Pác Miầu, xã Mông Ân và xã Vĩnh Phong. Bỏ cấp huyện'),
  (131, 5, '01294', 2, '04', 'Xã Lý Bôn', 'xalybon', 'Xã', 22.930100, 105.531000, NULL, 'Hợp nhất xã Lý Bôn với xã VĨnh Quang. Bỏ cấp huyện'),
  (132, 6, '01297', 2, '04', 'Xã Nam Quang', 'xanamquang', 'Xã', 22.915900, 105.433000, NULL, 'Họp nhất xã Nam Quang và xã Nam Cao. Bỏ cấp huyện'),
  (133, 7, '01304', 2, '04', 'Xã Quảng Lâm', 'xaquanglam', 'Xã', 22.856100, 105.377000, 'Thach Lam commune', 'Đổi tên thành xã Quảng Lâm, Hợp nhất xã Thạch Lâm và xã Quảng Lâm. Bỏ cấp huyện'),
  (134, 8, '01318', 2, '04', 'Xã Yên Thổ', 'xayentho', 'Xã', 22.723100, 105.539000, NULL, 'Hợp nhất xã Thái Học, Thái Sơn và Yên Thổ . Bỏ cấp huyện'),
  (135, 9, '01321', 2, '04', 'Xã Bảo Lạc', 'xabaolac', 'Xã', 22.944800, 105.633000, NULL, 'Đổi tên thành xã Bảo lạc, hợp nhất thị trấn Bảo Lạc, xã Bảo Toàn và xã Hồng Trị. Bỏ cấp huyện'),
  (136, 10, '01324', 2, '04', 'Xã Cốc Pàng', 'xacocpang', 'Xã', 23.039300, 105.577000, NULL, 'Hợp nhất Xã Cốc Pàng và Xã Đức Hạnh. Bỏ cấp huyện'),
  (137, 11, '01327', 2, '04', 'Xã Cô Ba', 'xacoba', 'Xã', 22.999400, 105.714000, NULL, 'Đổi tên thành xã Cô Ba, hợp nhất xã Thượng Hà và xã Cô Ba . Bỏ cấp huyện'),
  (138, 12, '01336', 2, '04', 'Xã Khánh Xuân', 'xakhanhxuan', 'Xã', 22.903800, 105.760000, NULL, 'Hợp nhất xã Phan Thanh và xã Khánh Xuân. Bỏ cấp huyện'),
  (139, 13, '01339', 2, '04', 'Xã Xuân Trường', 'xaxuantruong', 'Xã', 22.890900, 105.828000, NULL, 'Hợp nhất xã Hồng An và xã Xuân Trường. Bỏ cấp huyện'),
  (140, 14, '01351', 2, '04', 'Xã Hưng Đạo', 'xahungdao', 'Xã', 22.834500, 105.675000, NULL, 'Hợp nhất xã Hưng Thịnh, Kim Cúc và Hưng Đạo. Bỏ cấp huyện'),
  (141, 15, '01354', 2, '04', 'Xã Huy Giáp', 'xahuygiap', 'Xã', 22.791000, 105.777000, NULL, 'Hợp nhất xã Đình Phùng và xã Huy Giáp . Bỏ cấp huyện'),
  (142, 16, '01360', 2, '04', 'Xã Sơn Lộ', 'xasonlo', 'Xã', 22.734400, 105.652000, NULL, 'Hợp nhất xã Sơn Lộ và xã Sơn Lập. Bỏ cấp huyện'),
  (143, 17, '01363', 2, '04', 'Xã Thông Nông', 'xathongnong', 'Xã', 22.792500, 105.994000, NULL, 'Đổi tên thành xã Thông Nông, hợp nhất thị trấn Thông Nông, xã Đa Thông và xã Lương Can. Bỏ cấp huyện'),
  (144, 18, '01366', 2, '04', 'Xã Cần Yên', 'xacanyen', 'Xã', 22.883100, 105.926000, NULL, 'Hợp nhất xã Cần Nông, Lương Thông và Cần Yên. Bỏ cấp huyện'),
  (145, 19, '01387', 2, '04', 'Xã Thanh Long', 'xathanhlong', 'Xã', 22.721900, 105.978000, NULL, 'Hợp nhất xã Yên Sơn, Ngọc Động và Thanh Long. Bỏ cấp huyện'),
  (146, 20, '01392', 2, '04', 'Xã Trường Hà', 'xatruongha', 'Xã', 22.911900, 106.029000, NULL, 'Đổi tên thành xã Trường Hà, hợp nhấ thị trấn Xuân Hòa và các xã Quý Quân, Sóc Hà, Trường Hà. Bỏ cấp huyện'),
  (147, 21, '01393', 2, '04', 'Xã Lũng Nặm', 'xalungnam', 'Xã', 22.915800, 106.115000, NULL, 'Hợp nhất xã Thượng Thôn và xã Lũng Nặm. Bỏ cấp huyện'),
  (148, 22, '01414', 2, '04', 'Xã Tổng Cọt', 'xatongcot', 'Xã', 22.941800, 106.190000, NULL, 'Hợp nhất các xã Nội Thôn, Cải Viên và Tổng Cọt. Bỏ cấp huyện'),
  (149, 23, '01438', 2, '04', 'Xã Hà Quảng', 'xahaquang', 'Xã', 22.851300, 106.160000, NULL, 'Đổi tên thành xã Hà Quảng, hợp nhất xã Hồng Sỹ, Ngọc Đào và Mã Ba. Bỏ cấp huyện'),
  (150, 24, '01447', 2, '04', 'Xã Trà Lĩnh', 'xatralinh', 'Xã', 22.784000, 106.328000, NULL, 'Đổi tên thành xã Trà Lĩnh, hợp nhất thị trấn Trà Lĩnh, xã Cao Chương và xã Quốc Toản . Bỏ cấp huyện'),
  (151, 25, '01456', 2, '04', 'Xã Quang Hán', 'xaquanghan', 'Xã', 22.835000, 106.265000, NULL, 'Hợp nhất xã Quang Vinh và xã Quang Hán . Bỏ cấp huyện'),
  (152, 26, '01465', 2, '04', 'Xã Quang Trung', 'xaquangtrung', 'Xã', 22.835500, 106.389000, NULL, 'Hợp nhất xã Tri Phương, Xuân Nội và Quang Trung. Bỏ cấp huyện'),
  (153, 27, '01477', 2, '04', 'Xã Trùng Khánh', 'xatrungkhanh', 'Xã', 22.840500, 106.496000, NULL, 'Đổi tên thành xã Trùng Khánh, hợp nhất thị trấn Trùng Khánh và các xã Đức Hồng, Lăng Hiếu, Khâm Thành . Bỏ cấp huyện'),
  (154, 28, '01489', 2, '04', 'Xã Đình Phong', 'xadinhphong', 'Xã', 22.890400, 106.566000, NULL, 'Hợp nhất xã Ngọc Côn, Ngọc Khê, Phong Nặm và Đình Phong. Bỏ cấp huyện'),
  (155, 29, '01501', 2, '04', 'Xã Đàm Thủy', 'xadamthuy', 'Xã', 22.833200, 106.651000, NULL, 'Đổi tên thành Đàm Thủy, hợp nhất xã Chí Viễn, Phong Châu và Đàm Thủy. Bỏ cấp huyện'),
  (156, 30, '01525', 2, '04', 'Xã Đoài Dương', 'xadoaiduong', 'Xã', 22.756500, 106.503000, NULL, 'Hợp nhất xã Trung Phúc, Cao Thăng và Đoài Dương. Bỏ cấp huyện'),
  (157, 31, '01537', 2, '04', 'Xã Lý Quốc', 'xalyquoc', 'Xã', 22.794700, 106.735000, NULL, 'Hợp nhất xã Minh Long, Đồng Loan và Lý Quốc. Bỏ cấp huyện'),
  (158, 32, '01552', 2, '04', 'Xã Quang Long', 'xaquanglong', 'Xã', 22.737300, 106.692000, NULL, 'Hợp nhất xã Đức Quang, Thắng Lợi và Quang Long . Bỏ cấp huyện'),
  (159, 33, '01558', 2, '04', 'Xã Hạ Lang', 'xahalang', 'Xã', 22.613200, 106.691000, NULL, 'Đổi tên thành xã Hạ Lang, hợp nhất thị trấn Thanh Nhật, xã Thống Nhất và xã Thị Hoa. Bỏ cấp huyện'),
  (160, 34, '01561', 2, '04', 'Xã Vinh Quý', 'xavinhquy', 'Xã', 22.678600, 106.619000, NULL, 'Hợp nhất xã Cô Ngân, An Lạc, Kim Loan và Vinh Quý. Bỏ cấp huyện'),
  (161, 35, '01576', 2, '04', 'Xã Quảng Uyên', 'xaquanguyen', 'Xã', 22.714300, 106.416000, NULL, 'Đổi tên thành Xã Quảng Uyên, Hợp nhất thị trấn Quảng Uyên và các xã Phi Hải, Phúc Sen, Chí Thảo . Bỏ cấp huyện'),
  (162, 36, '01594', 2, '04', 'Xã Độc Lập', 'xadoclap', 'Xã', 22.708400, 106.500000, NULL, 'Hợp nhất xã Quảng Hưng, Cai Bộ và Độc Lập. Bỏ cấp huyện'),
  (163, 37, '01618', 2, '04', 'Xã Hạnh Phúc', 'xahanhphuc', 'Xã', 22.623500, 106.412000, NULL, 'Đổi tên thành xã Hạnh Phúc, hợp nhất xã Ngọc Động, Tự Do và Hạnh Phúc. Bỏ cấp huyện'),
  (164, 38, '01636', 2, '04', 'Xã Bế Văn Đàn', 'xabevandan', 'Xã', 22.612500, 106.541000, NULL, 'Đổi tên thành xã Bế Văn Đàn, hợp nhất xã Hồng Quang, Cách Linh và Bế Văn Đàn. Bỏ cấp huyện'),
  (165, 39, '01648', 2, '04', 'Xã Phục Hòa', 'xaphuchoa', 'Xã', 22.526900, 106.531000, NULL, 'Đổi tên thành xã Phục Hòa, hợp nhất thị trấn Tà Lùng, thị trấn Hòa Thuận, xã Mỹ Hưng và xã Đại Sơn . Bỏ cấp huyện'),
  (166, 40, '01654', 2, '04', 'Xã Hòa An', 'xahoaan', 'Xã', 22.750300, 106.181000, NULL, 'Đổi tên thành xã Hòa An, hợp nhất thị trấn Nước Hai, xã Đại Tiến và xã Hồng Việt. Bỏ cấp huyện'),
  (167, 41, '01660', 2, '04', 'Xã Nam Tuấn', 'xanamtuan', 'Xã', 22.780700, 106.106000, NULL, 'Hợp nhất xã Đức Long, Dân Chủ và Nam Tuấn. Bỏ cấp huyện'),
  (168, 42, '01699', 2, '04', 'Xã Nguyễn Huệ', 'xanguyenhue', 'Xã', 22.696100, 106.297000, NULL, 'hợp nhất các xã Quang Trung, Ngũ Lão và Nguyễn Huệ . Bỏ cấp huyện'),
  (169, 43, '01708', 2, '04', 'Xã Bạch Đằng', 'xabachdang', 'Xã', 22.590000, 106.159000, NULL, 'Hợp nhất xã Thịnh Vượng, Bình Dương và Bạch Đằng. Bỏ cấp huyện'),
  (170, 44, '01726', 2, '04', 'Xã Nguyên Bình', 'xanguyenbinh', 'Xã', 22.664100, 105.983000, NULL, 'Đổi tên thành xã Nguyên Bình, Hợp nhất của thị trấn Nguyên Bình, xã Thể Dục và xã Vũ Minh. Bỏ cấp huyện'),
  (171, 45, '01729', 2, '04', 'Xã Tĩnh Túc', 'xatinhtuc', 'Xã', 22.689100, 105.889000, NULL, 'Đổi tên thành Tĩnh Túc, Hợp nhất thị trấn Tĩnh Túc, xã Triệu Nguyên và xã Vũ Nông. Bỏ cấp huyện'),
  (172, 46, '01738', 2, '04', 'Xã Ca Thành', 'xacathanh', 'Xã', 22.723800, 105.829000, NULL, 'Hợp nhất xã Yên Lạc và xã Ca Thành thành. Bỏ cấp huyện'),
  (173, 47, '01747', 2, '04', 'Xã Minh Tâm', 'xaminhtam', 'Xã', 22.695300, 106.078000, NULL, 'Hợp nhất xã Trương Lương và xã Minh Tâm . Bỏ cấp huyện'),
  (174, 48, '01768', 2, '04', 'Xã Phan Thanh', 'xaphanthanh', 'Xã', 22.614200, 105.800000, NULL, 'Hợp nhất xã Mai Long và xã Phan Thanh. Bỏ cấp huyện'),
  (175, 49, '01774', 2, '04', 'Xã Tam Kim', 'xatamkim', 'Xã', 22.595800, 106.020000, NULL, 'Hợp nhất xã Hoa Thám, Hưng Đạo và Tam Kim. Bỏ cấp huyện'),
  (176, 50, '01777', 2, '04', 'Xã Thành Công', 'xathanhcong', 'Xã', 22.573300, 105.895000, NULL, 'Hợp nhất xã Quang Thành và xã Thành Công. Bỏ cấp huyện'),
  (177, 51, '01786', 2, '04', 'Xã Đông Khê', 'xadongkhe', 'Xã', 22.413600, 106.358000, NULL, 'Đổi tên thành xã Đông Khê, hợp nhất thị trấn Đông Khê, xã Đức Xuân và xã Trọng Con. Bỏ cấp huyện'),
  (178, 52, '01789', 2, '04', 'Xã Canh Tân', 'xacanhtan', 'Xã', 22.509300, 106.269000, NULL, 'Hợp nhất xã Đức Thông và xã Canh Tân. Bỏ cấp huyện'),
  (179, 53, '01792', 2, '04', 'Xã Kim Đồng', 'xakimdong', 'Xã', 22.532800, 106.345000, NULL, 'Hợp nhất xã Hồng Nam, Thái Cường và Kim Đồng. Bỏ cấp huyện'),
  (180, 54, '01795', 2, '04', 'Xã Minh Khai', 'xaminhkhai', 'Xã', 22.469700, 106.171000, NULL, 'Hợp nhất xã Quang Trọng và xã Minh Khai. Bỏ cấp huyện'),
  (181, 55, '01807', 2, '04', 'Xã Thạch An', 'xathachan', 'Xã', 22.498500, 106.423000, NULL, 'Đổi tên thành Thạch An, hợp nhất xã Tiên Thành, Vân Trình và Lê Lai. Bỏ cấp huyện'),
  (182, 56, '01822', 2, '04', 'Xã Đức Long', 'xaduclong', 'Xã', 22.445000, 106.495000, NULL, 'Hợp nhất xã Thụy Hùng, Lê Lợi và Đức Long. Bỏ cấp huyện')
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
