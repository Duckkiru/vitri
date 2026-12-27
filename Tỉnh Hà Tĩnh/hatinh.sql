-- Data for Tỉnh Hà Tĩnh (id: 18, code: 42) | 69 wards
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
  (18, '42', 'Tỉnh Hà Tĩnh', 'tinhhatinh')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (1665, 1, '18073', 18, '42', 'Phường Thành Sen', 'phuongthanhsen', 'Phường', 18.341900, 105.903000, NULL, 'Đổi tên từ phường Nam Hà thành phường Thành Sen, hợp nhất các phường Bắc Hà, Thạch Quý, Tân Giang, Thạch Hưng, Nam Hà, Trần Phú, Hà Huy Tập, Văn Yên và một phần diện tích tự nhiên, quy mô dân số của phường Đại Nài . Bỏ cấp huyện'),
  (1666, 2, '18100', 18, '42', 'Phường Trần Phú', 'phuongtranphu', 'Phường', 18.384100, 105.897000, NULL, 'Đổi tên từ phường Thạch Hạ thành phường Trần Phú, hợp nhất các phường Thạch Trung, Đồng Môn, Thạch Hạ và xã Hộ Độ. Bỏ cấp huyện'),
  (1667, 3, '18115', 18, '42', 'Phường Bắc Hồng Lĩnh', 'phuongbachonglinh', 'Phường', 18.559600, 105.695000, NULL, 'Đổi tên từ phường Bắc Hồng thành phường Bắc Hồng Lĩnh, hợp nhất các phường Bắc Hồng, Đức Thuận, Trung Lương và xã Xuân Lam . Bỏ cấp huyện'),
  (1668, 4, '18118', 18, '42', 'Phường Nam Hồng Lĩnh', 'phuongnamhonglinh', 'Phường', 18.518400, 105.720000, NULL, 'Đổi tên từ phường Nam Hồng thành phường Nam Hồng Lĩnh, hợp nhất phường Nam Hồng, phường Đậu Liêu và xã Thuận Lộc. Bỏ cấp huyện'),
  (1669, 5, '18133', 18, '42', 'Xã Hương Sơn', 'xahuongson', 'Xã', 18.520600, 105.460000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Phố Châu thành xã Hương Sơn, hợp nhất thị trấn Phố Châu và các xã Sơn Phú, Sơn Bằng, Sơn Ninh, Sơn Trung . Bỏ cấp huyện'),
  (1670, 6, '18160', 18, '42', 'Xã Sơn Hồng', 'xasonhong', 'Xã', 18.562200, 105.240000, NULL, 'Đổi tên từ xã Sơn Lĩnh thành xã Sơn Hồng, hợp nhất xã Sơn Lĩnh và xã Sơn Hồng. Bỏ cấp huyện'),
  (1671, 7, '18163', 18, '42', 'Xã Sơn Tiến', 'xasontien', 'Xã', 18.571800, 105.470000, NULL, 'Đổi tên từ xã An Hòa Thịnh thành xã Sơn Tiến, hợp nhất các xã Sơn Lễ, An Hòa Thịnh và Sơn Tiến. Bỏ cấp huyện'),
  (1672, 8, '18172', 18, '42', 'Xã Sơn Tây', 'xasontay', 'Xã', 18.464400, 105.317000, NULL, 'Hợp nhất thị trấn Tây Sơn và xã Sơn Tây . Bỏ cấp huyện'),
  (1673, 9, '18184', 18, '42', 'Xã Sơn Giang', 'xasongiang', 'Xã', 18.534400, 105.379000, NULL, 'Đổi tên từ xã Quang Diệm thành xã Sơn Giang, hợp nhất các xã Sơn Lâm, Quang Diệm và Sơn Giang. Bỏ cấp huyện'),
  (1674, 10, '18196', 18, '42', 'Xã Sơn Kim 1', 'xasonkim1', 'Xã', 18.447500, 105.186000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (1675, 11, '18199', 18, '42', 'Xã Sơn Kim 2', 'xasonkim2', 'Xã', 18.367700, 105.277000, NULL, 'Giữ nguyên, không sắp xếp. Bỏ cấp huyện'),
  (1676, 12, '18202', 18, '42', 'Xã Tứ Mỹ', 'xatumy', 'Xã', 18.520300, 105.523000, NULL, 'Đổi tên từ xã Mỹ Long thành xã Tứ Mỹ, hợp nhất các xã Châu Bình, Tân Mỹ Hà và Mỹ Long . Bỏ cấp huyện'),
  (1677, 13, '18223', 18, '42', 'Xã Kim Hoa', 'xakimhoa', 'Xã', 18.454900, 105.442000, NULL, 'Đổi tên từ xã Hàm Trường thành xã Kim Hoa, hợp nhất xã Hàm Trường và xã Kim Hoa . Bỏ cấp huyện'),
  (1678, 14, '18229', 18, '42', 'Xã Đức Thọ', 'xaductho', 'Xã', 18.501400, 105.579000, NULL, 'Đổi loại hình từ thị trấn Đức Thọ thành xã Đức Thọ, hợp nhất thị trấn Đức Thọ và các xã Tùng Ảnh, Hòa Lạc, Tân Dân. Bỏ cấp huyện'),
  (1679, 15, '18244', 18, '42', 'Xã Đức Minh', 'xaducminh', 'Xã', 18.553000, 105.590000, NULL, 'Đổi tên từ xã Trường Sơn thành xã Đức Minh, hợp nhất các xã Trường Sơn, Tùng Châu và Liên Minh. Bỏ cấp huyện'),
  (1680, 16, '18262', 18, '42', 'Xã Đức Quang', 'xaducquang', 'Xã', 18.546700, 105.637000, NULL, 'Đổi tên từ xã Bùi La Nhân thành xã Đức Quang, hợp nhất các xã Quang Vĩnh, Bùi La Nhân và Yên Hồ. Bỏ cấp huyện'),
  (1681, 17, '18277', 18, '42', 'Xã Đức Thịnh', 'xaducthinh', 'Xã', 18.495500, 105.644000, NULL, 'Đổi tên từ xã Lâm Trung Thủy thành xã Đức Thịnh, hợp nhất các xã Thanh Bình Thịnh, Lâm Trung Thủy và An Dũng. Bỏ cấp huyện'),
  (1682, 18, '18304', 18, '42', 'Xã Đức Đồng', 'xaducdong', 'Xã', 18.436200, 105.587000, NULL, 'Hợp nhất các xã Đức Lạng, Tân Hương và Đức Đồng. Bỏ cấp huyện'),
  (1683, 19, '18313', 18, '42', 'Xã Vũ Quang', 'xavuquang', 'Xã', 18.307200, 105.427000, NULL, 'Đổi loại hình từ thị trấn Vũ Quang thành xã Vũ Quang, hợp nhất thị trấn Vũ Quang và các xã Hương Minh, Quang Thọ, Thọ Điền. Bỏ cấp huyện'),
  (1684, 20, '18322', 18, '42', 'Xã Mai Hoa', 'xamaihoa', 'Xã', 18.442900, 105.517000, NULL, 'Đổi tên từ xã Đức Lĩnh thành xã Mai Hoa, hợp nhất các xã Ân Phú, Đức Giang và Đức Lĩnh. Bỏ cấp huyện'),
  (1685, 21, '18328', 18, '42', 'Xã Thượng Đức', 'xathuongduc', 'Xã', 18.393300, 105.573000, NULL, 'Đổi tên từ xã Đức Hương thành xã Thượng Đức, hợp nhất các xã Đức Bồng, Đức Hương và Đức Liên. Bỏ cấp huyện'),
  (1686, 22, '18352', 18, '42', 'Xã Nghi Xuân', 'xanghixuan', 'Xã', 18.611800, 105.733000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Xuân An thành xã Nghi Xuân, hợp nhất thị trấn Xuân An và các xã Xuân Giang, Xuân Hồng, Xuân Viên, Xuân Lĩnh. Bỏ cấp huyện'),
  (1687, 23, '18364', 18, '42', 'Xã Đan Hải', 'xadanhai', 'Xã', 18.716300, 105.771000, NULL, 'Đổi tên từ xã Xuân Phổ thành xã Đan Hải, hợp nhất các xã Đan Trường, Xuân Hải, Xuân Hội và Xuân Phổ. Bỏ cấp huyện'),
  (1688, 24, '18373', 18, '42', 'Xã Tiên Điền', 'xatiendien', 'Xã', 18.639800, 105.782000, NULL, 'Đổi loại hình từ thị trấn Tiên Điền thành xã Tiên Điền, hợp nhất thị trấn Tiên Điền và các xã Xuân Yên, Xuân Mỹ, Xuân Thành. Bỏ cấp huyện'),
  (1689, 25, '18394', 18, '42', 'Xã Cổ Đạm', 'xacodam', 'Xã', 18.574600, 105.807000, NULL, 'Đổi tên từ xã Xuân Liên thành xã Cổ Đạm, hợp nhất các xã Cương Gián, Xuân Liên và Cổ Đạm. Bỏ cấp huyện'),
  (1690, 26, '18406', 18, '42', 'Xã Can Lộc', 'xacanloc', 'Xã', 18.484700, 105.767000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Nghèn thành xã Can Lộc, hợp nhất thị trấn Nghèn và xã Thiên Lộc, xã Vượng Lộc . Bỏ cấp huyện'),
  (1691, 27, '18409', 18, '42', 'Xã Hồng Lộc', 'xahongloc', 'Xã', 18.501500, 105.834000, NULL, 'Đổi tên từ xã Tân Lộc thành xã Hồng Lộc, hợp nhất xã Tân Lộc và xã Hồng Lộc. Bỏ cấp huyện'),
  (1692, 28, '18418', 18, '42', 'Xã Tùng Lộc', 'xatungloc', 'Xã', 18.490200, 105.804000, NULL, 'Đổi tên từ xã Thuần Thiện thành xã Tùng Lộc, hợp nhất xã Thuần Thiện và xã Tùng Lộc. Bỏ cấp huyện'),
  (1693, 29, '18436', 18, '42', 'Xã Trường Lưu', 'xatruongluu', 'Xã', 18.452000, 105.665000, NULL, 'Đổi tên từ xã Kim Song Trường thành xã Trường Lưu, hợp nhất các xã Kim Song Trường, Thường Nga và Phú Lộc. Bỏ cấp huyện'),
  (1694, 30, '18466', 18, '42', 'Xã Gia Hanh', 'xagiahanh', 'Xã', 18.440100, 105.703000, NULL, 'Đổi tên từ xã Khánh Vĩnh Yên thành xã Gia Hanh, hợp nhất các xã Khánh Vĩnh Yên, Thanh Lộc và Gia Hanh. Bỏ cấp huyện'),
  (1695, 31, '18481', 18, '42', 'Xã Xuân Lộc', 'xaxuanloc', 'Xã', 18.388400, 105.781000, NULL, 'Đổi tên từ xã Quang Lộc thành xã Xuân Lộc, hợp nhất các xã Sơn Lộc, Quang Lộc và Xuân Lộc. Bỏ cấp huyện'),
  (1696, 32, '18484', 18, '42', 'Xã Đồng Lộc', 'xadongloc', 'Xã', 18.386900, 105.718000, NULL, 'Đổi loại hình từ thị trấn Đồng Lộc thành xã Đồng Lộc, hợp nhất thị trấn Đồng Lộc và xã Thượng Lộc, xã Mỹ Lộc . Bỏ cấp huyện'),
  (1697, 33, '18496', 18, '42', 'Xã Hương Khê', 'xahuongkhe', 'Xã', 18.162500, 105.584000, NULL, 'Đổi loại hình từ thị trấn Hương Khê thành xã Hương Khê, hợp nhất thị trấn Hương Khê và xã Hương Long, xã Phú Gia . Bỏ cấp huyện'),
  (1698, 34, '18502', 18, '42', 'Xã Hà Linh', 'xahalinh', 'Xã', 18.321400, 105.670000, NULL, 'Hợp nhất xã Điền Mỹ và xã Hà Linh. Bỏ cấp huyện'),
  (1699, 35, '18523', 18, '42', 'Xã Hương Bình', 'xahuongbinh', 'Xã', 18.249400, 105.560000, NULL, 'Hợp nhất các xã Hòa Hải, Phúc Đồng và Hương Bình. Bỏ cấp huyện'),
  (1700, 36, '18532', 18, '42', 'Xã Hương Phố', 'xahuongpho', 'Xã', 18.243100, 105.739000, NULL, 'Đổi tên từ xã Gia Phố thành xã Hương Phố, hợp nhất các xã Hương Giang, Hương Thủy và Gia Phố. Bỏ cấp huyện'),
  (1701, 37, '18544', 18, '42', 'Xã Hương Xuân', 'xahuongxuan', 'Xã', 18.076900, 105.655000, NULL, 'Hợp nhất các xã Hương Lâm, Hương Vĩnh và Hương Xuân. Bỏ cấp huyện'),
  (1702, 38, '18547', 18, '42', 'Xã Phúc Trạch', 'xaphuctrach', 'Xã', 18.093500, 105.809000, NULL, 'Hợp nhất các xã Hương Trạch, Hương Liên và Phúc Trạch. Bỏ cấp huyện'),
  (1703, 39, '18550', 18, '42', 'Xã Hương Đô', 'xahuongdo', 'Xã', 18.202000, 105.825000, NULL, 'Đổi tên từ xã Hương Trà thành xã Hương Đô, hợp nhất các xã Lộc Yên, Hương Trà và Hương Đô. Bỏ cấp huyện'),
  (1704, 40, '18562', 18, '42', 'Xã Thạch Hà', 'xathachha', 'Xã', 18.386300, 105.854000, NULL, 'Đổi loại hình từ thị trấn Thạch Hà thành xã Thạch Hà, hợp nhất thị trấn Thạch Hà và xã Thạch Long, xã Thạch Sơn. Bỏ cấp huyện'),
  (1705, 41, '18568', 18, '42', 'Xã Lộc Hà', 'xalocha', 'Xã', 18.482800, 105.881000, NULL, 'Đổi loại hình từ thị trấn Lộc Hà thành xã Lộc Hà, hợp nhất thị trấn Lộc Hà và các xã Bình An, Thịnh Lộc, Thạch Kim. Bỏ cấp huyện'),
  (1706, 42, '18583', 18, '42', 'Xã Mai Phụ', 'xamaiphu', 'Xã', 18.430300, 105.883000, NULL, 'Đổi tên từ xã Thạch Châu thành xã Mai Phụ, hợp nhất các xã Thạch Mỹ, Thạch Châu, Phù Lưu và Mai Phụ. Bỏ cấp huyện'),
  (1707, 43, '18586', 18, '42', 'Xã Đông Kinh', 'xadongkinh', 'Xã', 18.425100, 105.820000, NULL, 'Đổi tên từ xã Thạch Kênh thành xã Đông Kính, hợp nhất các xã Thạch Kênh, Thạch Liên và Ích Hậu. Bỏ cấp huyện'),
  (1708, 44, '18601', 18, '42', 'Xã Việt Xuyên', 'xavietxuyen', 'Xã', 18.372300, 105.806000, NULL, 'Đổi tên từ xã Việt Tiến thành xã Việt Xuyên, hợp nhất xã Việt Tiến và xã Thạch Ngọc. Bỏ cấp huyện'),
  (1709, 45, '18604', 18, '42', 'Xã Thạch Khê', 'xathachkhe', 'Xã', 18.412400, 105.941000, NULL, 'Hợp nhất các xã Đỉnh Bàn, Thạch Hải và Thạch Khê. Bỏ cấp huyện'),
  (1710, 46, '18619', 18, '42', 'Xã Đồng Tiến', 'xadongtien', 'Xã', 18.346900, 105.989000, NULL, 'Đổi tên từ xã Thạch Trị thành xã Đồng Tiến, hợp nhất các xã Thạch Trị, Thạch Hội và Thạch Văn. Bỏ cấp huyện'),
  (1711, 47, '18628', 18, '42', 'Xã Thạch Lạc', 'xathachlac', 'Xã', 18.350500, 105.954000, NULL, 'Đổi tên từ xã Tượng Sơn thành xã Thạch Lạc, hợp nhất các xã Tượng Sơn, Thạch Thắng và Thạch Lạc. Bỏ cấp huyện'),
  (1712, 48, '18634', 18, '42', 'Xã Toàn Lưu', 'xatoanluu', 'Xã', 18.323500, 105.802000, NULL, 'Đổi tên từ xã Lưu Vĩnh Sơn thành xã Toàn Lưu, hợp nhất xã Ngọc Sơn và xã Lưu Vĩnh Sơn. Bỏ cấp huyện'),
  (1713, 49, '18652', 18, '42', 'Phường Hà Huy Tập', 'phuonghahuytap', 'Phường', 18.305600, 105.883000, NULL, 'Đổi loại hình, đổi tên từ xã Tân Lâm Hương thành phường Hà Huy Tập, hợp nhất các xã Tân Lâm Hương, xã Thạch Đài và 1 phần phường Đại Nài. Bỏ cấp huyện'),
  (1714, 50, '18667', 18, '42', 'Xã Thạch Xuân', 'xathachxuan', 'Xã', 18.257900, 105.860000, NULL, 'Đổi tên từ xã Nam Điền thành xã Thạch Xuân, hợp nhất xã Nam Điền và xã Thạch Xuân . Bỏ cấp huyện'),
  (1715, 51, '18673', 18, '42', 'Xã Cẩm Xuyên', 'xacamxuyen', 'Xã', 18.222700, 105.985000, NULL, 'Đổi loại hình từ thị trấn Cẩm Xuyên thành xã Cẩm Xuyên, hợp nhất thị trấn Cẩm Xuyên và xã Cẩm Quang, xã Cẩm Quan. Bỏ cấp huyện'),
  (1716, 52, '18676', 18, '42', 'Xã Thiên Cầm', 'xathiencam', 'Xã', 18.259400, 106.063000, NULL, 'Đổi loại hình từ thị trấn Thiên Cầm thành xã Thiên Cầm, hợp nhất thị trấn Thiên Cầm và xã Nam Phúc Thăng, xã Cẩm Nhượng. Bỏ cấp huyện'),
  (1717, 53, '18682', 18, '42', 'Xã Yên Hòa', 'xayenhoa', 'Xã', 18.315900, 106.031000, NULL, 'Đổi tên từ xã Cẩm Dương thành xã Yên Hòa, hợp nhất xã Cẩm Dương và xã Yên Hòa. Bỏ cấp huyện'),
  (1718, 54, '18685', 18, '42', 'Xã Cẩm Bình', 'xacambinh', 'Xã', 18.295000, 105.946000, NULL, 'Hợp nhất các xã Cẩm Vịnh, Thạch Bình, Cẩm Thành và Cẩm Bình . Bỏ cấp huyện'),
  (1719, 55, '18736', 18, '42', 'Xã Cẩm Hưng', 'xacamhung', 'Xã', 18.156000, 106.025000, NULL, 'Đổi tên từ xã Cẩm Thịnh thành xã Cẩm Hưng, hợp nhất các xã Cẩm Thịnh, Cẩm Hà và Cẩm Hưng. Bỏ cấp huyện'),
  (1720, 56, '18739', 18, '42', 'Xã Cẩm Duệ', 'xacamdue', 'Xã', 18.163200, 105.932000, NULL, 'Đổi tên từ xã Cẩm Mỹ thành xã Cẩm Duệ, hợp nhất các xã Cẩm Mỹ, Cẩm Thạch và Cẩm Duệ. Bỏ cấp huyện'),
  (1721, 57, '18742', 18, '42', 'Xã Cẩm Trung', 'xacamtrung', 'Xã', 18.237900, 106.114000, NULL, 'Hợp nhất các xã Cẩm Lĩnh, Cẩm Lộc và Cẩm Trung. Bỏ cấp huyện'),
  (1722, 58, '18748', 18, '42', 'Xã Cẩm Lạc', 'xacamlac', 'Xã', 18.160900, 106.086000, NULL, 'Hợp nhất các xã Cẩm Minh, Cẩm Sơn và Cẩm Lạc. Bỏ cấp huyện'),
  (1723, 59, '18754', 18, '42', 'Phường Sông Trí', 'phuongsongtri', 'Phường', 18.046400, 106.324000, NULL, 'Đổi tên từ phường Hưng Trí thành phường Sông Trí, hợp nhất phường Hưng Trí, phường Kỳ Trinh, xã Kỳ Châu và một phần quy mô dân số của xã Kỳ Lợi . Bỏ cấp huyện'),
  (1724, 60, '18766', 18, '42', 'Xã Kỳ Xuân', 'xakyxuan', 'Xã', 18.208600, 106.165000, NULL, 'Đổi tên từ xã Kỳ Phong thành xã Kỳ Xuân, hợp nhất các xã Kỳ Phong, Kỳ Bắc và Kỳ Xuân. Bỏ cấp huyện'),
  (1725, 61, '18775', 18, '42', 'Xã Kỳ Anh', 'xakyanh', 'Xã', 18.183000, 106.222000, NULL, 'Đổi loại hình, đổi tên từ thị trấn Kỳ Đồng thành xã Kỳ Anh, hợp nhất thị trấn Kỳ Đồng và các xã Kỳ Giang, Kỳ Tiến, Kỳ Phú. Bỏ cấp huyện'),
  (1726, 62, '18781', 18, '42', 'Phường Hải Ninh', 'phuonghaininh', 'Phường', 18.112800, 106.325000, NULL, 'Đổi tên từ phường Kỳ Ninh thành phường Hải Ninh, hợp nhất phường Kỳ Ninh và xã Kỳ Hà, xã Kỳ Hải. Bỏ cấp huyện'),
  (1727, 63, '18787', 18, '42', 'Xã Kỳ Văn', 'xakyvan', 'Xã', 18.113900, 106.193000, NULL, 'Đổi tên từ xã Kỳ Trung thành xã Kỳ Văn, hợp nhất các xã Kỳ Tây, Kỳ Trung và Kỳ Văn. Bỏ cấp huyện'),
  (1728, 64, '18790', 18, '42', 'Xã Kỳ Khang', 'xakykhang', 'Xã', 18.143900, 106.266000, NULL, 'Đổi tên từ xã Kỳ Thọ thành xã Kỳ Khang, hợp nhất các xã Kỳ Thọ, Kỳ Thư và Kỳ Khang. Bỏ cấp huyện'),
  (1729, 65, '18814', 18, '42', 'Xã Kỳ Hoa', 'xakyhoa', 'Xã', 18.033700, 106.259000, NULL, 'Đổi tên từ xã Kỳ Tân thành xã Kỳ Hoa, hợp nhất xã Kỳ Tân và xã Kỳ Hoa. Bỏ cấp huyện'),
  (1730, 66, '18823', 18, '42', 'Phường Vũng Áng', 'phuongvungang', 'Phường', 18.049800, 106.389000, NULL, 'Đổi tên từ phường Kỳ Thịnh thành phường Vũng Áng, hợp nhất phường Kỳ Long, phường Kỳ Thịnh và toàn bộ diện tích tự nhiên của xã Kỳ Lợi. Bỏ cấp huyện'),
  (1731, 67, '18832', 18, '42', 'Phường Hoành Sơn', 'phuonghoanhson', 'Phường', 17.998900, 106.440000, NULL, 'Đổi tên từ phường Kỳ Phương thành phường Hoành Sơn, hợp nhất các phường Kỳ Nam, Kỳ Phương, Kỳ Liên và 1 phần dân số xã Kỳ Lợi. Bỏ cấp huyện'),
  (1732, 68, '18838', 18, '42', 'Xã Kỳ Lạc', 'xakylac', 'Xã', 17.983300, 106.225000, NULL, 'Đổi tên từ xã Lâm Hợp thành xã Kỳ Lạc, hợp nhất xã Lâm Hợp và xã Kỳ Lạc. Bỏ cấp huyện'),
  (1733, 69, '18844', 18, '42', 'Xã Kỳ Thượng', 'xakythuong', 'Xã', 18.009600, 106.101000, NULL, 'Đổi tên từ xã Kỳ Sơn thành xã Kỳ Thượng, hợp nhất xã Kỳ Sơn và xã Kỳ Thượng . Bỏ cấp huyện')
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
