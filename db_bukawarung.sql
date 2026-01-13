-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 13 Jan 2026 pada 16.35
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_bukawarung`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_admin`
--

CREATE TABLE `tb_admin` (
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `admin_telp` varchar(20) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_admin`
--

INSERT INTO `tb_admin` (`admin_id`, `admin_name`, `username`, `password`, `admin_telp`, `admin_email`, `admin_address`) VALUES
(1, 'Gilang Ramadhan Herdian', 'admin', '827ccb0eea8a706c4c34a16891f84e7b', '083131811032', 'gilangrmdhn05@gmail.com', 'Jl. Calengka 23, Bumiwanngi, Ciparay, Kab.Bandung');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_category`
--

CREATE TABLE `tb_category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_category`
--

INSERT INTO `tb_category` (`category_id`, `category_name`) VALUES
(2, 'Handphone'),
(3, 'Laptop'),
(4, 'Earphone'),
(5, 'Pakaian Pria'),
(6, 'Pakaian Wanita'),
(7, 'Buah'),
(8, 'Sayuran');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_product`
--

CREATE TABLE `tb_product` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_price` int(11) NOT NULL,
  `product_description` text NOT NULL,
  `product_image` varchar(100) NOT NULL,
  `product_status` tinyint(1) NOT NULL,
  `date_create` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_product`
--

INSERT INTO `tb_product` (`product_id`, `category_id`, `product_name`, `product_price`, `product_description`, `product_image`, `product_status`, `date_create`) VALUES
(3, 3, 'HP', 4000000, '<p>Laptop <strong>HP (Hewlett-Packard)</strong> dirancang untuk kebutuhan <strong>kerja, kuliah, dan hiburan</strong> dengan performa stabil, desain elegan, serta kualitas build yang terpercaya. Cocok untuk pelajar, mahasiswa, pekerja kantoran, hingga penggunaan sehari-hari.</p>\r\n\r\n<p>Spesifikasi Umum</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Prosesor</strong>: Intel Core / AMD Ryzen</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>RAM</strong>: 8GB (Upgradeable*)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Penyimpanan</strong>: SSD 256GB / 512GB</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Layar</strong>: 14&rdquo; / 15.6&rdquo; HD / Full HD</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sistem Operasi</strong>: Windows 11</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Grafis</strong>: Integrated Graphics</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Konektivitas</strong>: WiFi, Bluetooth</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Port</strong>: USB, HDMI, Audio Jack</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Baterai</strong>: Tahan hingga 6&ndash;8 jam*</p>\r\n	</li>\r\n</ul>\r\n', 'produk1768075526.png', 1, '2026-01-10 20:04:49'),
(4, 3, 'Acer', 5000000, '<p>Laptop <strong>Acer</strong> merupakan pilihan ideal untuk <strong>kerja, kuliah, dan hiburan</strong> dengan performa handal, desain modern, serta harga yang kompetitif. Cocok untuk pengguna yang membutuhkan laptop <strong>cepat, awet, dan efisien</strong> untuk aktivitas sehari-hari.</p>\r\n\r\n<p>Spesifikasi Umum:</p>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Prosesor</strong>: Intel Core / AMD Ryzen</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>RAM</strong>: 8GB (Upgradeable*)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Storage</strong>: SSD 256GB / 512GB</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Layar</strong>: 14&rdquo; / 15.6&rdquo; HD / Full HD</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Sistem Operasi</strong>: Windows 11</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Grafis</strong>: Integrated Graphics</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Konektivitas</strong>: WiFi, Bluetooth</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Port</strong>: USB, HDMI, Audio Jack</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Baterai</strong>: Hingga 6&ndash;8 jam*</p>\r\n	</li>\r\n</ul>\r\n', 'produk1768075825.png', 1, '2026-01-10 20:10:25'),
(5, 2, 'Nokia 3310', 300000, '<p><strong>Nokia 3310</strong> adalah handphone legendaris yang terkenal dengan <strong>ketahanan luar biasa</strong>, <strong>baterai awet</strong>, dan <strong>desain klasik</strong>. Cocok untuk pengguna yang membutuhkan HP sederhana untuk <strong>telepon &amp; SMS</strong>, atau sebagai <strong>HP cadangan dan koleksi nostalgia</strong>.</p>\r\n\r\n<h3>Spesifikasi Produk</h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Model</strong>: Nokia 3310</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Jaringan</strong>: GSM</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Layar</strong>: Monochrome</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>SIM</strong>: Single SIM</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Fitur</strong>: Telepon, SMS, Alarm, Kalkulator, Game Snake</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Baterai</strong>: Li-Ion / Ni-MH (tergantung unit)</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Audio</strong>: Nada dering monophonic</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kamera</strong>: Tidak ada</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Internet</strong>: Tidak mendukung</p>\r\n	</li>\r\n</ul>\r\n', 'produk1768075884.png', 1, '2026-01-10 20:11:24'),
(6, 2, 'Nokia 1600', 250000, '<p><strong>Nokia 1600</strong> adalah handphone klasik dengan desain sederhana dan daya tahan tinggi. Dirancang khusus untuk <strong>telepon dan SMS</strong>, HP ini terkenal <strong>mudah digunakan</strong> serta memiliki <strong>baterai yang awet</strong>, cocok untuk penggunaan sehari-hari maupun sebagai HP cadangan.</p>\r\n\r\n<h3>Spesifikasi Produk</h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Model</strong>: Nokia 1600</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Jaringan</strong>: GSM</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Layar</strong>: Color Screen</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>SIM</strong>: Single SIM</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Fitur</strong>: Telepon, SMS, Alarm, Kalkulator, Radio FM*, Game bawaan</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Baterai</strong>: Li-Ion BL-5C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kamera</strong>: Tidak ada</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Internet</strong>: Tidak mendukung</p>\r\n	</li>\r\n</ul>\r\n', 'produk1768084898.png', 1, '2026-01-10 22:41:38'),
(7, 2, 'Nokia 1112', 350000, '<p><strong>Nokia 1112</strong> adalah handphone basic dengan desain simpel dan penggunaan yang sangat mudah. Dikenal dengan <strong>daya tahan tinggi</strong> serta <strong>baterai yang awet</strong>, HP ini ideal untuk <strong>telepon dan SMS</strong>, maupun sebagai <strong>HP cadangan</strong>.</p>\r\n\r\n<h3>Spesifikasi Produk</h3>\r\n\r\n<ul>\r\n	<li>\r\n	<p><strong>Model</strong>: Nokia 1112</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Jaringan</strong>: GSM</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Layar</strong>: Monochrome</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>SIM</strong>: Single SIM</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Fitur</strong>: Telepon, SMS, Alarm, Kalkulator, Game bawaan</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Baterai</strong>: Li-Ion BL-5C</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Kamera</strong>: Tidak ada</p>\r\n	</li>\r\n	<li>\r\n	<p><strong>Internet</strong>: Tidak mendukung</p>\r\n	</li>\r\n</ul>\r\n', 'produk1768084963.png', 1, '2026-01-10 22:42:43'),
(8, 4, 'Headset reguler', 15000, '<p><strong>Headset Reguler</strong> adalah pilihan tepat untuk kebutuhan <strong>mendengarkan musik, menonton video, dan komunikasi sehari-hari</strong>. Dengan desain ergonomis dan suara yang jernih, headset ini nyaman digunakan dalam waktu lama dan cocok untuk berbagai perangkat.</p>\r\n', 'produk1768085238.png', 1, '2026-01-10 22:47:18'),
(9, 4, 'Headset li-max reguler', 20000, '<p><strong>Headset Li-max Reguler</strong> adalah pilihan tepat untuk kebutuhan <strong>mendengarkan musik, menonton video, dan komunikasi sehari-hari</strong>. Dengan desain ergonomis dan suara yang jernih, headset ini nyaman digunakan dalam waktu lama dan cocok untuk berbagai perangkat.</p>\r\n', 'produk1768085302.png', 1, '2026-01-10 22:48:22'),
(10, 5, 'Kemeja polos', 12000, '<p><strong>Kemeja Polos Pria</strong> hadir dengan desain minimalis dan tampilan rapi yang cocok untuk berbagai kesempatan. Dibuat dari bahan berkualitas yang <strong>nyaman dipakai seharian</strong>, kemeja ini ideal untuk <strong>kerja, kuliah, acara formal, maupun casual</strong>.</p>\r\n', 'produk1768085446.png', 1, '2026-01-10 22:50:46'),
(11, 5, 'Baju koko', 150000, '<p><strong>Baju Koko Pria</strong> dirancang dengan desain sederhana namun elegan, cocok digunakan untuk <strong>ibadah, acara keagamaan, hingga kegiatan formal</strong>. Menggunakan bahan berkualitas yang <strong>adem, nyaman, dan tidak mudah kusut</strong>, sehingga nyaman dipakai sepanjang hari.</p>\r\n', 'produk1768085486.png', 1, '2026-01-10 22:51:26'),
(12, 6, 'Baju Muslim', 200000, '<p><strong>Baju Muslim Wanita</strong> dirancang dengan model yang <strong>modis namun tetap syar&rsquo;i</strong>, cocok untuk berbagai aktivitas mulai dari <strong>ibadah, acara formal, hingga pemakaian sehari-hari</strong>. Menggunakan bahan berkualitas yang <strong>adem, ringan, dan nyaman</strong>, memberikan tampilan anggun tanpa mengurangi kenyamanan.</p>\r\n', 'produk1768085538.png', 1, '2026-01-10 22:52:18'),
(13, 6, 'Kemeja', 230000, '<p><strong>Kemeja Wanita</strong> hadir dengan desain modern dan potongan yang rapi, cocok untuk <strong>kerja, kuliah, maupun aktivitas sehari-hari</strong>. Menggunakan bahan berkualitas yang <strong>nyaman dipakai, adem, dan ringan</strong>, kemeja ini memberikan tampilan <strong>anggun dan profesional</strong>.</p>\r\n', 'produk1768085570.png', 1, '2026-01-10 22:52:50'),
(14, 7, 'Pisang', 12000, '<p><strong>Buah Pisang Segar</strong> dipetik langsung dari kebun pilihan sehingga kualitasnya terjaga. Memiliki rasa <strong>manis alami</strong>, tekstur lembut, dan kaya nutrisi. Cocok dikonsumsi langsung maupun diolah menjadi berbagai makanan dan minuman.</p>\r\n', 'produk1768085601.png', 1, '2026-01-10 22:53:21'),
(15, 7, 'Rambutan', 15000, '<p><strong>Buah Rambutan Segar</strong> dipanen dari kebun pilihan dengan kualitas terbaik. Memiliki daging buah <strong>putih bening, manis, dan segar</strong>, cocok untuk dikonsumsi langsung maupun sebagai pelengkap hidangan.</p>\r\n', 'produk1768085630.png', 1, '2026-01-10 22:53:50'),
(16, 8, 'Brokoli', 4000, '<p><strong>Sayur Brokoli Segar</strong> dipanen dari kebun pilihan dan dijaga kesegarannya hingga sampai ke tangan Anda. Memiliki tekstur <strong>renyah</strong>, warna hijau segar, serta kaya akan nutrisi. Cocok untuk berbagai olahan masakan sehat.</p>\r\n', 'produk1768085657.png', 1, '2026-01-10 22:54:17'),
(17, 8, 'Kol', 3000, '<p><strong>Sayur Kol (Kubis) Segar</strong> dipanen dari kebun pilihan dan dijaga kesegarannya hingga sampai ke tangan Anda. Memiliki daun <strong>renyah</strong>, rasa segar alami, serta mudah diolah menjadi berbagai jenis masakan.</p>\r\n', 'produk1768085680.png', 1, '2026-01-10 22:54:40');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indeks untuk tabel `tb_category`
--
ALTER TABLE `tb_category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indeks untuk tabel `tb_product`
--
ALTER TABLE `tb_product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tb_category`
--
ALTER TABLE `tb_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `tb_product`
--
ALTER TABLE `tb_product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
