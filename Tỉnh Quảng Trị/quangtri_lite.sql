-- Data (LITE) for Tỉnh Quảng Trị (id: 19, code: 44) | 78 wards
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
  (19, '44', 'Tỉnh Quảng Trị', 'tinhquangtri')
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`);

INSERT INTO `wards` (`id`, `local_id`, `code`, `province_id`, `province_code`, `name`, `name_slug`, `type`) VALUES
  (1734, 1, '18859', 19, '44', 'Phường Đồng Thuận', 'phuongdongthuan', 'Phường'),
  (1735, 2, '18871', 19, '44', 'Phường Đồng Sơn', 'phuongdongson', 'Phường'),
  (1736, 3, '18880', 19, '44', 'Phường Đồng Hới', 'phuongdonghoi', 'Phường'),
  (1737, 4, '18901', 19, '44', 'Xã Minh Hóa', 'xaminhhoa', 'Xã'),
  (1738, 5, '18904', 19, '44', 'Xã Dân Hóa', 'xadanhoa', 'Xã'),
  (1739, 6, '18919', 19, '44', 'Xã Tân Thành', 'xatanthanh', 'Xã'),
  (1740, 7, '18922', 19, '44', 'Xã Kim Điền', 'xakimdien', 'Xã'),
  (1741, 8, '18943', 19, '44', 'Xã Kim Phú', 'xakimphu', 'Xã'),
  (1742, 9, '18949', 19, '44', 'Xã Đồng Lê', 'xadongle', 'Xã'),
  (1743, 10, '18952', 19, '44', 'Xã Tuyên Sơn', 'xatuyenson', 'Xã'),
  (1744, 11, '18958', 19, '44', 'Xã Tuyên Lâm', 'xatuyenlam', 'Xã'),
  (1745, 12, '18985', 19, '44', 'Xã Tuyên Phú', 'xatuyenphu', 'Xã'),
  (1746, 13, '18991', 19, '44', 'Xã Tuyên Bình', 'xatuyenbinh', 'Xã'),
  (1747, 14, '18997', 19, '44', 'Xã Tuyên Hóa', 'xatuyenhoa', 'Xã'),
  (1748, 15, '19009', 19, '44', 'Phường Ba Đồn', 'phuongbadon', 'Phường'),
  (1749, 16, '19021', 19, '44', 'Xã Phú Trạch', 'xaphutrach', 'Xã'),
  (1750, 17, '19030', 19, '44', 'Xã Trung Thuần', 'xatrungthuan', 'Xã'),
  (1751, 18, '19033', 19, '44', 'Xã Hòa Trạch', 'xahoatrach', 'Xã'),
  (1752, 19, '19051', 19, '44', 'Xã Tân Gianh', 'xatangianh', 'Xã'),
  (1753, 20, '19057', 19, '44', 'Xã Quảng Trạch', 'xaquangtrach', 'Xã'),
  (1754, 21, '19066', 19, '44', 'Phường Bắc Gianh', 'phuongbacgianh', 'Phường'),
  (1755, 22, '19075', 19, '44', 'Xã Nam Ba Đồn', 'xanambadon', 'Xã'),
  (1756, 23, '19093', 19, '44', 'Xã Nam Gianh', 'xanamgianh', 'Xã'),
  (1757, 24, '19111', 19, '44', 'Xã Hoàn Lão', 'xahoanlao', 'Xã'),
  (1758, 25, '19126', 19, '44', 'Xã Bắc Trạch', 'xabactrach', 'Xã'),
  (1759, 26, '19138', 19, '44', 'Xã Phong Nha', 'xaphongnha', 'Xã'),
  (1760, 27, '19141', 19, '44', 'Xã Bố Trạch', 'xabotrach', 'Xã'),
  (1761, 28, '19147', 19, '44', 'Xã Thượng Trạch', 'xathuongtrach', 'Xã'),
  (1762, 29, '19159', 19, '44', 'Xã Đông Trạch', 'xadongtrach', 'Xã'),
  (1763, 30, '19198', 19, '44', 'Xã Nam Trạch', 'xanamtrach', 'Xã'),
  (1764, 31, '19204', 19, '44', 'Xã Trường Sơn', 'xatruongson', 'Xã'),
  (1765, 32, '19207', 19, '44', 'Xã Quảng Ninh', 'xaquangninh', 'Xã'),
  (1766, 33, '19225', 19, '44', 'Xã Ninh Châu', 'xaninhchau', 'Xã'),
  (1767, 34, '19237', 19, '44', 'Xã Trường Ninh', 'xatruongninh', 'Xã'),
  (1768, 35, '19246', 19, '44', 'Xã Lệ Ninh', 'xaleninh', 'Xã'),
  (1769, 36, '19249', 19, '44', 'Xã Lệ Thủy', 'xalethuy', 'Xã'),
  (1770, 37, '19255', 19, '44', 'Xã Cam Hồng', 'xacamhong', 'Xã'),
  (1771, 38, '19288', 19, '44', 'Xã Sen Ngư', 'xasenngu', 'Xã'),
  (1772, 39, '19291', 19, '44', 'Xã Tân Mỹ', 'xatanmy', 'Xã'),
  (1773, 40, '19309', 19, '44', 'Xã Trường Phú', 'xatruongphu', 'Xã'),
  (1774, 41, '19318', 19, '44', 'Xã Kim Ngân', 'xakimngan', 'Xã'),
  (1775, 42, '19333', 19, '44', 'Phường Đông Hà', 'phuongdongha', 'Phường'),
  (1776, 43, '19351', 19, '44', 'Phường Nam Đông Hà', 'phuongnamdongha', 'Phường'),
  (1777, 44, '19360', 19, '44', 'Phường Quảng Trị', 'phuongquangtri', 'Phường'),
  (1778, 45, '19363', 19, '44', 'Xã Vĩnh Linh', 'xavinhlinh', 'Xã'),
  (1779, 46, '19366', 19, '44', 'Xã Bến Quan', 'xabenquan', 'Xã'),
  (1780, 47, '19372', 19, '44', 'Xã Vĩnh Hoàng', 'xavinhhoang', 'Xã'),
  (1781, 48, '19405', 19, '44', 'Xã Vĩnh Thủy', 'xavinhthuy', 'Xã'),
  (1782, 49, '19414', 19, '44', 'Xã Cửa Tùng', 'xacuatung', 'Xã'),
  (1783, 50, '19429', 19, '44', 'Xã Khe Sanh', 'xakhesanh', 'Xã'),
  (1784, 51, '19432', 19, '44', 'Xã Lao Bảo', 'xalaobao', 'Xã'),
  (1785, 52, '19435', 19, '44', 'Xã Hướng Lập', 'xahuonglap', 'Xã'),
  (1786, 53, '19441', 19, '44', 'Xã Hướng Phùng', 'xahuongphung', 'Xã'),
  (1787, 54, '19462', 19, '44', 'Xã Tân Lập', 'xatanlap', 'Xã'),
  (1788, 55, '19483', 19, '44', 'Xã A Dơi', 'xaadoi', 'Xã'),
  (1789, 56, '19489', 19, '44', 'Xã Lìa', 'xalia', 'Xã'),
  (1790, 57, '19495', 19, '44', 'Xã Gio Linh', 'xagiolinh', 'Xã'),
  (1791, 58, '19496', 19, '44', 'Xã Cửa Việt', 'xacuaviet', 'Xã'),
  (1792, 59, '19501', 19, '44', 'Xã Bến Hải', 'xabenhai', 'Xã'),
  (1793, 60, '19537', 19, '44', 'Xã Cồn Tiên', 'xacontien', 'Xã'),
  (1794, 61, '19555', 19, '44', 'Xã Hướng Hiệp', 'xahuonghiep', 'Xã'),
  (1795, 62, '19564', 19, '44', 'Xã Đakrông', 'xadakrong', 'Xã'),
  (1796, 63, '19567', 19, '44', 'Xã Ba Lòng', 'xabalong', 'Xã'),
  (1797, 64, '19588', 19, '44', 'Xã Tà Rụt', 'xatarut', 'Xã'),
  (1798, 65, '19594', 19, '44', 'Xã La Lay', 'xalalay', 'Xã'),
  (1799, 66, '19597', 19, '44', 'Xã Cam Lộ', 'xacamlo', 'Xã'),
  (1800, 67, '19603', 19, '44', 'Xã Hiếu Giang', 'xahieugiang', 'Xã'),
  (1801, 68, '19624', 19, '44', 'Xã Triệu Phong', 'xatrieuphong', 'Xã'),
  (1802, 69, '19639', 19, '44', 'Xã Nam Cửa Việt', 'xanamcuaviet', 'Xã'),
  (1803, 70, '19645', 19, '44', 'Xã Triệu Bình', 'xatrieubinh', 'Xã'),
  (1804, 71, '19654', 19, '44', 'Xã Triệu Cơ', 'xatrieuco', 'Xã'),
  (1805, 72, '19669', 19, '44', 'Xã Ái Tử', 'xaaitu', 'Xã'),
  (1806, 73, '19681', 19, '44', 'Xã Diên Sanh', 'xadiensanh', 'Xã'),
  (1807, 74, '19699', 19, '44', 'Xã Vĩnh Định', 'xavinhdinh', 'Xã'),
  (1808, 75, '19702', 19, '44', 'Xã Hải Lăng', 'xahailang', 'Xã'),
  (1809, 76, '19735', 19, '44', 'Xã Nam Hải Lăng', 'xanamhailang', 'Xã'),
  (1810, 77, '19741', 19, '44', 'Xã Mỹ Thủy', 'xamythuy', 'Xã'),
  (1811, 78, '19742', 19, '44', 'Đặc khu Cồn Cỏ', 'dackhuconco', 'Đặc khu')
ON DUPLICATE KEY UPDATE
  `local_id` = VALUES(`local_id`),
  `code` = VALUES(`code`),
  `province_id` = VALUES(`province_id`),
  `province_code` = VALUES(`province_code`),
  `name` = VALUES(`name`),
  `name_slug` = VALUES(`name_slug`),
  `type` = VALUES(`type`);

COMMIT;
