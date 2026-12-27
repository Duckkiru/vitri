-- Data (LITE) for Thành phố Huế (id: 20, code: 46) | 40 wards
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
  (20, '46', 'Thành phố Huế', 'thanhphohue')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (1812, 1, '19753', 20, '46', 'Phường Phú Xuân', 'phuongphuxuan', 'Phường'),
  (1813, 2, '19774', 20, '46', 'Phường Kim Long', 'phuongkimlong', 'Phường'),
  (1814, 3, '19777', 20, '46', 'Phường Vỹ Dạ', 'phuongvyda', 'Phường'),
  (1815, 4, '19789', 20, '46', 'Phường Thuận Hóa', 'phuongthuanhoa', 'Phường'),
  (1816, 5, '19804', 20, '46', 'Phường Hương An', 'phuonghuongan', 'Phường'),
  (1817, 6, '19813', 20, '46', 'Phường Thủy Xuân', 'phuongthuyxuan', 'Phường'),
  (1818, 7, '19815', 20, '46', 'Phường An Cựu', 'phuongancuu', 'Phường'),
  (1819, 8, '19819', 20, '46', 'Phường Phong Điền', 'phuongphongdien', 'Phường'),
  (1820, 9, '19828', 20, '46', 'Phường Phong Phú', 'phuongphongphu', 'Phường'),
  (1821, 10, '19831', 20, '46', 'Phường Phong Dinh', 'phuongphongdinh', 'Phường'),
  (1822, 11, '19858', 20, '46', 'Phường Phong Thái', 'phuongphongthai', 'Phường'),
  (1823, 12, '19867', 20, '46', 'Xã Quảng Điền', 'xaquangdien', 'Xã'),
  (1824, 13, '19873', 20, '46', 'Phường Phong Quảng', 'phuongphongquang', 'Phường'),
  (1825, 14, '19885', 20, '46', 'Xã Đan Điền', 'xadandien', 'Xã'),
  (1826, 15, '19900', 20, '46', 'Phường Thuận An', 'phuongthuanan', 'Phường'),
  (1827, 16, '19909', 20, '46', 'Phường Dương Nỗ', 'phuongduongno', 'Phường'),
  (1828, 17, '19918', 20, '46', 'Xã Phú Hồ', 'xaphuho', 'Xã'),
  (1829, 18, '19930', 20, '46', 'Phường Mỹ Thượng', 'phuongmythuong', 'Phường'),
  (1830, 19, '19942', 20, '46', 'Xã Phú Vang', 'xaphuvang', 'Xã'),
  (1831, 20, '19945', 20, '46', 'Xã Phú Vinh', 'xaphuvinh', 'Xã'),
  (1832, 21, '19960', 20, '46', 'Phường Phú Bài', 'phuongphubai', 'Phường'),
  (1833, 22, '19969', 20, '46', 'Phường Thanh Thủy', 'phuongthanhthuy', 'Phường'),
  (1834, 23, '19975', 20, '46', 'Phường Hương Thủy', 'phuonghuongthuy', 'Phường'),
  (1835, 24, '19996', 20, '46', 'Phường Hương Trà', 'phuonghuongtra', 'Phường'),
  (1836, 25, '20014', 20, '46', 'Phường Hóa Châu', 'phuonghoachau', 'Phường'),
  (1837, 26, '20017', 20, '46', 'Phường Kim Trà', 'phuongkimtra', 'Phường'),
  (1838, 27, '20035', 20, '46', 'Xã Bình Điền', 'xabinhdien', 'Xã'),
  (1839, 28, '20044', 20, '46', 'Xã A Lưới 2', 'xaaluoi2', 'Xã'),
  (1840, 29, '20050', 20, '46', 'Xã A Lưới 5', 'xaaluoi5', 'Xã'),
  (1841, 30, '20056', 20, '46', 'Xã A Lưới 1', 'xaaluoi1', 'Xã'),
  (1842, 31, '20071', 20, '46', 'Xã A Lưới 3', 'xaaluoi3', 'Xã'),
  (1843, 32, '20101', 20, '46', 'Xã A Lưới 4', 'xaaluoi4', 'Xã'),
  (1844, 33, '20107', 20, '46', 'Xã Phú Lộc', 'xaphuloc', 'Xã'),
  (1845, 34, '20122', 20, '46', 'Xã Vinh Lộc', 'xavinhloc', 'Xã'),
  (1846, 35, '20131', 20, '46', 'Xã Hưng Lộc', 'xahungloc', 'Xã'),
  (1847, 36, '20137', 20, '46', 'Xã Chân Mây - Lăng Cô', 'xachanmaylangco', 'Xã'),
  (1848, 37, '20140', 20, '46', 'Xã Lộc An', 'xalocan', 'Xã'),
  (1849, 38, '20161', 20, '46', 'Xã Khe Tre', 'xakhetre', 'Xã'),
  (1850, 39, '20179', 20, '46', 'Xã Nam Đông', 'xanamdong', 'Xã'),
  (1851, 40, '20182', 20, '46', 'Xã Long Quảng', 'xalongquang', 'Xã')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
