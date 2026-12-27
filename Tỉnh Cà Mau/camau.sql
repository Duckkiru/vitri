-- Data for Tỉnh Cà Mau (id: 34, code: 96) | 64 wards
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
  (34, '96', 'Tỉnh Cà Mau', 'tinhcamau')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (3258, 1, '31825', 34, '96', 'Phường Bạc Liêu', 'phuongbaclieu', 'Phường', 9.290000, 105.712000, NULL, 'Đổi tên từ Phường 1 (thành phố Bạc Liêu) thành phường Bạc Liêu, hợp nhất Phường 1, Phường 2, Phường 7, Phường 8 (thành phố Bạc Liêu) và Phường 3 . Bỏ cấp huyện'),
  (3259, 2, '31834', 34, '96', 'Phường Vĩnh Trạch', 'phuongvinhtrach', 'Phường', 9.295400, 105.778000, NULL, 'Đổi loại hình, đổi tên từ xã Vĩnh Trạch thành phường Vĩnh Trạch, hợp nhất Phường 5 (thành phố Bạc Liêu) và xã Vĩnh Trạch . Bỏ cấp huyện'),
  (3260, 3, '31840', 34, '96', 'Phường Hiệp Thành', 'phuonghiepthanh', 'Phường', 9.244100, 105.768000, NULL, 'Đổi loại hình, đổi tên từ xã Hiệp Thành thành phường Hiệp Thành, hợp nhất phường Nhà Mát, xã Vĩnh Trạch Đông và xã Hiệp Thành . Bỏ cấp huyện'),
  (3261, 4, '31843', 34, '96', 'Xã Hồng Dân', 'xahongdan', 'Xã', 9.537200, 105.452000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Ngan Dừa thành xã Hồng Dân, hợp nhất thị trấn Ngan Dừa, xã Lộc Ninh và xã Ninh Hòa. Bỏ cấp huyện'),
  (3262, 5, '31849', 34, '96', 'Xã Ninh Quới', 'xaninhquoi', 'Xã', 9.525400, 105.525000, NULL, 'Đổi tên từ xã Ninh Quới A thành xã Ninh Quới, hợp nhất xã Ninh Quới A và xã Ninh Quới . Bỏ cấp huyện'),
  (3263, 6, '31858', 34, '96', 'Xã Vĩnh Lộc', 'xavinhloc', 'Xã', 9.561600, 105.357000, NULL, 'Hợp nhất xã Vĩnh Lộc A và xã Vĩnh Lộc . Bỏ cấp huyện'),
  (3264, 7, '31864', 34, '96', 'Xã Ninh Thạnh Lợi', 'xaninhthanhloi', 'Xã', 9.467200, 105.345000, NULL, 'Hợp nhất xã Ninh Thạnh Lợi A và xã Ninh Thạnh Lợi. Bỏ cấp huyện'),
  (3265, 8, '31867', 34, '96', 'Xã Phước Long', 'xaphuoclong', 'Xã', 9.442500, 105.485000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Phước Long thành xã Phước Long, hợp nhất thị trấn Phước Long và xã Vĩnh Phú Đông . Bỏ cấp huyện'),
  (3266, 9, '31876', 34, '96', 'Xã Vĩnh Phước', 'xavinhphuoc', 'Xã', 9.398900, 105.410000, NULL, 'Đổi tên từ xã Phước Long thành xã Vĩnh Phước, hợp nhất xã Phước Long và xã Vĩnh Phú Tây . Bỏ cấp huyện'),
  (3267, 10, '31882', 34, '96', 'Xã Vĩnh Thanh', 'xavinhthanh', 'Xã', 9.360000, 105.519000, NULL, 'Hợp nhất xã Hưng Phú và xã Vĩnh Thanh. Bỏ cấp huyện'),
  (3268, 11, '31885', 34, '96', 'Xã Phong Hiệp', 'xaphonghiep', 'Xã', 9.337000, 105.318000, NULL, 'Đổi tên từ xã Phong Thạnh Tây A thành xã Phong Hiệp, hợp nhất xã Phong Thạnh Tây A và xã Phong Thạnh Tây B . Bỏ cấp huyện'),
  (3269, 12, '31891', 34, '96', 'Xã Hòa Bình', 'xahoabinh', 'Xã', 9.238800, 105.588000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Hòa Bình thành xã Hòa Bình, hợp nhất thị trấn Hòa Bình, xã Vĩnh Mỹ A và xã Long Thạnh. Bỏ cấp huyện'),
  (3270, 13, '31894', 34, '96', 'Xã Châu Thới', 'xachauthoi', 'Xã', 9.391000, 105.591000, NULL, 'Đổi tên từ xã Vĩnh Hưng thành xã Châu Thới, hợp nhất xã Vĩnh Hưng, Vĩnh Hưng A và Châu Thới . Bỏ cấp huyện'),
  (3271, 14, '31900', 34, '96', 'Xã Vĩnh Lợi', 'xavinhloi', 'Xã', 9.367200, 105.737000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Châu Hưng thành xã Vĩnh Lợi, hợp nhất thị trấn Châu Hưng và xã Châu Hưng A . Bỏ cấp huyện'),
  (3272, 15, '31906', 34, '96', 'Xã Hưng Hội', 'xahunghoi', 'Xã', 9.352300, 105.796000, NULL, 'Đổi tên từ xã Hưng Thành thành xã Hưng Hội, hợp nhất xã Hưng Thành và xã Hưng Hội. Bỏ cấp huyện'),
  (3273, 16, '31918', 34, '96', 'Xã Vĩnh Mỹ', 'xavinhmy', 'Xã', 9.318500, 105.576000, NULL, 'Đổi tên từ xã Vĩnh Bình thành xã Vĩnh Mỹ, hợp nhất xã Minh Diệu, Vĩnh Bình và Vĩnh Mỹ B . Bỏ cấp huyện'),
  (3274, 17, '31927', 34, '96', 'Xã Vĩnh Hậu', 'xavinhhau', 'Xã', 9.204300, 105.649000, NULL, 'Hợp nhất xã Vĩnh Thịnh, Vĩnh Hậu A và Vĩnh Hậu. Bỏ cấp huyện'),
  (3275, 18, '31942', 34, '96', 'Phường Giá Rai', 'phuonggiarai', 'Phường', 9.274800, 105.409000, NULL, 'Đổi tên từ Phường 1 (thị xã Giá Rai) thành phường Giá Rai, hợp nhất Phường 1 (thị xã Giá Rai), phường Hộ Phòng, xã Phong Thạnh và xã Phong Thạnh A. Bỏ cấp huyện'),
  (3276, 19, '31951', 34, '96', 'Phường Láng Tròn', 'phuonglangtron', 'Phường', 9.296200, 105.475000, NULL, 'Hợp nhất phường Láng Tròn, xã Phong Tân và xã Phong Thạnh Đông . Bỏ cấp huyện'),
  (3277, 20, '31957', 34, '96', 'Xã Phong Thạnh', 'xaphongthanh', 'Xã', 9.234300, 105.315000, NULL, 'Đổi tên từ xã Tân Phong thành xã Phong Thạnh, hợp nhất xã Tân Thạnh, Phong Thạnh Tây và Tân Phong. Bỏ cấp huyện'),
  (3278, 21, '31972', 34, '96', 'Xã Gành Hào', 'xaganhhao', 'Xã', 9.088500, 105.428000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Gành Hào thành xã Gành Hào, hợp nhất thị trấn Gành Hào và xã Long Điền Tây. Bỏ cấp huyện'),
  (3279, 22, '31975', 34, '96', 'Xã Đông Hải', 'xadonghai', 'Xã', 9.181700, 105.532000, NULL, 'Đổi tên từ xã Long Điền Đông thành xã Đông Hải, hợp nhất xã Long Điền Đông và xã Long Điền Đông A. Bỏ cấp huyện'),
  (3280, 23, '31985', 34, '96', 'Xã Long Điền', 'xalongdien', 'Xã', 9.161600, 105.463000, NULL, 'Đổi tên từ xã Điền Hải thành xã Long Điền, hợp nhất xã Điền Hải và xã Long Điền. Bỏ cấp huyện'),
  (3281, 24, '31988', 34, '96', 'Xã An Trạch', 'xaantrach', 'Xã', 9.167700, 105.360000, NULL, 'Đổi tên từ xã An Trạch A thành xã An Trạch, hợp nhất xã An Trạch A và xã An Trạch. Bỏ cấp huyện'),
  (3282, 25, '31993', 34, '96', 'Xã Định Thành', 'xadinhthanh', 'Xã', 9.097800, 105.364000, NULL, 'Hợp nhất xã An Phúc, Định Thành A và Định Thành. Bỏ cấp huyện'),
  (3283, 26, '32002', 34, '96', 'Phường An Xuyên', 'phuonganxuyen', 'Phường', 9.224600, 105.178000, NULL, 'Đổi tên từ Phường 2 (thành phố Cà Mau) thành Phường An Xuyên, hợp nhất Phường 1, Phường 2 (thành phố Cà Mau), Phường 9, phường Tân Xuyên và xã An Xuyên. Bỏ cấp huyện'),
  (3284, 27, '32014', 34, '96', 'Phường Lý Văn Lâm', 'phuonglyvanlam', 'Phường', 9.164500, 105.125000, NULL, 'Đổi tên từ Phường 8 (thành phố Cà Mau) thành Phường Lý Văn Lâm, hợp nhất Phường 8 (thành phố Cà Mau), xã Lý Văn Lâm và phần còn lại của xã Lợi An. Bỏ cấp huyện'),
  (3285, 28, '32025', 34, '96', 'Phường Tân Thành', 'phuongtanthanh', 'Phường', 9.186900, 105.216000, NULL, 'Hợp nhất Phường 5 (thành phố Cà Mau), phường Tân Thành, xã Tân Thành và một phần của Phường 6, Phường 7 (thành phố Cà Mau), xã Định Bình, xã Tắc Vân . Bỏ cấp huyện'),
  (3286, 29, '32041', 34, '96', 'Phường Hòa Thành', 'phuonghoathanh', 'Phường', 9.130200, 105.207000, NULL, 'Đổi loại hình, đổi tên từ xã Hòa Tân thành phường Hòa Thành, hợp nhất xã Hòa Tân, xã Hòa Thành và phần còn lại của Phường 6 và Phường 7 (thành phố Cà Mau), xã Tắc Vân, xã Định Bình. Bỏ cấp huyện'),
  (3287, 30, '32044', 34, '96', 'Xã Nguyễn Phích', 'xanguyenphich', 'Xã', 9.465800, 104.974000, NULL, 'Đổi loại hình, đổi tên từ thị trấn U Minh thành xã Nguyễn Phích, hợp nhất thị trấn U Minh, một phần của xã Nguyễn Phích và phần còn lại của xã Khánh Thuận. Bỏ cấp huyện'),
  (3288, 31, '32047', 34, '96', 'Xã U Minh', 'xauminh', 'Xã', 9.435200, 104.875000, NULL, 'Đổi tên từ xã Khánh Hòa thành xã U Minh, hợp nhất xã Khánh Tiến, xã Khánh Hòa và một phần của xã Khánh Thuận, xã Khánh Lâm . Bỏ cấp huyện'),
  (3289, 32, '32059', 34, '96', 'Xã Khánh An', 'xakhanhan', 'Xã', 9.257100, 105.012000, NULL, 'Hợp nhất xã Khánh An và phần còn lại của xã Nguyễn Phích. Bỏ cấp huyện'),
  (3290, 33, '32062', 34, '96', 'Xã Khánh Lâm', 'xakhanhlam', 'Xã', 9.335200, 104.913000, NULL, 'Đổi tên từ xã Khánh Hội thành xã Khánh Lâm, hợp nhất xã Khánh Hội, một phần của xã Nguyễn Phích và phần còn lại xã Khánh Lâm. Bỏ cấp huyện'),
  (3291, 34, '32065', 34, '96', 'Xã Thới Bình', 'xathoibinh', 'Xã', 9.340400, 105.116000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Thới Bình thành xã Thới Bình, hợp nhất thị trấn Thới Bình và xã Thới Bình. Bỏ cấp huyện'),
  (3292, 35, '32069', 34, '96', 'Xã Biển Bạch', 'xabienbach', 'Xã', 9.466000, 105.061000, 'Tan Bang commune', 'Đổi tên từ xã Tân Bằng thành xã Biển Bạch, hợp nhất xã Tân Bằng, Biển Bạch Đông và Biển Bạch. Bỏ cấp huyện'),
  (3293, 36, '32071', 34, '96', 'Xã Trí Phải', 'xatriphai', 'Xã', 9.399500, 105.192000, NULL, 'Hợp nhất xã Trí Lực, Tân Phú và Trí Phải. Bỏ cấp huyện'),
  (3294, 37, '32083', 34, '96', 'Xã Tân Lộc', 'xatanloc', 'Xã', 9.292600, 105.225000, NULL, 'Đổi tên từ xã Tân Lộc Bắc thành xã Tân Lộc, hợp nhất xã Tân Lộc Bắc, Tân Lộc Đông và Tân Lộc. Bỏ cấp huyện'),
  (3295, 38, '32092', 34, '96', 'Xã Hồ Thị Kỷ', 'xahothiky', 'Xã', 9.261000, 105.118000, NULL, 'Giữ nguyên không sắp xếp. Bỏ cấp huyện'),
  (3296, 39, '32095', 34, '96', 'Xã Trần Văn Thời', 'xatranvanthoi', 'Xã', 9.079100, 104.946000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Trần Văn Thời thành xã Trần Văn Thời, hợp nhất thị trấn Trần Văn Thời, xã Khánh Lộc, xã Phong Lạc, một phần xã Lợi An, xã Trần Hợi và phần còn lại của xã Phong Điền. Bỏ cấp huyện'),
  (3297, 40, '32098', 34, '96', 'Xã Sông Đốc', 'xasongdoc', 'Xã', 9.023200, 104.846000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Sông Đốc thành xã Sông Đốc, hợp nhất thị trấn Sông Đốc (bao gồm cụm đảo Hòn Chuối) và một phần của xã Phong Điền. Bỏ cấp huyện'),
  (3298, 41, '32104', 34, '96', 'Xã Đá Bạc', 'xadabac', 'Xã', 9.213000, 104.891000, NULL, 'Đổi tên xã Khánh Bình Tây thành xã Đá Bạc, hợp nhất xã Khánh Bình Tây (bao gồm Hòn Đá Bạc), xã Khánh Bình Tây Bắc và một phần của xã Trần Hợi . Bỏ cấp huyện'),
  (3299, 42, '32110', 34, '96', 'Xã Khánh Bình', 'xakhanhbinh', 'Xã', 9.151900, 105.018000, NULL, 'Hợp nhất xã Khánh Bình Đông và xã Khánh Bình. Bỏ cấp huyện'),
  (3300, 43, '32119', 34, '96', 'Xã Khánh Hưng', 'xakhanhhung', 'Xã', 9.108600, 104.867000, NULL, 'Đổi tên từ xã Khánh Hải thành xã Khánh Hưng, hợp nhất xã Khánh Hải và xã Khánh Hưng . Bỏ cấp huyện'),
  (3301, 44, '32128', 34, '96', 'Xã Cái Nước', 'xacainuoc', 'Xã', 8.916400, 105.027000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Cái Nước thành xã Cái Nước, hợp nhất thị trấn Cái Nước, xã Trần Thới, phần còn lại của xã Đông Thới, xã Đông Hưng và phần còn lại của xã Tân Hưng Đông . Bỏ cấp huyện'),
  (3302, 45, '32134', 34, '96', 'Xã Lương Thế Trân', 'xaluongthetran', 'Xã', 9.105800, 105.076000, NULL, 'Đổi tên từ Xã Phú Hưng thành xã Lương Thế Trân, hợp nhất xã Thạnh Phú, Phú Hưng, Lương Thế Trân và một phần của xã Lợi An. Bỏ cấp huyện'),
  (3303, 46, '32137', 34, '96', 'Xã Tân Hưng', 'xatanhung', 'Xã', 9.011600, 105.088000, NULL, 'Hợp nhất xã Tân Hưng, một phần của các xã Đông Hưng, Đông Thới và Hòa Mỹ. Bỏ cấp huyện'),
  (3304, 47, '32140', 34, '96', 'Xã Hưng Mỹ', 'xahungmy', 'Xã', 9.006000, 105.012000, NULL, 'Hợp nhất xã Hưng Mỹ, một phần của xã Tân Hưng Đông và phần còn lại của xã Hòa Mỹ. Bỏ cấp huyện'),
  (3305, 48, '32152', 34, '96', 'Xã Đầm Dơi', 'xadamdoi', 'Xã', 8.963000, 105.198000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Đầm Dơi thành xã Đầm Dơi, hợp nhất thị trấn Đầm Dơi, xã Tân Duyệt, xã Tân Dân và phần còn lại của xã Tạ An Khương . Bỏ cấp huyện'),
  (3306, 49, '32155', 34, '96', 'Xã Tạ An Khương', 'xataankhuong', 'Xã', 9.047500, 105.231000, NULL, 'Hợp nhất xã Tạ An Khương Đông, xã Tạ An Khương Nam và một phần xã Tạ An Khương. Bỏ cấp huyện'),
  (3307, 50, '32161', 34, '96', 'Xã Trần Phán', 'xatranphan', 'Xã', 9.008100, 105.142000, NULL, 'Hợp nhất xã Tân Trung và xã Trần Phán. Bỏ cấp huyện'),
  (3308, 51, '32167', 34, '96', 'Xã Tân Thuận', 'xatanthuan', 'Xã', 9.019300, 105.330000, NULL, 'Hợp nhất xã Tân Đức và xã Tân Thuận. Bỏ cấp huyện'),
  (3309, 52, '32182', 34, '96', 'Xã Quách Phẩm', 'xaquachpham', 'Xã', 8.893600, 105.108000, NULL, 'Hợp nhất xã Quách Phẩm Bắc và xã Quách Phẩm . Bỏ cấp huyện'),
  (3310, 53, '32185', 34, '96', 'Xã Thanh Tùng', 'xathanhtung', 'Xã', 8.880900, 105.185000, NULL, 'Hợp nhất xã Ngọc Chánh và xã Thanh Tùng. Bỏ cấp huyện'),
  (3311, 54, '32188', 34, '96', 'Xã Tân Tiến', 'xatantien', 'Xã', 8.908800, 105.304000, NULL, 'Đổi tên từ xã Nguyễn Huân thành xã Tân Tiến, hợp nhất xã Nguyễn Huân và xã Tân Tiến. Bỏ cấp huyện'),
  (3312, 55, '32191', 34, '96', 'Xã Năm Căn', 'xanamcan', 'Xã', 8.809600, 105.036000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Năm Căn thành xã Năm Căn, hợp nhất xã Hàng Vịnh, phần còn lại của thị trấn Năm Căn, xã Hàm Rồng . Bỏ cấp huyện'),
  (3313, 56, '32201', 34, '96', 'Xã Đất Mới', 'xadatmoi', 'Xã', 8.760100, 104.925000, 'Lam Hai commune', 'Đổi tên từ xã Lâm Hải thành xã Đất Mới, hợp nhất xã Lâm Hải, xã Đất Mới, một phần của thị trấn Năm Căn, xã Hàm Rồng và phần còn lại của xã Viên An. Bỏ cấp huyện'),
  (3314, 57, '32206', 34, '96', 'Xã Tam Giang', 'xatamgiang', 'Xã', 8.803200, 105.127000, NULL, 'Hợp nhất xã Hiệp Tùng, Tam Giang Đông và Tam Giang . Bỏ cấp huyện'),
  (3315, 58, '32212', 34, '96', 'Xã Cái Đôi Vàm', 'xacaidoivam', 'Xã', 8.828800, 104.831000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Cái Đôi Vàm thành xã Cái Đôi Vàm, hợp nhất thị trấn Cái Đôi Vàm và xã Nguyễn Việt Khái . Bỏ cấp huyện'),
  (3316, 59, '32214', 34, '96', 'Xã Phú Mỹ', 'xaphumy', 'Xã', 8.963600, 104.925000, 'Phu Thuan Commune', 'Đổi tên từ xã Phú Thuận thành xã Phú Mỹ, hợp nhất xã Phú Thuận, xã Phú Mỹ và một phần của xã Hòa Mỹ . Bỏ cấp huyện'),
  (3317, 60, '32218', 34, '96', 'Xã Phú Tân', 'xaphutan', 'Xã', 8.928500, 104.846000, NULL, 'Hợp nhất xã Tân Hải và xã Phú Tân. Bỏ cấp huyện'),
  (3318, 61, '32227', 34, '96', 'Xã Nguyễn Việt Khái', 'xanguyenvietkhai', 'Xã', 8.869100, 104.930000, NULL, 'Đổi tên từ xã Tân Hưng Tây thành xã Nguyễn Việt Khái, hợp nhất xã Tân Hưng Tây, Rạch Chèo và Việt Thắng . Bỏ cấp huyện'),
  (3319, 62, '32236', 34, '96', 'Xã Tân Ân', 'xatanan', 'Xã', 8.727700, 105.078000, NULL, 'Đổi tên xã Tân Ân Tây thành xã Tân Ân, hợp nhất xã Tam Giang Tây và xã Tân Ân Tây. Bỏ cấp huyện'),
  (3320, 63, '32244', 34, '96', 'Xã Phan Ngọc Hiển', 'xaphanngochien', 'Xã', 8.646200, 104.943000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Rạch Gốc thành xã Phan Ngọc Hiển, hợp nhất thị trấn Rạch Gốc, xã Viên An Đông và một phần của xã Tân Ân. Bỏ cấp huyện'),
  (3321, 64, '32248', 34, '96', 'Xã Đất Mũi', 'xadatmui', 'Xã', 8.637000, 104.820000, NULL, 'Hợp nhất xã Đất Mũi, một phần của xã Viên An và phần còn lại của xã Tân Ân . Bỏ cấp huyện')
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
