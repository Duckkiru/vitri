-- Data (LITE) for Tỉnh Cà Mau (id: 34, code: 96) | 64 wards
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
  (34, '96', 'Tỉnh Cà Mau', 'tinhcamau')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (3258, 1, '31825', 34, '96', 'Phường Bạc Liêu', 'phuongbaclieu', 'Phường'),
  (3259, 2, '31834', 34, '96', 'Phường Vĩnh Trạch', 'phuongvinhtrach', 'Phường'),
  (3260, 3, '31840', 34, '96', 'Phường Hiệp Thành', 'phuonghiepthanh', 'Phường'),
  (3261, 4, '31843', 34, '96', 'Xã Hồng Dân', 'xahongdan', 'Xã'),
  (3262, 5, '31849', 34, '96', 'Xã Ninh Quới', 'xaninhquoi', 'Xã'),
  (3263, 6, '31858', 34, '96', 'Xã Vĩnh Lộc', 'xavinhloc', 'Xã'),
  (3264, 7, '31864', 34, '96', 'Xã Ninh Thạnh Lợi', 'xaninhthanhloi', 'Xã'),
  (3265, 8, '31867', 34, '96', 'Xã Phước Long', 'xaphuoclong', 'Xã'),
  (3266, 9, '31876', 34, '96', 'Xã Vĩnh Phước', 'xavinhphuoc', 'Xã'),
  (3267, 10, '31882', 34, '96', 'Xã Vĩnh Thanh', 'xavinhthanh', 'Xã'),
  (3268, 11, '31885', 34, '96', 'Xã Phong Hiệp', 'xaphonghiep', 'Xã'),
  (3269, 12, '31891', 34, '96', 'Xã Hòa Bình', 'xahoabinh', 'Xã'),
  (3270, 13, '31894', 34, '96', 'Xã Châu Thới', 'xachauthoi', 'Xã'),
  (3271, 14, '31900', 34, '96', 'Xã Vĩnh Lợi', 'xavinhloi', 'Xã'),
  (3272, 15, '31906', 34, '96', 'Xã Hưng Hội', 'xahunghoi', 'Xã'),
  (3273, 16, '31918', 34, '96', 'Xã Vĩnh Mỹ', 'xavinhmy', 'Xã'),
  (3274, 17, '31927', 34, '96', 'Xã Vĩnh Hậu', 'xavinhhau', 'Xã'),
  (3275, 18, '31942', 34, '96', 'Phường Giá Rai', 'phuonggiarai', 'Phường'),
  (3276, 19, '31951', 34, '96', 'Phường Láng Tròn', 'phuonglangtron', 'Phường'),
  (3277, 20, '31957', 34, '96', 'Xã Phong Thạnh', 'xaphongthanh', 'Xã'),
  (3278, 21, '31972', 34, '96', 'Xã Gành Hào', 'xaganhhao', 'Xã'),
  (3279, 22, '31975', 34, '96', 'Xã Đông Hải', 'xadonghai', 'Xã'),
  (3280, 23, '31985', 34, '96', 'Xã Long Điền', 'xalongdien', 'Xã'),
  (3281, 24, '31988', 34, '96', 'Xã An Trạch', 'xaantrach', 'Xã'),
  (3282, 25, '31993', 34, '96', 'Xã Định Thành', 'xadinhthanh', 'Xã'),
  (3283, 26, '32002', 34, '96', 'Phường An Xuyên', 'phuonganxuyen', 'Phường'),
  (3284, 27, '32014', 34, '96', 'Phường Lý Văn Lâm', 'phuonglyvanlam', 'Phường'),
  (3285, 28, '32025', 34, '96', 'Phường Tân Thành', 'phuongtanthanh', 'Phường'),
  (3286, 29, '32041', 34, '96', 'Phường Hòa Thành', 'phuonghoathanh', 'Phường'),
  (3287, 30, '32044', 34, '96', 'Xã Nguyễn Phích', 'xanguyenphich', 'Xã'),
  (3288, 31, '32047', 34, '96', 'Xã U Minh', 'xauminh', 'Xã'),
  (3289, 32, '32059', 34, '96', 'Xã Khánh An', 'xakhanhan', 'Xã'),
  (3290, 33, '32062', 34, '96', 'Xã Khánh Lâm', 'xakhanhlam', 'Xã'),
  (3291, 34, '32065', 34, '96', 'Xã Thới Bình', 'xathoibinh', 'Xã'),
  (3292, 35, '32069', 34, '96', 'Xã Biển Bạch', 'xabienbach', 'Xã'),
  (3293, 36, '32071', 34, '96', 'Xã Trí Phải', 'xatriphai', 'Xã'),
  (3294, 37, '32083', 34, '96', 'Xã Tân Lộc', 'xatanloc', 'Xã'),
  (3295, 38, '32092', 34, '96', 'Xã Hồ Thị Kỷ', 'xahothiky', 'Xã'),
  (3296, 39, '32095', 34, '96', 'Xã Trần Văn Thời', 'xatranvanthoi', 'Xã'),
  (3297, 40, '32098', 34, '96', 'Xã Sông Đốc', 'xasongdoc', 'Xã'),
  (3298, 41, '32104', 34, '96', 'Xã Đá Bạc', 'xadabac', 'Xã'),
  (3299, 42, '32110', 34, '96', 'Xã Khánh Bình', 'xakhanhbinh', 'Xã'),
  (3300, 43, '32119', 34, '96', 'Xã Khánh Hưng', 'xakhanhhung', 'Xã'),
  (3301, 44, '32128', 34, '96', 'Xã Cái Nước', 'xacainuoc', 'Xã'),
  (3302, 45, '32134', 34, '96', 'Xã Lương Thế Trân', 'xaluongthetran', 'Xã'),
  (3303, 46, '32137', 34, '96', 'Xã Tân Hưng', 'xatanhung', 'Xã'),
  (3304, 47, '32140', 34, '96', 'Xã Hưng Mỹ', 'xahungmy', 'Xã'),
  (3305, 48, '32152', 34, '96', 'Xã Đầm Dơi', 'xadamdoi', 'Xã'),
  (3306, 49, '32155', 34, '96', 'Xã Tạ An Khương', 'xataankhuong', 'Xã'),
  (3307, 50, '32161', 34, '96', 'Xã Trần Phán', 'xatranphan', 'Xã'),
  (3308, 51, '32167', 34, '96', 'Xã Tân Thuận', 'xatanthuan', 'Xã'),
  (3309, 52, '32182', 34, '96', 'Xã Quách Phẩm', 'xaquachpham', 'Xã'),
  (3310, 53, '32185', 34, '96', 'Xã Thanh Tùng', 'xathanhtung', 'Xã'),
  (3311, 54, '32188', 34, '96', 'Xã Tân Tiến', 'xatantien', 'Xã'),
  (3312, 55, '32191', 34, '96', 'Xã Năm Căn', 'xanamcan', 'Xã'),
  (3313, 56, '32201', 34, '96', 'Xã Đất Mới', 'xadatmoi', 'Xã'),
  (3314, 57, '32206', 34, '96', 'Xã Tam Giang', 'xatamgiang', 'Xã'),
  (3315, 58, '32212', 34, '96', 'Xã Cái Đôi Vàm', 'xacaidoivam', 'Xã'),
  (3316, 59, '32214', 34, '96', 'Xã Phú Mỹ', 'xaphumy', 'Xã'),
  (3317, 60, '32218', 34, '96', 'Xã Phú Tân', 'xaphutan', 'Xã'),
  (3318, 61, '32227', 34, '96', 'Xã Nguyễn Việt Khái', 'xanguyenvietkhai', 'Xã'),
  (3319, 62, '32236', 34, '96', 'Xã Tân Ân', 'xatanan', 'Xã'),
  (3320, 63, '32244', 34, '96', 'Xã Phan Ngọc Hiển', 'xaphanngochien', 'Xã'),
  (3321, 64, '32248', 34, '96', 'Xã Đất Mũi', 'xadatmui', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
