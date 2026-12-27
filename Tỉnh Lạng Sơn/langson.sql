-- Data for Tỉnh Lạng Sơn (id: 9, code: 20) | 65 wards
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
  (9, '20', 'Tỉnh Lạng Sơn', 'tinhlangson')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (656, 1, '05977', 9, '20', 'Phường Đông Kinh', 'phuongdongkinh', 'Phường', 21.806800, 106.771000, NULL, 'Đổi tên thành phường Đông Kinh, hợp nhất phường Vĩnh Trại, phường Đông Kinh, xã Yên Trạch và xã Mai Pha. Bỏ cấp huyện'),
  (657, 2, '05983', 9, '20', 'Phường Lương Văn Tri', 'phuongluongvantri', 'Phường', 21.823600, 106.729000, NULL, 'Đổi tên thành Phường Lương Văn Tri, hợp nhất phường Chi Lăng và xã Quảng Lạc . Bỏ cấp huyện'),
  (658, 3, '05986', 9, '20', 'Phường Tam Thanh', 'phuongtamthanh', 'Phường', 21.883700, 106.743000, NULL, 'Đổi tên thành Phường Tam Thanh, hợp nhất xã Hoàng Đồng và phường Tam Thanh. Bỏ cấp huyện'),
  (659, 4, '06001', 9, '20', 'Xã Đoàn Kết', 'xadoanket', 'Xã', 22.386800, 106.262000, NULL, 'Hợp nhất xã Khánh Long, Cao Minh và Đoàn Kết. Bỏ cấp huyện'),
  (660, 5, '06004', 9, '20', 'Xã Quốc Khánh', 'xaquockhanh', 'Xã', 22.340200, 106.526000, NULL, 'Hợp nhất xã Tri Phương, Đội Cấn và Quốc Khánh. Bỏ cấp huyện'),
  (661, 6, '06019', 9, '20', 'Xã Tân Tiến', 'xatantien', 'Xã', 22.287000, 106.325000, NULL, 'Hợp nhất xã Tân Yên, Kim Đồng và Tân Tiến. Bỏ cấp huyện'),
  (662, 7, '06037', 9, '20', 'Xã Kháng Chiến', 'xakhangchien', 'Xã', 22.268000, 106.590000, NULL, 'Đổi tên thành xã KHáng Chiến, hợp nhất xã Trung Thành, Tân Minh và Kháng Chiến . Bỏ cấp huyện'),
  (663, 8, '06040', 9, '20', 'Xã Thất Khê', 'xathatkhe', 'Xã', 22.310200, 106.434000, NULL, 'Đổi tên thành xã Thất Khê, hợp nhất thị trấn Thất Khê, xã Chi Lăng và xã Chí Minh. Bỏ cấp huyện'),
  (664, 9, '06046', 9, '20', 'Xã Tràng Định', 'xatrangdinh', 'Xã', 22.202300, 106.471000, NULL, 'Đổi tên thành xã Tràng Định, hợp nhất xã Đề Thám, Hùng Sơn và Hùng Việt. Bỏ cấp huyện'),
  (665, 10, '06058', 9, '20', 'Xã Quốc Việt', 'xaquocviet', 'Xã', 22.210200, 106.629000, NULL, 'Hợp nhất xã Đào Viên và xã Quốc Việt. Bỏ cấp huyện'),
  (666, 11, '06073', 9, '20', 'Xã Hoa Thám', 'xahoatham', 'Xã', 22.183200, 106.364000, NULL, 'Hợp nhất xã Hưng Đạo và xã Hoa Thám. Bỏ cấp huyện'),
  (667, 12, '06076', 9, '20', 'Xã Quý Hòa', 'xaquyhoa', 'Xã', 22.166400, 106.270000, NULL, 'Hợp nhất xã Vĩnh Yên và xã Quý Hòa. Bỏ cấp huyện'),
  (668, 13, '06079', 9, '20', 'Xã Hồng Phong', 'xahongphong', 'Xã', 22.068100, 106.416000, NULL, 'Hợp nhất xã Minh Khai và xã Hồng Phong. Bỏ cấp huyện'),
  (669, 14, '06085', 9, '20', 'Xã Thiện Hòa', 'xathienhoa', 'Xã', 22.079400, 106.216000, NULL, 'Hợp nhất xã Yên Lỗ và xã Thiện Hòa. Bỏ cấp huyện'),
  (670, 15, '06091', 9, '20', 'Xã Thiện Thuật', 'xathienthuat', 'Xã', 22.030600, 106.300000, NULL, 'Hợp nhất xã Quang Trung và xã Thiện Thuật. Bỏ cấp huyện'),
  (671, 16, '06103', 9, '20', 'Xã Thiện Long', 'xathienlong', 'Xã', 21.978300, 106.174000, NULL, 'Đổi tên thành xã Thiện Long, hợp nhất xã Hòa Bình, Tân Hòa và Thiện Long. Bỏ cấp huyện'),
  (672, 17, '06112', 9, '20', 'Xã Bình Gia', 'xabinhgia', 'Xã', 21.968100, 106.374000, NULL, 'Đổi tên thành xã Bình Gia, hợp nhất thị trấn Bình Gia, xã Hoàng Văn Thụ và xã Mông Ân. Bỏ cấp huyện'),
  (673, 18, '06115', 9, '20', 'Xã Tân Văn', 'xatanvan', 'Xã', 21.927500, 106.455000, NULL, 'Đổi tên thành xã Tân Văn, hợp nhất xã Hồng Thái, Bình La và Tân Văn. Bỏ cấp huyện'),
  (674, 19, '06124', 9, '20', 'Xã Na Sầm', 'xanasam', 'Xã', 22.076700, 106.607000, NULL, 'Đổi loại hình, hợp nhất thị trấn Na Sầm, xã Hoàng Việt và xã Bắc Hùng'),
  (675, 20, '06148', 9, '20', 'Xã Thụy Hùng', 'xathuyhung', 'Xã', 22.116100, 106.660000, NULL, 'Đổi tên thành xã Thụy Hùng, hợp nhất xã Thanh Long, Trùng Khánh và Thụy Hùng. Bỏ cấp huyện'),
  (676, 21, '06151', 9, '20', 'Xã Hội Hoan', 'xahoihoan', 'Xã', 22.032100, 106.485000, NULL, 'Hợp nhất xã Gia Miễn và xã Hội Hoan. Bỏ cấp huyện'),
  (677, 22, '06154', 9, '20', 'Xã Văn Lãng', 'xavanlang', 'Xã', 22.088000, 106.541000, NULL, 'Đổi tên thành xã Văn Lãng, hợp nhất xã Bắc Việt, Bắc La, Tân Tác và Thành Hòa . Bỏ cấp huyện'),
  (678, 23, '06172', 9, '20', 'Xã Hoàng Văn Thụ', 'xahoangvanthu', 'Xã', 21.970500, 106.647000, NULL, 'Đổi tên thành Xã Hoàng Văn Thụ, hợp nhất xã Tân Mỹ, Nhạc Kỳ, Hồng Thái, Tân Thanh và Hoàng Văn Thụ . Bỏ cấp huyện'),
  (679, 24, '06184', 9, '20', 'Xã Đồng Đăng', 'xadongdang', 'Xã', 21.946100, 106.722000, NULL, 'Đổi tên thành xã ĐỒng Đăng, hợp nhất thị trấn Đồng Đăng và các xã Thụy Hùng, Phú Xá, Hồng Phong, Bảo Lâm. Bỏ cấp huyện'),
  (680, 25, '06187', 9, '20', 'Phường Kỳ Lừa', 'phuongkylua', 'Phường', 21.842500, 106.816000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Cao Lộc thành phường Kỳ Lừa, hợp nhất phường Hoàng Văn Thụ, thị trấn Cao Lộc và các xã Hợp Thành, Tân Liên, Gia Cát . Bỏ cấp huyện'),
  (681, 26, '06196', 9, '20', 'Xã Ba Sơn', 'xabason', 'Xã', 21.903300, 107.015000, NULL, 'Đổi tên từ xã Cao Lâu thành xã Ba Sơn, hợp nhất xã Cao Lâu, Xuất Lễ và Mẫu Sơn . Bỏ cấp huyện'),
  (682, 27, '06211', 9, '20', 'Xã Cao Lộc', 'xacaoloc', 'Xã', 21.943400, 106.816000, NULL, 'Đổi tên từ xã Lộc Yên thành xã Cao Lộc, hợp nhất xã Lộc Yên, Thanh Lòa và Thạch Đạn. Bỏ cấp huyện'),
  (683, 28, '06220', 9, '20', 'Xã Công Sơn', 'xacongson', 'Xã', 21.879200, 106.866000, NULL, 'Đổi tên thành xã Công Sơn, hợp nhất xã Hòa Cư, Hải Yến và Công Sơn. Bỏ cấp huyện'),
  (684, 29, '06253', 9, '20', 'Xã Văn Quan', 'xavanquan', 'Xã', 21.866800, 106.505000, NULL, 'Đổi tên thành xã Văn Quan, hợp nhất thị trấn Văn Quan, xã Hòa Bình và xã Tú Xuyên . Bỏ cấp huyện'),
  (685, 30, '06280', 9, '20', 'Xã Điềm He', 'xadiemhe', 'Xã', 21.946200, 106.565000, NULL, 'Hợp nhất xã Trấn Ninh, Liên Hội và Điềm He. Bỏ cấp huyện'),
  (686, 31, '06286', 9, '20', 'Xã Khánh Khê', 'xakhanhkhe', 'Xã', 21.850000, 106.667000, NULL, 'Hợp nhất xã Xuân Long, Bình Trung và Khánh Khê . Bỏ cấp huyện'),
  (687, 32, '06298', 9, '20', 'Xã Yên Phúc', 'xayenphuc', 'Xã', 21.816300, 106.552000, NULL, 'Đổi tên thành xã Yên Phúc, hợp nhất xã An Sơn, Bình Phúc và Yên Phúc. Bỏ cấp huyện'),
  (688, 33, '06313', 9, '20', 'Xã Tri Lễ', 'xatrile', 'Xã', 21.779500, 106.438000, NULL, 'Hợp nhất xã Lương Năng, Hữu Lễ và Tri Lễ . Bỏ cấp huyện'),
  (689, 34, '06316', 9, '20', 'Xã Tân Đoàn', 'xatandoan', 'Xã', 21.778400, 106.631000, NULL, 'Đổi tên thành xã Tân Đoàn, hợp nhất xã Tân Thành, Tràng Phái và Tân Đoàn. Bỏ cấp huyện'),
  (690, 35, '06325', 9, '20', 'xã Bắc Sơn', 'xabacson', 'Xã', 21.912200, 106.329000, NULL, 'Đổi tên thành xã Bắc Sơn, hợp nhất thị trấn Bắc Sơn, xã Long Đống và xã Bắc Quỳnh thành. Bỏ cấp huyện'),
  (691, 36, '06337', 9, '20', 'Xã Tân Tri', 'xatantri', 'Xã', 21.886000, 106.183000, NULL, 'Đổi tên thành xã Tân Trí, hợp nhất xã Đồng Ý, Vạn Thủy và Tân Tri . Bỏ cấp huyện'),
  (692, 37, '06349', 9, '20', 'Xã Hưng Vũ', 'xahungvu', 'Xã', 21.805000, 106.366000, NULL, 'Hợp nhất xã Trấn Yên và xã Hưng Vũ. Bỏ cấp huyện'),
  (693, 38, '06364', 9, '20', 'Xã Vũ Lễ', 'xavule', 'Xã', 21.815800, 106.182000, NULL, 'Đổi tên thành xã Vũ Lễ, hợp nhất xã Chiến Thắng, Vũ Sơn và Vũ Lễ. Bỏ cấp huyện'),
  (694, 39, '06367', 9, '20', 'Xã Vũ Lăng', 'xavulang', 'Xã', 21.833800, 106.283000, NULL, 'Hợp nhất xã Tân Lập, Tân Hương, Chiêu Vũ và Vũ Lăng. Bỏ cấp huyện'),
  (695, 40, '06376', 9, '20', 'Xã Nhất Hòa', 'xanhathoa', 'Xã', 21.739100, 106.260000, NULL, 'Hợp nhất xã Nhất Tiến, Tân Thành và Nhất Hòa thành. Bỏ cấp huyện'),
  (696, 41, '06385', 9, '20', 'Xã Hữu Lũng', 'xahuulung', 'Xã', 21.513400, 106.368000, NULL, 'Đổi tên thành xã Hữu Lũng, hợp nhất thị trấn Hữu Lũng, xã Đồng Tân và xã Hồ Sơn. Bỏ cấp huyện'),
  (697, 42, '06391', 9, '20', 'Xã Yên Bình', 'xayenbinh', 'Xã', 21.642300, 106.269000, NULL, 'Hợp nhất xã Hòa Bình, Quyết Thắng và Yên Bình . Bỏ cấp huyện'),
  (698, 43, '06400', 9, '20', 'Xã Hữu Liên', 'xahuulien', 'Xã', 21.661600, 106.367000, NULL, 'Đổi tên thành Hữu Liên, hợp nhất xã Yên Thịnh và xã Hữu Liên. Bỏ cấp huyện'),
  (699, 44, '06415', 9, '20', 'Xã Vân Nham', 'xavannham', 'Xã', 21.534200, 106.281000, NULL, 'Đổi tên thành Vân Nham, Hợp nhất xã Minh Tiến, Nhật Tiến và Vân Nham. Bỏ cấp huyện'),
  (700, 45, '06427', 9, '20', 'Xã Cai Kinh', 'xacaikinh', 'Xã', 21.587600, 106.408000, NULL, 'Hợp nhất xã Yên Vượng, Yên Sơn và Cai Kinh . Bỏ cấp huyện'),
  (701, 46, '06436', 9, '20', 'Xã Thiện Tân', 'xathientan', 'Xã', 21.559200, 106.211000, NULL, 'Đổi tên từ xã Đồng Tiến thành xã Thiện Tân, hợp nhất xã Thanh Sơn, Đồng Tiến và Thiện Tân. Bỏ cấp huyện'),
  (702, 47, '06445', 9, '20', 'Xã Tân Thành', 'xatanthanh', 'Xã', 21.501300, 106.459000, NULL, 'Đổi tên thành xã Tân Thành, hợp nhất xã Hòa Lạc, Hòa Sơn và Tân Thành. Bỏ cấp huyện'),
  (703, 48, '06457', 9, '20', 'Xã Tuấn Sơn', 'xatuanson', 'Xã', 21.453300, 106.350000, NULL, 'Đổi tên thành Tuấn Sơn, hợp nhất xã Minh Sơn, Minh Hòa và Hòa Thắng. Bỏ cấp huyện'),
  (704, 49, '06463', 9, '20', 'Xã Chi Lăng', 'xachilang', 'Xã', 21.609900, 106.546000, NULL, 'Đổi tên thành xã Chi Lăng, hợp nhất thị trấn Chi Lăng, thị trấn Đồng Mỏ và xã Chi Lăng. Bỏ cấp huyện'),
  (705, 50, '06475', 9, '20', 'Xã Bằng Mạc', 'xabangmac', 'Xã', 21.716400, 106.528000, NULL, 'Đổi tên thành Bằng Mạc, hợp nhất xã Gia Lộc, Bằng Hữu, Thượng Cường và Bằng Mạc. Bỏ cấp huyện'),
  (706, 51, '06481', 9, '20', 'Xã Chiến Thắng', 'xachienthang', 'Xã', 21.733300, 106.759000, NULL, 'Hợp nhất xã Vân An, Liên Sơn, Vân Thủy và Chiến Thắng . Bỏ cấp huyện'),
  (707, 52, '06496', 9, '20', 'Xã Nhân Lý', 'xanhanly', 'Xã', 21.694900, 106.661000, NULL, 'Hợp nhất xã Mai Sao, Bắc Thủy, Lâm Sơn và Nhân Lý. Bỏ cấp huyện'),
  (708, 53, '06505', 9, '20', 'Xã Vạn Linh', 'xavanlinh', 'Xã', 21.640500, 106.485000, NULL, 'Hợp nhất xã Hòa Bình, Y Tịch và Vạn Linh. Bỏ cấp huyện'),
  (709, 54, '06517', 9, '20', 'Xã Quan Sơn', 'xaquanson', 'Xã', 21.612300, 106.727000, NULL, 'Hợp nhất xã Hữu Kiên và xã Quan Sơn. Bỏ cấp huyện'),
  (710, 55, '06526', 9, '20', 'Xã Na Dương', 'xanaduong', 'Xã', 21.699200, 106.909000, NULL, 'Đổi tên thành xã Na Dương, hợp nhất thị trấn Na Dương, xã Đông Quan và xã Tú Đoạn. Bỏ cấp huyện'),
  (711, 56, '06529', 9, '20', 'Xã Lộc Bình', 'xalocbinh', 'Xã', 21.766800, 106.908000, NULL, 'Đổi tên thành xã Lộc Bình, hợp nhất thị trấn Lộc Bình và các xã Khánh Xuân, Đồng Bục, Hữu Khánh. Bỏ cấp huyện'),
  (712, 57, '06541', 9, '20', 'Xã Mẫu Sơn', 'xamauson', 'Xã', 21.800800, 107.005000, NULL, 'Đổi tên thành xã Mẫu Sơn, hợp nhất xã Yên Khoái, Tú Mịch và Mẫu Sơn. Bỏ cấp huyện'),
  (713, 58, '06565', 9, '20', 'Xã Khuất Xá', 'xakhuatxa', 'Xã', 21.729000, 107.090000, NULL, 'Hợp nhất xã Tam Gia và xã Khuất Xá. Bỏ cấp huyện'),
  (714, 59, '06577', 9, '20', 'Xã Thống Nhất', 'xathongnhat', 'Xã', 21.680400, 106.824000, NULL, 'Hợp nhất xã Minh Hiệp, Hữu Lân và Thống Nhất. Bỏ cấp huyện'),
  (715, 60, '06601', 9, '20', 'Xã Lợi Bác', 'xaloibac', 'Xã', 21.672700, 107.032000, NULL, 'Hợp nhất của xã Sàn Viên và xã Lợi Bác . Bỏ cấp huyện'),
  (716, 61, '06607', 9, '20', 'Xã Xuân Dương', 'xaxuanduong', 'Xã', 21.582200, 106.895000, NULL, 'Hợp nhất xã Nam Quan, Ái Quốc và Xuân Dương. Bỏ cấp huyện'),
  (717, 62, '06613', 9, '20', 'Xã Đình Lập', 'xadinhlap', 'Xã', 21.585400, 107.071000, NULL, 'Đổi tên thành xã Đình Lập, hợp nhất thị trấn Đình Lập, xã Đình Lập và một phần diện tích tự nhiên, quy mô dân số của xã Bính Xá . Bỏ cấp huyện'),
  (718, 63, '06616', 9, '20', 'Xã Thái Bình', 'xathaibinh', 'Xã', 21.479600, 106.943000, NULL, 'Đổi tên thành xã Thái Bình, hợp nhất thị trấn Nông Trường Thái Bình, xã Lâm Ca và xã Thái Bình. Bỏ cấp huyện'),
  (719, 64, '06625', 9, '20', 'Xã Kiên Mộc', 'xakienmoc', 'Xã', 21.634300, 107.222000, NULL, 'Hợp nhất xã Bắc Xa, phần còn lại của xã Bính Xá sau khi sắp xếp theo quy định tại khoản 40 Điều này và phần còn lại của xã Kiên Mộc . Bỏ cấp huyện'),
  (720, 65, '06637', 9, '20', 'Xã Châu Sơn', 'xachauson', 'Xã', 21.450100, 107.160000, NULL, 'Hợp nhất xã Bắc Lãng, Đồng Thắng, Cường Lợi, Châu Sơn và một phần diện tích tự nhiên, quy mô dân số của xã Kiên Mộc. Bỏ cấp huyện')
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
