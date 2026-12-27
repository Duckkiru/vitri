-- Data for Tỉnh Lai Châu (id: 5, code: 12) | 38 wards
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
  (5, '12', 'Tỉnh Lai Châu', 'tinhlaichau')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (352, 1, '03388', 5, '12', 'Phường Đoàn Kết', 'phuongdoanket', 'Phường', 22.441200, 103.397000, NULL, 'Đổi tên từ phường Quyết Tiến thành phường Đoàn Kết, hợp nhất phường Đoàn Kết, phường Quyết Tiến, phường Quyết Thắng, xã Lản Nhì Thàng, xã Sùng Phài. Bỏ cấp huyện'),
  (353, 2, '03390', 5, '12', 'Xã Bình Lư', 'xabinhlu', 'Xã', 22.353200, 103.678000, 'Tam Đường town', 'Đổi loại hình, đổi tên thành xã Bình Lư, hợp nhất Thị trấn Tam Đường, xã Sơn Bình, xã Bình Lư. Bỏ cấp huyện'),
  (354, 3, '03394', 5, '12', 'Xã Sin Suối Hồ', 'xasinsuoiho', 'Xã', 22.520700, 103.492000, NULL, 'Đổi tên từ xã Thèn Sin thành xã Sin Suối Hồ, hợp nhất xã Nậm Xe, xã Thèn Si và xã Sin Suối Hồ. Bỏ cấp huyện'),
  (355, 4, '03405', 5, '12', 'Xã Tả Lèng', 'xataleng', 'Xã', 22.400900, 103.558000, NULL, 'Đổi tên từ xã Giang Ma thành xã Tả Lèng, hợp nhất xã Giang Ma, xã Hồ Thầu, xã Tả Lèng. Bỏ cấp huyện'),
  (356, 5, '03408', 5, '12', 'Phường Tân Phong', 'phuongtanphong', 'Phường', 22.353400, 103.485000, NULL, 'Đổi tên từ phường Đông Phong thành phường Tân Phong, hợp nhất phường Tân Phong, xã San Thàng, xã Nùng Nàng, xã Bản Giang. Bỏ cấp huyện'),
  (357, 6, '03424', 5, '12', 'Xã Bản Bo', 'xabanbo', 'Xã', 22.284600, 103.697000, NULL, 'Hợp nhất xã Nà Tăm, xã Bản Bo. Bỏ cấp huyện'),
  (358, 7, '03430', 5, '12', 'Xã Khun Há', 'xakhunha', 'Xã', 22.258100, 103.583000, NULL, 'Hợp nhất xã Bản Hon, xã Khun Há. Bỏ cấp huyện'),
  (359, 8, '03433', 5, '12', 'Xã Bum Tở', 'xabumto', 'Xã', 22.340700, 102.791000, NULL, 'Đổi loại hình, đổi tên thành xã Bum Tở, hợp nhất thị trấn Mường Tè, xã Can Hồ, xã Bum Tở. Bỏ cấp huyện'),
  (360, 9, '03434', 5, '12', 'Xã Nậm Hàng', 'xanamhang', 'Xã', 22.145000, 103.019000, NULL, 'Đổi loại hình, đổi tên thành xã Nậm Hàng, hợp nhất thị trấn Nậm Nhùn, xã Nậm Manh, xã Nậm Hàng. Bỏ cấp huyện'),
  (361, 10, '03439', 5, '12', 'Xã Thu Lũm', 'xathulum', 'Xã', 22.647400, 102.448000, NULL, 'Đổi tên từ xã Ka Lăng thành xã Thu Lũm, hợp nhất xã Ka Lăng, xã Thu Lũm. Bỏ cấp huyện'),
  (362, 11, '03442', 5, '12', 'Xã Pa Ủ', 'xapau', 'Xã', 22.625200, 102.649000, NULL, 'Hợp nhất xã Tá Bạ, xã Pa Ủ. Bỏ cấp huyện'),
  (363, 12, '03445', 5, '12', 'Xã Mường Tè', 'xamuongte', 'Xã', 22.482000, 102.630000, NULL, 'Hợp nhất xã Nậm Khao, xã Mường Tè. Bỏ cấp huyện'),
  (364, 13, '03451', 5, '12', 'Xã Mù Cả', 'xamuca', 'Xã', 22.484400, 102.459000, NULL, 'Giữ nguyên, không thực hiện sắp xếp. Bỏ cấp huyện'),
  (365, 14, '03460', 5, '12', 'Xã Hua Bum', 'xahuabum', 'Xã', 22.356500, 102.980000, NULL, 'Hợp nhất xã Vàng San, xã Hua Bum. Bỏ cấp huyện'),
  (366, 15, '03463', 5, '12', 'Xã Tà Tổng', 'xatatong', 'Xã', 22.323300, 102.604000, NULL, 'Giữ nguyên, không thực hiện sắp xếp. Bỏ cấp huyện'),
  (367, 16, '03466', 5, '12', 'Xã Bum Nưa', 'xabumnua', 'Xã', 22.492500, 102.850000, NULL, 'Hợp nhất xã Pa Vệ Sủ, xã Bum Nưa. Bỏ cấp huyện'),
  (368, 17, '03472', 5, '12', 'Xã Mường Mô', 'xamuongmo', 'Xã', 22.150200, 102.868000, NULL, 'Hợp nhất xã Nậm Chà, xã Mường Mô. Bỏ cấp huyện'),
  (369, 18, '03478', 5, '12', 'Xã Sìn Hồ', 'xasinho', 'Xã', 22.326300, 103.226000, NULL, 'Đổi loại hình, hợp nhất thị trấn Sìn Hồ, xã Sà Dề Phìn, xã Phăng Sô Lin, xã Tả Phìn. Bỏ cấp huyện'),
  (370, 19, '03487', 5, '12', 'Xã Lê Lợi', 'xaleloi', 'Xã', 22.169900, 103.154000, NULL, 'Đổi tên từ xã Chăn Nưa thành xã Lê Lợi, hợp nhất xã Nậm Pì, xã Pú Đao, xã Lê Lợi, xã Chăn Nưa. Bỏ cấp huyện'),
  (371, 20, '03503', 5, '12', 'Xã Pa Tần', 'xapatan', 'Xã', 22.415000, 103.123000, NULL, 'Đổi tên từ xã Trung Chải thành xã Pa Tần, hợp nhất xã Nậm Ban, xã Trung Chải, xã Pa Tần. Bỏ cấp huyện'),
  (372, 21, '03508', 5, '12', 'Xã Hồng Thu', 'xahongthu', 'Xã', 22.420300, 103.322000, NULL, 'Đổi tên từ xã Ma Quai thành xã Hồng Thu, hợp nhất xã Phìn Hồ, xã Ma Quai, xã Hồng Thu. Bỏ cấp huyện'),
  (373, 22, '03517', 5, '12', 'Xã Nậm Tăm', 'xanamtam', 'Xã', 22.292900, 103.382000, NULL, 'Hợp nhất xã Lùng Thàng, xã Nậm Cha, xã Nậm Tăm. Bỏ cấp huyện'),
  (374, 23, '03529', 5, '12', 'Xã Tủa Sín Chải', 'xatuasinchai', 'Xã', 22.200500, 103.273000, NULL, 'Đổi tên từ xã Làng Mô thành xã Tủa Sín Chải, hợp nhất xã Làng Mô, xã Tả Ngảo, xã Tủa Sín Chải. Bỏ cấp huyện'),
  (375, 24, '03532', 5, '12', 'Xã Pu Sam Cáp', 'xapusamcap', 'Xã', 22.226300, 103.493000, NULL, 'Đổi tên từ xã Noong Hẻo thành xã Pu Sam Cáp, hợp nhất xã Pa Khóa, xã Noong Hẻo, xã Pu Sam Cáp. Bỏ cấp huyện'),
  (376, 25, '03538', 5, '12', 'Xã Nậm Mạ', 'xanamma', 'Xã', 22.151600, 103.425000, NULL, 'Đổi tên từ xã Căn Co thành xã Nậm Mạ, hợp nhất xã Căn Co, xã Nậm Mạ. Bỏ cấp huyện'),
  (377, 26, '03544', 5, '12', 'Xã Nậm Cuổi', 'xanamcuoi', 'Xã', 22.073500, 103.503000, NULL, 'Hợp nhất xã Nậm Hăn, xã Nậm Cuổi. Bỏ cấp huyện'),
  (378, 27, '03549', 5, '12', 'Xã Phong Thổ', 'xaphongtho', 'Xã', 22.529600, 103.269000, 'Phong Thổ town', 'Đổi loại hình, hợp nhất thị trấn Phong Thổ, xã Huổi Luông, xã Ma Li Pho, xã Mường So. Bỏ cấp huyện'),
  (379, 28, '03562', 5, '12', 'Xã Sì Lở Lầu', 'xasilolau', 'Xã', 22.754700, 103.360000, NULL, 'Đổi tên từ xã Vàng Ma Chải thành xã Sì Lở Lầu, hợp nhất xã Vàng Ma Chải, xã Mồ Sì San, xã Pa Vây Sử, xã Sì Lở Lầu. Bỏ cấp huyện'),
  (380, 29, '03571', 5, '12', 'Xã Dào San', 'xadaosan', 'Xã', 22.663700, 103.361000, NULL, 'Hợp nhất xã Tung Qua Lìn, xã Mù Sang, xã Dào San. Bỏ cấp huyện'),
  (381, 30, '03583', 5, '12', 'Xã Khổng Lào', 'xakhonglao', 'Xã', 22.593500, 103.372000, NULL, 'Hợp nhất xã Hoang Thèn, xã Bản Lang, xã Khổng Lào. Bỏ cấp huyện'),
  (382, 31, '03595', 5, '12', 'Xã Than Uyên', 'xathanuyen', 'Xã', 21.957000, 103.884000, NULL, 'Đổi loại hình, hợp nhất Thị trấn Than Uyên, xã Mường Than, xã Hua Nà, xã Mường Cang. Bỏ cấp huyện'),
  (383, 32, '03598', 5, '12', 'Xã Tân Uyên', 'xatanuyen', 'Xã', 22.143300, 103.751000, NULL, 'Đổi loại hình, hợp nhất Thị trấn Tân Uyên, xã Trung Đồng, xã Thân Thuộc, xã Nậm Cần. Bỏ cấp huyện'),
  (384, 33, '03601', 5, '12', 'Xã Mường Khoa', 'xamuongkhoa', 'Xã', 22.177300, 103.654000, NULL, 'Hợp nhất xã Phúc Khoa, xã Mường Khoa. Bỏ cấp huyện'),
  (385, 34, '03613', 5, '12', 'Xã Nậm Sỏ', 'xanamso', 'Xã', 22.085000, 103.596000, NULL, 'Hợp nhất xã Tà Mít, xã Nậm Sỏ. Bỏ cấp huyện'),
  (386, 35, '03616', 5, '12', 'Xã Pắc Ta', 'xapacta', 'Xã', 22.099200, 103.859000, NULL, 'Hơp nhất xã Hố Mít, xã Pắc Ta. Bỏ cấp huyện'),
  (387, 36, '03618', 5, '12', 'Xã Mường Than', 'xamuongthan', 'Xã', 22.019800, 103.861000, NULL, 'Đổi tên từ xã Phúc Than thành xã Mường Than, hợp nhất xã Phúc Than, xã Mường Mít. Bỏ cấp huyện'),
  (388, 37, '03637', 5, '12', 'Xã Mường Kim', 'xamuongkim', 'Xã', 21.880900, 103.798000, NULL, 'Hợp nhất xã Tà Mung, xã Tà Hừa, xã Pha Mu, xã Mường Kim. Bỏ cấp huyện'),
  (389, 38, '03640', 5, '12', 'Xã Khoen On', 'xakhoenon', 'Xã', 21.768600, 103.854000, NULL, 'Đổi tên từ xã Ta Gia thành xã Khoen On, hợp nhất xã Tà Gia, xã Khoen On. Bỏ cấp huyện')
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
