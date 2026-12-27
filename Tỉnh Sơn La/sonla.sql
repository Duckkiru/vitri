-- Data for Tỉnh Sơn La (id: 6, code: 14) | 75 wards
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
  (6, '14', 'Tỉnh Sơn La', 'tinhsonla')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (390, 1, '03646', 6, '14', 'Phường Tô Hiệu', 'phuongtohieu', 'Phường', 21.327300, 103.921000, NULL, 'đổi tên phường Chiềng Lề thành phường Tô Hiệu, hợp nhất các phường Quyết Thắng, Tô Hiệu, Quyết Tâm, Chiềng lề. Bỏ cấp huyện'),
  (391, 2, '03664', 6, '14', 'Phường Chiềng An', 'phuongchiengan', 'Phường', 21.385600, 103.895000, NULL, 'Đổi loại hình, đổi tên từ xã Chiềng Xôm thành phường Chiềng An, hợp nhất Xã Chiềng Xôm, Xã Chiềng Đen, Phường Chiềng An. Bỏ cấp huyện'),
  (392, 3, '03670', 6, '14', 'Phường Chiềng Cơi', 'phuongchiengcoi', 'Phường', 21.297600, 103.876000, NULL, 'Hợp nhất xã Hua La, Chiềng Cọ và Phường Chiềng Cơi thành phường Chiềng Cơi . Bỏ cấp huyện'),
  (393, 4, '03679', 6, '14', 'Phường Chiềng Sinh', 'phuongchiengsinh', 'Phường', 21.305200, 103.978000, NULL, 'Hợp nhất Phường Chiềng sinh và Xã Chiềng Ngần thành Phường Chiềng Sinh . Bỏ cấp huyện'),
  (394, 5, '03688', 6, '14', 'Xã Mường Chiên', 'xamuongchien', 'Xã', 21.913500, 103.596000, NULL, 'Hợp nhất xã Chiềng Khay, Cà Nàng, Mường Chiên thành xã Mường Chiên. Bỏ cấp huyện'),
  (395, 6, '03694', 6, '14', 'Xã Mường Giôn', 'xamuonggion', 'Xã', 21.773000, 103.675000, NULL, 'Hợp nhất xã Mường Giôn và xã Pá Ma Pha Kinh thành xã Mường Giôn. Bỏ cấp huyện'),
  (396, 7, '03703', 6, '14', 'Xã Quỳnh Nhai', 'xaquynhnhai', 'Xã', 21.643600, 103.662000, NULL, 'Đổi loại hình, Hợp nhất Thị Trấn Mường Giàng, Xã Chiềng Bằng, Chiềng Khoang, Chiềng Ơn thành Xã Quỳnh Nhai. Bỏ cấp huyện'),
  (397, 8, '03712', 6, '14', 'Xã Mường Sại', 'xamuongsai', 'Xã', 21.594000, 103.741000, NULL, 'Hợp nhất xã Mường Sại, xã Nặm Ét thành xã Mường Sại. Bỏ cấp huyện'),
  (398, 9, '03721', 6, '14', 'Xã Thuận Châu', 'xathuanchau', 'Xã', 21.451000, 103.698000, NULL, 'Thay đổi loại hình, Hợp nhất Thị trấn Thuận Châu, xã Phổng Ly, xã Thôm Mòn, xã Tông Lạnh, xã Chiềng Pấc thành xã Thuận Châu. Bỏ cấp huyện'),
  (399, 10, '03724', 6, '14', 'Xã Bình Thuận', 'xabinhthuan', 'Xã', 21.567100, 103.604000, NULL, 'Hợp nhất xã Phổng Lái, xã Chiềng Pha thành xã Bình Thuận. Bỏ cấp huyện'),
  (400, 11, '03727', 6, '14', 'Xã Mường É', 'xamuonge', 'Xã', 21.499500, 103.560000, NULL, 'Hợp nhất xã Mường É, Phổng Lập thành xã Mường É. Bỏ cấp huyện'),
  (401, 12, '03754', 6, '14', 'Xã Chiềng La', 'xachiengla', 'Xã', 21.487200, 103.754000, NULL, 'Hợp nhất Xã Chiềng La, Chiềng Ngàm, Noong Lay, Tông Cọ thành xã Chiềng La. Bỏ cấp huyện'),
  (402, 13, '03757', 6, '14', 'Xã Mường Khiêng', 'xamuongkhieng', 'Xã', 21.487800, 103.879000, NULL, 'Hợp nhất xã Mường Khiêng, Bó Mười, Liệp Tè thành xã Mường Khiêng. Bỏ cấp huyện'),
  (403, 14, '03760', 6, '14', 'Xã Mường Bám', 'xamuongbam', 'Xã', 21.381700, 103.390000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (404, 15, '03763', 6, '14', 'Xã Long Hẹ', 'xalonghe', 'Xã', 21.430400, 103.499000, NULL, 'Hợp nhất xã Long Hẹ, É Tòng thành xã Long Hẹ. Bỏ cấp huyện'),
  (405, 16, '03781', 6, '14', 'Xã Co Mạ', 'xacoma', 'Xã', 21.325100, 103.530000, NULL, 'Hợp nhất xã Co Mạ, Co Tòng, Pá Lông thành xã Co Mạ. Bỏ cấp huyện'),
  (406, 17, '03784', 6, '14', 'Xã Nậm Lầu', 'xanamlau', 'Xã', 21.343900, 103.685000, NULL, 'Hợp nhất xã Nậm Lầu, Púng Tra, Chiềng Bôm thành xã Nậm Lầu. Bỏ cấp huyện'),
  (407, 18, '03799', 6, '14', 'Xã Muổi Nọi', 'xamuoinoi', 'Xã', 21.253000, 103.785000, NULL, 'Hợp nhất xã Muổi Nọi, Bảm Lầm, Bon Phặng thành xã Muổi Nọi. Bỏ cấp huyện'),
  (408, 19, '03808', 6, '14', 'Xã Mường La', 'xamuongla', 'Xã', 21.540600, 104.050000, NULL, 'Thay đổi loại hình, Hợp nhất thị trấn Ít Ong, xã Năm Păm, Xã Chiềng San, xã Chiềng Muôn, Xã Mường Trai, Xã Pi Toong thành Xã Mường La. Bỏ cấp huyện'),
  (409, 20, '03814', 6, '14', 'Xã Chiềng Lao', 'xachienglao', 'Xã', 21.636000, 103.904000, NULL, 'hợp nhất xã Chiềng Lao, Nậm Giôn, Hua Trai thành xã Chiềng Lao. Bỏ cấp huyện'),
  (410, 21, '03820', 6, '14', 'Xã Ngọc Chiến', 'xangocchien', 'Xã', 21.614900, 104.216000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (411, 22, '03847', 6, '14', 'Xã Mường Bú', 'xamuongbu', 'Xã', 21.409200, 104.045000, NULL, 'hợp nhất xã Mường Bú, Tạ Bú, Mường Chùm thành xã Mường Bú. Bỏ cấp huyện'),
  (412, 23, '03850', 6, '14', 'Xã Chiềng Hoa', 'xachienghoa', 'Xã', 21.460300, 104.204000, NULL, 'Hợp nhất xã Chiềng Hoa, Chiềng Công, Chiềng Ân thành xã Chiềng Hoa. Bỏ cấp huyện'),
  (413, 24, '03856', 6, '14', 'Xã Bắc Yên', 'xabacyen', 'Xã', 21.206900, 104.439000, NULL, 'Thay đổi loại hình, Hợp nhất Thị trấn Bắc Yên, xã Phiêng Ban, xã Hồng Ngài, xã Song Pe thành xã Bắc Yên. Bỏ cấp huyện'),
  (414, 25, '03862', 6, '14', 'Xã Xím Vàng', 'xaximvang', 'Xã', 21.358400, 104.320000, NULL, 'Hợp nhất xã Xím Vàng, Hang CHú thành xã Xím Vàng. Bỏ cấp huyện'),
  (415, 26, '03868', 6, '14', 'Xã Tà Xùa', 'xataxua', 'Xã', 21.311900, 104.470000, NULL, 'Hợp nhất xã Tà Xùa, Hàng Đồng, Làng Chiếu thành xã Tà Xùa. Bỏ cấp huyện'),
  (416, 27, '03871', 6, '14', 'Xã Pắc Ngà', 'xapacnga', 'Xã', 21.323100, 104.220000, NULL, 'Hợp nhất xã Pắc Ngà, xã Chim Vàn thành xã Pắc Ngà. Bỏ cấp huyện'),
  (417, 28, '03880', 6, '14', 'Xã Tạ Khoa', 'xatakhoa', 'Xã', 21.165000, 104.336000, NULL, 'Hợp nhất xã Tạ Khoa, Mường Khoa, Hua Nhàn thành xã Tạ Khoa. Bỏ cấp huyện'),
  (418, 29, '03892', 6, '14', 'Xã Chiềng Sại', 'xachiengsai', 'Xã', 21.074500, 104.474000, NULL, 'Hợp nhất xã Phiềng Côn, Chiềng Sại thành xã Chiềng Sại. Bỏ cấp huyện'),
  (419, 30, '03901', 6, '14', 'Xã Suối Tọ', 'xasuoito', 'Xã', 21.326800, 104.599000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (420, 31, '03907', 6, '14', 'Xã Mường Cơi', 'xamuongcoi', 'Xã', 21.315000, 104.740000, NULL, 'Hợp nhất xã Mường Cơi, xã Mường Thải, Xã Tân Lang thành xã Mường Cơi. Bỏ cấp huyện'),
  (421, 32, '03910', 6, '14', 'Xã Phù Yên', 'xaphuyen', 'Xã', 21.243300, 104.656000, NULL, 'Thay đổi loại hình, Hợp nhất Thị Trấn Quang Huy, xã Huy Hạ, xã Huy Tường, xã Huy Tân, xã Huy Thượng thành xã Phù Yên. Bỏ cấp huyện'),
  (422, 33, '03922', 6, '14', 'Xã Gia Phù', 'xagiaphu', 'Xã', 21.191400, 104.561000, NULL, 'Hợp nhất xã Gia Phù, Tường Phù, Suối Báu, Sập Xa thành xã Gia Phù. Bỏ cấp huyện'),
  (423, 34, '03943', 6, '14', 'Xã Mường Bang', 'xamuongbang', 'Xã', 21.168000, 104.806000, NULL, 'Hợp nhất xã Mường Bang, Mường Lang, Mường Do thành xã Mường Bang. Bỏ cấp huyện'),
  (424, 35, '03958', 6, '14', 'Xã Tường Hạ', 'xatuongha', 'Xã', 21.146100, 104.676000, NULL, 'Hợp nhất xã Tường Hạ, Tường Thượng, Tường Tiến, Tường Phong thành xã Tường Hạ. Bỏ cấp huyện'),
  (425, 36, '03961', 6, '14', 'Xã Kim Bon', 'xakimbon', 'Xã', 21.104600, 104.588000, NULL, 'Hợp nhất xã Kim Bon, xã Đá Đỏ thành xã Kim Bon. Bỏ cấp huyện'),
  (426, 37, '03970', 6, '14', 'Xã Tân Phong', 'xatanphong', 'Xã', 21.086200, 104.733000, NULL, 'Hợp nhất xã Tân Phong, xã Bắc Phong, xã Nam Phong thành xã Tân Phong. Bỏ cấp huyện'),
  (427, 38, '03979', 6, '14', 'Phường Mộc Sơn', 'phuongmocson', 'Phường', 20.828600, 104.626000, NULL, 'Hợp nhất Phường Mộc Sơn, Phường Đông Sang thành Phường Mộc Sơn. Bỏ cấp huyện'),
  (428, 39, '03980', 6, '14', 'Phường Mộc Châu', 'phuongmocchau', 'Phường', 20.892000, 104.564000, NULL, 'Hợp nhất phường Mộc Lỵ, Phường Mười Sang và Xã Chiềng Hắc thành Phường Mộc Lỵ. Bỏ cấp huyện'),
  (429, 40, '03982', 6, '14', 'Phường Thảo Nguyên', 'phuongthaonguyen', 'Phường', 20.872200, 104.687000, NULL, 'Hợp nhất Phường Thảo Nguyên, phường Cờ Đở thành phường Thảo Nguyên . Bỏ cấp huyện'),
  (430, 41, '03985', 6, '14', 'Xã Chiềng Sơn', 'xachiengson', 'Xã', 20.723600, 104.651000, NULL, 'Hợp nhất xã Chiềng Sơn và xã Chiềng Xuân thành xã Chiềng Sơn. Bỏ cấp huyện'),
  (431, 42, '03997', 6, '14', 'Xã Tân Yên', 'xatanyen', 'Xã', 20.986700, 104.608000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (432, 43, '04000', 6, '14', 'Xã Đoàn Kết', 'xadoanket', 'Xã', 20.948000, 104.735000, NULL, 'Hợp nhất xã Đoàn Kết và xã Chiền Chung thành xã Đoàn Kết. Bỏ cấp huyện'),
  (433, 44, '04006', 6, '14', 'Xã Song Khủa', 'xasongkhua', 'Xã', 20.915400, 104.913000, NULL, 'Hợp nhất xã Mường tè, Song Khửa, Liên Hòa, Quang Minh thành Xã Song Khửa.. Bỏ cấp huyện'),
  (434, 45, '04018', 6, '14', 'Xã Tô Múa', 'xatomua', 'Xã', 20.915100, 104.822000, NULL, 'Hợp nhất xã Chiềng Khoa, Suối Bàng, Tô Múa thành xã Tô Múa. Bỏ cấp huyện'),
  (435, 46, '04033', 6, '14', 'Phường Vân Sơn', 'phuongvanson', 'Phường', 20.822600, 104.721000, NULL, 'Hợp nhất phường Vân Sơn và Phường Bình Minh thành phường Vân Sơn. Bỏ cấp huyện'),
  (436, 47, '04045', 6, '14', 'Xã Lóng Sập', 'xalongsap', 'Xã', 20.801700, 104.507000, NULL, 'Hợp nhất Xã Lóng Sập và xã Chiềng Khừa thành xã Lóng Sập. Bỏ cấp huyện'),
  (437, 48, '04048', 6, '14', 'Xã Vân Hồ', 'xavanho', 'Xã', 20.791400, 104.940000, NULL, 'Hợp nhất Xã Vân Hồ, Xã Lóng Luông, Chiềng Yên, Mường Men thành xã Vân Hồ. Bỏ cấp huyện'),
  (438, 49, '04057', 6, '14', 'Xã Xuân Nha', 'xaxuannha', 'Xã', 20.665800, 104.756000, NULL, 'Hợp nhất xã Xuân Nha, xã Tân Xuân thành Xã Xuân Nha. Bỏ cấp huyện'),
  (439, 50, '04075', 6, '14', 'Xã Yên Châu', 'xayenchau', 'Xã', 21.076800, 104.283000, NULL, 'Thay đổi loại hình, Hợp nhất Thị trấn Yên Châu, xã Chiềng Đông, xã Chiềng Sàng, xã Chiềng Pằn, xã Chiềng Khoi, xã Sặp Vạt thành xã Yên Châu. Bỏ cấp huyện'),
  (440, 51, '04078', 6, '14', 'Xã Chiềng Hặc', 'xachienghac', 'Xã', 20.989800, 104.433000, NULL, 'Hợp nhất xã Chiềng Hặc, Tú Nang, Mường Lựm thành xã Chiềng Hặc. Bỏ cấp huyện'),
  (441, 52, '04087', 6, '14', 'Xã Yên Sơn', 'xayenson', 'Xã', 21.000000, 104.184000, NULL, 'Hợp nhất Yên Sơn, Chiềng On thành xã Yên Sơn . Bỏ cấp huyện'),
  (442, 53, '04096', 6, '14', 'Xã Lóng Phiêng', 'xalongphieng', 'Xã', 20.886500, 104.386000, NULL, 'Hợp nhất xã Lóng Phiêng, Chiềng Tương thành xã Lóng Phiêng. Bỏ cấp huyện'),
  (443, 54, '04099', 6, '14', 'Xã Phiêng Khoài', 'xaphiengkhoai', 'Xã', 20.954600, 104.281000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (444, 55, '04105', 6, '14', 'Xã Mai Sơn', 'xamaison', 'Xã', 21.146500, 104.168000, NULL, 'Thay đổi loại hình, Hợp nhất Thị Trấn Hát Lót, xã Hát Lót, xã Cò Nòi thành Xã Mai Sơn. Bỏ cấp huyện'),
  (445, 56, '04108', 6, '14', 'Xã Chiềng Sung', 'xachiengsung', 'Xã', 21.296200, 104.106000, NULL, 'Hợp nhất xã Chiềng Sung, xã Chiềng Chăn thành xã Chiềng Sung. Bỏ cấp huyện'),
  (446, 57, '04117', 6, '14', 'Xã Mường Chanh', 'xamuongchanh', 'Xã', 21.206000, 103.879000, NULL, 'Hợp nhất xã Mường Chanh, xã Chiềng Chung thành xã Mường Chanh. Bỏ cấp huyện'),
  (447, 58, '04123', 6, '14', 'Xã Chiềng Mung', 'xachiengmung', 'Xã', 21.255000, 104.070000, NULL, 'Hợp nhất xã Chiềng Mung, Mường Bằng, Mường Bon thành xa Chiềng Mung. Bỏ cấp huyện'),
  (448, 59, '04132', 6, '14', 'Xã Chiềng Mai', 'xachiengmai', 'Xã', 21.181300, 103.977000, NULL, 'Hợp nhất xã Chiềng Ban, Chiềng Mai, Chiềng Dong, Chiềng Ve, Chiềng Kheo thành xã Chiềng mai. Bỏ cấp huyện'),
  (449, 60, '04136', 6, '14', 'Xã Tà Hộc', 'xatahoc', 'Xã', 21.238000, 104.192000, NULL, 'Hợp nhất xã Tà Hộc, Na Bó thành xã Tà Hộc . Bỏ cấp huyện'),
  (450, 61, '04144', 6, '14', 'Xã Phiêng Cằm', 'xaphiengcam', 'Xã', 21.124000, 103.843000, NULL, 'Hợp nhất xã Phiêng Cằm và Chiềng Nơi thành xã Phiêng Cằm. Bỏ cấp huyện'),
  (451, 62, '04159', 6, '14', 'Xã Phiêng Pằn', 'xaphiengpan', 'Xã', 21.058500, 104.061000, NULL, 'Hợp nhất xã Phiềng Pằn, xã Nà Ớt, Chiềng Lương thành xã Phiêng Pằn. Bỏ cấp huyện'),
  (452, 63, '04168', 6, '14', 'Xã Sông Mã', 'xasongma', 'Xã', 21.092300, 103.733000, NULL, 'Thay đổi loại hình, Hợp nhất Thị Trấn Sông Mã và xã Nà Nghịu thành xã Sông Mã. Bỏ cấp huyện'),
  (453, 64, '04171', 6, '14', 'Xã Bó Sinh', 'xabosinh', 'Xã', 21.221800, 103.490000, NULL, 'Hợp nhất xã Bó Sinh, xã Pú Bẩu, xã Chiềng En thành xã Bó Sinh . Bỏ cấp huyện'),
  (454, 65, '04183', 6, '14', 'Xã Mường Lầm', 'xamuonglam', 'Xã', 21.106700, 103.449000, NULL, 'Hợp nhất xã Mường Lầm, xã Đứa Mòn thành xã Mường Lầm. Bỏ cấp huyện'),
  (455, 66, '04186', 6, '14', 'Xã Nậm Ty', 'xanamty', 'Xã', 21.223800, 103.653000, NULL, 'Hợp nhất xã Nậm Ty, xã Chiềng Phung thành xã Nậm Ty. Bỏ cấp huyện'),
  (456, 67, '04195', 6, '14', 'Xã Chiềng Sơ', 'xachiengso', 'Xã', 21.146300, 103.597000, NULL, 'Hợp nhất xã Chiềng Sơ và xã Yên Hưng thành xã Chiềng Sơ. Bỏ cấp huyện'),
  (457, 68, '04204', 6, '14', 'Xã Chiềng Khoong', 'xachiengkhoong', 'Xã', 20.959800, 103.767000, NULL, 'Hợp nhất xã Chiềng Khoong và xã Mường Cai thành xã Chiềng Khoong. Bỏ cấp huyện'),
  (458, 69, '04210', 6, '14', 'Xã Huổi Một', 'xahuoimot', 'Xã', 21.037100, 103.634000, NULL, 'Hợp nhất xã Huổi Một, xã Nậm Mằn thành xã Huổi Một. Bỏ cấp huyện'),
  (459, 70, '04219', 6, '14', 'Xã Mường Hung', 'xamuonghung', 'Xã', 20.965300, 103.875000, NULL, 'Hợp nhất xã Mường Hung, xã Chiềng Cang thành xã Mường Hung . Bỏ cấp huyện'),
  (460, 71, '04222', 6, '14', 'Xã Chiềng Khương', 'xachiengkhuong', 'Xã', 20.951900, 103.987000, NULL, 'Hợp nhất xã Chiềng Khương, xã Mường Sai thành xã Chiềng Khương. Bỏ cấp huyện'),
  (461, 72, '04228', 6, '14', 'Xã Púng Bánh', 'xapungbanh', 'Xã', 21.002700, 103.448000, NULL, 'Hợp nhất xã Púng Bánh, xã Dồm Cang, Sam Kha thành xã Púng Bánh. Bỏ cấp huyện'),
  (462, 73, '04231', 6, '14', 'Xã Sốp Cộp', 'xasopcop', 'Xã', 20.836600, 103.569000, NULL, 'Hợp nhất xã Sốp Cộp và xã Mường Và, Nậm Lạnh thành xã Sốp Cộp. Bỏ cấp huyện'),
  (463, 74, '04240', 6, '14', 'Xã Mường Lèo', 'xamuongleo', 'Xã', 20.892900, 103.351000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (464, 75, '04246', 6, '14', 'Xã Mường Lạn', 'xamuonglan', 'Xã', 20.768500, 103.709000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện')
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
