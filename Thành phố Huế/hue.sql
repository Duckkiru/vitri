-- Data for Thành phố Huế (id: 20, code: 46) | 40 wards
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
  (20, '46', 'Thành phố Huế', 'thanhphohue')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`, `latitude`, `longitude`, `name_en`, `note`) VALUES
  (1812, 1, '19753', 20, '46', 'Phường Phú Xuân', 'phuongphuxuan', 'Phường', 16.478500, 107.577000, NULL, 'Đổi tên từ phường Thuận Lộc thành phường Phú Xuân và hợp nhất các phường Gia Hội, phường Phú Hậu, phường Tây Lộc, phường Thuận Lộc, phường Thuận Hòa và phường Đông Ba. Bỏ cấp huyện'),
  (1813, 2, '19774', 20, '46', 'Phường Kim Long', 'phuongkimlong', 'Phường', 16.404700, 107.543000, NULL, 'Hợp nhất các phường Long Hồ, phường Hương Long và phường Kim Long. Bỏ cấp huyện'),
  (1814, 3, '19777', 20, '46', 'Phường Vỹ Dạ', 'phuongvyda', 'Phường', 16.477900, 107.611000, NULL, 'Hợp nhất các phường Thủy Vân, phường Xuân Phú và phường Vỹ Dạ thành phường Vỹ Dạ. Bỏ cấp huyện'),
  (1815, 4, '19789', 20, '46', 'Phường Thuận Hóa', 'phuongthuanhoa', 'Phường', 16.455600, 107.584000, NULL, 'Đổi tên từ phường Phú Nhuận thành phường Thuận Hoá và hợp nhất các phường Phú Hội, phường Phú Nhuận, phường Phường Đúc, phường Vĩnh Ninh, phường Phước Vĩnh và phường Trường An. Bỏ cấp huyện'),
  (1816, 5, '19804', 20, '46', 'Phường Hương An', 'phuonghuongan', 'Phường', 16.461200, 107.515000, NULL, 'Đổi tên từ phường Hương Sơ thành phường Hương An, hợp nhất các phường An Hòa, phường Hương Sơ và phường Hương An thành phường Hương An. Bỏ cấp huyện'),
  (1817, 6, '19813', 20, '46', 'Phường Thủy Xuân', 'phuongthuyxuan', 'Phường', 16.407700, 107.583000, NULL, 'Hợp nhất các phường Thủy Biều, phường Thủy Bằng và phường Thủy Xuân thành phường Thủy Xuân. Bỏ cấp huyện'),
  (1818, 7, '19815', 20, '46', 'Phường An Cựu', 'phuongancuu', 'Phường', 16.431600, 107.596000, NULL, 'Đổi tên từ phường An Đông thành phường An Cựu và hợp nhất các phường An Đông, phường An Tây và phường An Cựu. Bỏ cấp huyện'),
  (1819, 8, '19819', 20, '46', 'Phường Phong Điền', 'phuongphongdien', 'Phường', 16.490400, 107.240000, NULL, 'Đổi tên từ phường Phong Thu thành phường Phong Điền và hợp nhất phường Phong Thu, xã Phong Mỹ và xã Phong Xuân. Bỏ cấp huyện'),
  (1820, 9, '19828', 20, '46', 'Phường Phong Phú', 'phuongphongphu', 'Phường', 16.696000, 107.410000, NULL, 'Hợp nhất phường Phong Phú và xã Phong Thạnh thành phường Phong Phú. Bỏ cấp huyện'),
  (1821, 10, '19831', 20, '46', 'Phường Phong Dinh', 'phuongphongdinh', 'Phường', 16.644300, 107.366000, NULL, 'Đổi tên từ xã Phong Bình thành phường Phong Dinh và hợp nhất phường Phong Hòa, xã Phong Bình và xã Phong Chương. Bỏ cấp huyện'),
  (1822, 11, '19858', 20, '46', 'Phường Phong Thái', 'phuongphongthai', 'Phường', 16.534300, 107.425000, NULL, 'Đổi tên từ phường Phong An thành phường Phong Thái và hợp nhất phường Phong An, phường Phong Hiền và xã Phong Sơn. Bỏ cấp huyện'),
  (1823, 12, '19867', 20, '46', 'Xã Quảng Điền', 'xaquangdien', 'Xã', 16.569700, 107.533000, NULL, 'Thay đổi loại hình. Đổi tên từ thị trấn Sịa thành xã Quảng Điền và hợp nhất thị trấn Sịa và các xã Quảng Phước, xã Quảng An, xã Quảng Thọ. Bỏ cấp huyện'),
  (1824, 13, '19873', 20, '46', 'Phường Phong Quảng', 'phuongphongquang', 'Phường', 16.633900, 107.506000, NULL, 'Đổi tên từ xã Quảng Ngạn thành phường Phong Quảng và hợp nhất phường Phong Hải, xã Quảng Công và xã Quảng Ngạn. Bỏ cấp huyện'),
  (1825, 14, '19885', 20, '46', 'Xã Đan Điền', 'xadandien', 'Xã', 16.630400, 107.438000, NULL, 'Đổi tên từ xã Quảng Vinh thành xã Đan Điền và hợp nhất các xã Quảng Thái, xã Quảng Lợi, xã Quảng Vinh và xã Quảng Phú. Bỏ cấp huyện'),
  (1826, 15, '19900', 20, '46', 'Phường Thuận An', 'phuongthuanan', 'Phường', 16.551800, 107.641000, NULL, 'Hợp nhất phường Thuận An, xã Phú Hải và xã Phú Thuận thành phường Thuận An. Bỏ cấp huyện'),
  (1827, 16, '19909', 20, '46', 'Phường Dương Nỗ', 'phuongduongno', 'Phường', 16.524800, 107.598000, NULL, 'Giữ nguyên, không thực hiện sáp nhập. Bỏ cấp huyện'),
  (1828, 17, '19918', 20, '46', 'Xã Phú Hồ', 'xaphuho', 'Xã', 16.477800, 107.688000, NULL, 'Hợp nhất các xã Phú Xuân, xã Phú Lương và xã Phú Hồ thành xã Phú Hồ. Bỏ cấp huyện'),
  (1829, 18, '19930', 20, '46', 'Phường Mỹ Thượng', 'phuongmythuong', 'Phường', 16.504200, 107.633000, NULL, 'Đổi tên từ phường Phú Thượng thành phường Mỹ Thượng và hợp nhất phường Phú Thượng, xã Phú An và xã Phú Mỹ. Bỏ cấp huyện'),
  (1830, 19, '19942', 20, '46', 'Xã Phú Vang', 'xaphuvang', 'Xã', 16.402000, 107.771000, NULL, 'Thay đổi loại hình. Đổi tên từ thị trấn Phú Đa thành xã Phú Vang và hợp nhất thị trấn Phú Đa, xã Phú Gia và xã Vinh Hà. Bỏ cấp huyện'),
  (1831, 20, '19945', 20, '46', 'Xã Phú Vinh', 'xaphuvinh', 'Xã', 16.454900, 107.775000, NULL, 'Đổi tên từ xã Vinh Thanh thành xã Phú Vinh và hợp nhất các xã Phú Diên, xã Vinh Xuân, xã Vinh An và xã Vinh Thanh. Bỏ cấp huyện'),
  (1832, 21, '19960', 20, '46', 'Phường Phú Bài', 'phuongphubai', 'Phường', 16.280700, 107.611000, NULL, 'Hợp nhất phường Phú Bài và các xã Thủy Phù, xã Phú Sơn, xã Dương Hòa thành phường Phú Bài. Bỏ cấp huyện'),
  (1833, 22, '19969', 20, '46', 'Phường Thanh Thủy', 'phuongthanhthuy', 'Phường', 16.420500, 107.635000, NULL, 'Đổi tên từ phường Thuỷ Dương thành phường Thanh Thuỷ và hợp nhất phường Thủy Dương, phường Thủy Phương và xã Thủy Thanh. Bỏ cấp huyện'),
  (1834, 23, '19975', 20, '46', 'Phường Hương Thủy', 'phuonghuongthuy', 'Phường', 16.418600, 107.693000, NULL, 'Đổi tên từ phường Thuỷ Châu thành phường Hương Thủy và hợp nhất phường Thủy Lương, phường Thủy Châu và xã Thủy Tân. Bỏ cấp huyện'),
  (1835, 24, '19996', 20, '46', 'Phường Hương Trà', 'phuonghuongtra', 'Phường', 16.406400, 107.401000, NULL, 'Đổi tên từ phường Tứ Hạ thành phường Hương Trà và hợp nhất các phường Tứ Hạ, phường Hương Văn và phường Hương Vân. Bỏ cấp huyện'),
  (1836, 25, '20014', 20, '46', 'Phường Hóa Châu', 'phuonghoachau', 'Phường', 16.545700, 107.580000, NULL, 'Đổi tên từ phường Hương Vinh thành phường Hóa Châu và hợp nhất phường Hương Phong, phường Hương Vinh và xã Quảng Thành. Bỏ cấp huyện'),
  (1837, 26, '20017', 20, '46', 'Phường Kim Trà', 'phuongkimtra', 'Phường', 16.494100, 107.509000, NULL, 'Đổi tên từ phường Hương Xuân thành phường Kim Trà và hợp nhất phường Hương Xuân, phường Hương Chữ và xã Hương Toàn. Bỏ cấp huyện'),
  (1838, 27, '20035', 20, '46', 'Xã Bình Điền', 'xabinhdien', 'Xã', 16.349200, 107.459000, NULL, 'Đổi tên từ xã Bình Tiến thành xã Bình Điền và hợp nhất các xã Hương Bình, xã Bình Thành và xã Bình Tiến. Bỏ cấp huyện'),
  (1839, 28, '20044', 20, '46', 'Xã A Lưới 2', 'xaaluoi2', 'Xã', 16.256600, 107.198000, NULL, 'Thay đổi loại hình. Đổi tên từ thị trấn A Lưới 2 thành xã A Lưới 2 và hợp nhất thị trấn A Lưới và các xã Hồng Bắc, xã Quảng Nhâm, xã A Ngo. Bỏ cấp huyện'),
  (1840, 29, '20050', 20, '46', 'Xã A Lưới 5', 'xaaluoi5', 'Xã', 16.220500, 107.411000, NULL, 'Đổi tên từ xã Hồng Hạ thành xã A Lưới 5 và hợp nhất xã Hương Nguyên và xã Hồng Hạ. Bỏ cấp huyện'),
  (1841, 30, '20056', 20, '46', 'Xã A Lưới 1', 'xaaluoi1', 'Xã', 16.340900, 107.149000, NULL, 'Đổi tên từ xã Trung Sơn thành xã A Lưới 1 và hợp nhất các xã Hồng Thủy, xã Hồng Vân, xã Trung Sơn và xã Hồng Kim. Bỏ cấp huyện'),
  (1842, 31, '20071', 20, '46', 'Xã A Lưới 3', 'xaaluoi3', 'Xã', 16.201500, 107.245000, NULL, 'Đổi tên từ xã Sơn Thuỷ thành xã A Lưới 3 và hợp nhất các xã Sơn Thủy, xã Hồng Thượng, xã Phú Vinh và xã Hồng Thái. Bỏ cấp huyện'),
  (1843, 32, '20101', 20, '46', 'Xã A Lưới 4', 'xaaluoi4', 'Xã', 16.140400, 107.351000, NULL, 'Đổi tên từ xã Lâm Đớt thành xã A Lưới 4 và hợp nhất các xã Hương Phong, xã A Roàng, xã Đông Sơn và xã Lâm Đớt. Bỏ cấp huyện'),
  (1844, 33, '20107', 20, '46', 'Xã Phú Lộc', 'xaphuloc', 'Xã', 16.268200, 107.886000, NULL, 'Thay đổi loại hình. Đổi tên từ thị trấn Phú Lộc thành xã Phú Lộc và hợp nhất thị trấn Phú Lộc, xã Lộc Trì và xã Lộc Bình. Bỏ cấp huyện'),
  (1845, 34, '20122', 20, '46', 'Xã Vinh Lộc', 'xavinhloc', 'Xã', 16.360600, 107.867000, NULL, 'Đổi tên từ xã Giang Hải thành xã Vinh Lộc và hợp nhất các xã Vinh Hưng, xã Vinh Mỹ, xã Giang Hải và Vinh Hiền. Bỏ cấp huyện'),
  (1846, 35, '20131', 20, '46', 'Xã Hưng Lộc', 'xahungloc', 'Xã', 16.292000, 107.705000, NULL, 'Thay đổi loại hình. Đổi tên từ thị trấn Lộc Sơn thành xã Hưng Lộc và hợp nhất thị trấn Lộc Sơn, xã Lộc Bổn và xã Xuân Lộc. Bỏ cấp huyện'),
  (1847, 36, '20137', 20, '46', 'Xã Chân Mây - Lăng Cô', 'xachanmaylangco', 'Xã', 16.246000, 108.014000, NULL, 'Đổi tên từ xã Lộc Vĩnh thành xã Chân Mây - Lăng Cô và hợp nhất thị trấn Lăng Cô và các xã Lộc Tiến, xã Lộc Vĩnh, xã Lộc Thủy. Bỏ cấp huyện'),
  (1848, 37, '20140', 20, '46', 'Xã Lộc An', 'xalocan', 'Xã', 16.274000, 107.798000, NULL, 'Hợp nhất các xã Lộc Hòa, xã Lộc Điền và xã Lộc An thành xã Lộc An. Bỏ cấp huyện'),
  (1849, 38, '20161', 20, '46', 'Xã Khe Tre', 'xakhetre', 'Xã', 16.151300, 107.770000, NULL, 'Thay đổi loại hình. Đổi tên từ thị trấn Khe Tre thành xã Khe Tre và hợp nhất thị trấn Khe Tre và các xã Hương Phú, xã Hương Lộc, xã Thượng Lộ. Bỏ cấp huyện'),
  (1850, 39, '20179', 20, '46', 'Xã Nam Đông', 'xanamdong', 'Xã', 16.066000, 107.717000, NULL, 'Đổi tên từ xã Hương Xuân thành xã Nam Đông và hợp nhất các xã Hương Xuân, xã Thượng Nhật và xã Hương Sơn. Bỏ cấp huyện'),
  (1851, 40, '20182', 20, '46', 'Xã Long Quảng', 'xalongquang', 'Xã', 16.099700, 107.587000, NULL, 'Đổi tên từ xã Hương Hữu thành xã Long Quảng và hợp nhất các xã Thượng Quảng, xã Thượng Long và xã Hương Hữu. Bỏ cấp huyện')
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
