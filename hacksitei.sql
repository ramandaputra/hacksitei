-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 04, 2026 at 07:53 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `siteikw2`
--

-- --------------------------------------------------------

--
-- Table structure for table `ab_absensi`
--

CREATE TABLE `ab_absensi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nim_mahasiswa` varchar(255) NOT NULL,
  `class_id` bigint(20) UNSIGNED NOT NULL,
  `perkuliahan_id` bigint(20) UNSIGNED NOT NULL,
  `nama_dosen` varchar(255) NOT NULL,
  `mata_kuliah` varchar(255) NOT NULL,
  `attended_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `keterangan` enum('Hadir','Sakit','Izin','Alpha') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ab_gedung`
--

CREATE TABLE `ab_gedung` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_gedung` varchar(255) NOT NULL,
  `koordinat_latitude` varchar(255) NOT NULL,
  `koordinat_longitude` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ab_kelas`
--

CREATE TABLE `ab_kelas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kelas` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ab_matakuliah`
--

CREATE TABLE `ab_matakuliah` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_mk` varchar(255) NOT NULL,
  `mk` varchar(255) NOT NULL,
  `kelas_id` varchar(255) NOT NULL,
  `prodi_id` varchar(255) NOT NULL,
  `sks` varchar(255) NOT NULL,
  `semester_id` varchar(255) NOT NULL,
  `nip_dosen` varchar(255) NOT NULL,
  `dosen_2` varchar(255) DEFAULT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat') NOT NULL,
  `jam` varchar(255) NOT NULL,
  `ruangan_id` varchar(255) NOT NULL,
  `kuota` varchar(255) NOT NULL,
  `jenis` varchar(255) NOT NULL,
  `rps_pertemuan_1` varchar(255) NOT NULL,
  `rps_pertemuan_2` varchar(255) NOT NULL,
  `rps_pertemuan_3` varchar(255) NOT NULL,
  `rps_pertemuan_4` varchar(255) NOT NULL,
  `rps_pertemuan_5` varchar(255) NOT NULL,
  `rps_pertemuan_6` varchar(255) NOT NULL,
  `rps_pertemuan_7` varchar(255) NOT NULL,
  `rps_pertemuan_8` varchar(255) NOT NULL,
  `rps_pertemuan_9` varchar(255) NOT NULL,
  `rps_pertemuan_10` varchar(255) NOT NULL,
  `rps_pertemuan_11` varchar(255) NOT NULL,
  `rps_pertemuan_12` varchar(255) NOT NULL,
  `rps_pertemuan_13` varchar(255) NOT NULL,
  `rps_pertemuan_14` varchar(255) NOT NULL,
  `rps_pertemuan_15` varchar(255) NOT NULL,
  `rps_pertemuan_16` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ab_perkuliahan`
--

CREATE TABLE `ab_perkuliahan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mata_kuliah_id` bigint(20) UNSIGNED NOT NULL,
  `nomor_pertemuan` int(10) UNSIGNED NOT NULL,
  `materi` text NOT NULL,
  `jenis_perkuliahan` enum('Luring','Daring') NOT NULL,
  `buka_pertemuan` int(11) DEFAULT NULL,
  `status` enum('Perkuliahan Dimulai','Perkuliahan Selesai') NOT NULL DEFAULT 'Perkuliahan Dimulai',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ab_rpsmateri`
--

CREATE TABLE `ab_rpsmateri` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `perkuliahan_id` bigint(20) UNSIGNED NOT NULL,
  `kesesuaian` enum('Sesuai','Tidak Sesuai') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ab_ruangan`
--

CREATE TABLE `ab_ruangan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_ruangan` varchar(255) NOT NULL,
  `gedung_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `barangs`
--

CREATE TABLE `barangs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_barang` varchar(255) NOT NULL,
  `nama_barang` varchar(255) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Tersedia',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barangs`
--

INSERT INTO `barangs` (`id`, `kode_barang`, `nama_barang`, `jumlah`, `status`, `created_at`, `updated_at`) VALUES
(1, '001', 'Infocus 001', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(2, '002', 'Infocus 002', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(3, '003', 'Infocus 003', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(4, '004', 'Infocus 004', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(5, 'RW', 'Absen Rekayasa Web', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(6, 'IMK', 'Absen IMK', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(7, 'MMD', 'Absen Multimedia', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(8, 'RC1TI', 'Kunci RC1TI', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(9, 'C314', 'Kunci C314', 1, 'Tersedia', '2026-02-04 06:04:55', '2026-02-04 06:04:55');

-- --------------------------------------------------------

--
-- Table structure for table `batal_seminar`
--

CREATE TABLE `batal_seminar` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_sempro_id` varchar(255) DEFAULT NULL,
  `penjadwalan_skripsi_id` varchar(255) DEFAULT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `pembimbingsatu_nip` varchar(255) DEFAULT NULL,
  `pembimbingdua_nip` varchar(255) DEFAULT NULL,
  `pengujisatu_nip` varchar(255) DEFAULT NULL,
  `pengujidua_nip` varchar(255) DEFAULT NULL,
  `pengujitiga_nip` varchar(255) DEFAULT NULL,
  `prodi_id` varchar(255) NOT NULL,
  `jenis_seminar` varchar(255) NOT NULL,
  `judul_skripsi` varchar(255) NOT NULL,
  `tanggal` varchar(255) DEFAULT NULL,
  `waktu` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `alasan` varchar(255) DEFAULT NULL,
  `dibuat_oleh` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_dokumen`
--

CREATE TABLE `doc_dokumen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_created` varchar(255) NOT NULL,
  `jenis_user` enum('dosen','plp','admin') NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nomor_dokumen` varchar(255) DEFAULT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `tgl_dokumen` date NOT NULL,
  `kategori` varchar(20) NOT NULL DEFAULT 'lainnya',
  `semester` varchar(255) NOT NULL,
  `url_dokumen` varchar(255) DEFAULT NULL,
  `url_dokumen_lokal` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_dokumen_mentions`
--

CREATE TABLE `doc_dokumen_mentions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `dokumen_id` bigint(20) UNSIGNED NOT NULL,
  `user_mentioned` varchar(255) NOT NULL,
  `jenis_user` enum('dosen','plp','admin','mahasiswa','angkatan') NOT NULL,
  `accepted` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_logo`
--

CREATE TABLE `doc_logo` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(20) NOT NULL,
  `url` varchar(255) NOT NULL,
  `position` enum('kiri','kanan') NOT NULL DEFAULT 'kiri',
  `is_mandatory` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_penerima_sertifikat`
--

CREATE TABLE `doc_penerima_sertifikat` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` char(36) NOT NULL DEFAULT uuid(),
  `sertifikat_id` bigint(20) UNSIGNED NOT NULL,
  `nomor_sertif` varchar(255) DEFAULT NULL,
  `user_penerima` varchar(255) DEFAULT NULL,
  `jenis_penerima` enum('dosen','staf','mahasiswa','lainnya') NOT NULL DEFAULT 'lainnya',
  `nama_penerima` varchar(255) DEFAULT NULL,
  `nama_display` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_pengumuman`
--

CREATE TABLE `doc_pengumuman` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_created` varchar(255) NOT NULL,
  `jenis_user` enum('dosen','admin','plp') NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nomor_pengumuman` varchar(255) DEFAULT NULL,
  `isi` varchar(255) NOT NULL,
  `tgl_batas_pengumuman` date NOT NULL,
  `kategori` varchar(20) NOT NULL,
  `semester` varchar(25) NOT NULL,
  `url_dokumen` varchar(255) DEFAULT NULL,
  `url_dokumen_lokal` varchar(255) DEFAULT NULL,
  `for_all_dosen` tinyint(1) DEFAULT NULL,
  `for_all_staf` tinyint(1) DEFAULT NULL,
  `for_all_mahasiswa` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_pengumuman_mentions`
--

CREATE TABLE `doc_pengumuman_mentions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pengumuman_id` bigint(20) UNSIGNED NOT NULL,
  `user_mentioned` varchar(255) NOT NULL,
  `jenis_user` enum('dosen','plp','admin','mahasiswa','angkatan') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_sertifikat`
--

CREATE TABLE `doc_sertifikat` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_created` varchar(255) NOT NULL,
  `jenis_user` enum('dosen','admin','plp') NOT NULL,
  `sign_by` varchar(255) NOT NULL,
  `signer_role` varchar(255) NOT NULL,
  `rejected_by` varchar(255) DEFAULT NULL,
  `nama` varchar(255) NOT NULL,
  `isi` varchar(255) DEFAULT NULL,
  `alasan_ditolak` varchar(255) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'staf_jurusan',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_sertif_logo`
--

CREATE TABLE `doc_sertif_logo` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sertifikat_id` bigint(20) UNSIGNED NOT NULL,
  `logo_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_surat`
--

CREATE TABLE `doc_surat` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_created` varchar(255) NOT NULL,
  `role_handler` varchar(255) DEFAULT NULL,
  `jenis_user` enum('dosen','plp','admin','mahasiswa') NOT NULL,
  `prodi_user` int(11) NOT NULL,
  `role_tujuan` int(11) NOT NULL,
  `role_rejected` int(11) DEFAULT NULL,
  `nama` varchar(255) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `url_lampiran` varchar(255) DEFAULT NULL,
  `url_lampiran_lokal` varchar(255) DEFAULT NULL,
  `alasan_ditolak` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `keterangan_status` varchar(255) NOT NULL,
  `nomor_surat` varchar(255) DEFAULT NULL,
  `semester` varchar(255) NOT NULL,
  `url_surat_jadi` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doc_surat_cuti`
--

CREATE TABLE `doc_surat_cuti` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_created` varchar(255) NOT NULL,
  `jenis_user` enum('dosen','plp','admin','mahasiswa') NOT NULL,
  `status` enum('staf_jurusan','proses','diterima','ditolak') NOT NULL DEFAULT 'staf_jurusan',
  `lama_cuti` int(11) NOT NULL,
  `jenis_cuti` enum('tahunan','besar','sakit','melahirkan','kepentingan','diluar tanggungan negara') NOT NULL DEFAULT 'tahunan',
  `mulai_cuti` date NOT NULL,
  `selesai_cuti` date NOT NULL,
  `alamat_cuti` varchar(255) NOT NULL,
  `alasan_cuti` varchar(255) NOT NULL,
  `nomor_telepon` varchar(15) NOT NULL,
  `tanda_tangan` varchar(255) NOT NULL,
  `alasan_ditolak` varchar(255) DEFAULT NULL,
  `role_rejected` varchar(255) DEFAULT NULL,
  `url_lampiran` varchar(255) DEFAULT NULL,
  `url_lampiran_lokal` varchar(255) DEFAULT NULL,
  `nama_penandatangan_akhir` varchar(255) DEFAULT NULL,
  `jabatan_penandatangan_akhir` varchar(255) DEFAULT NULL,
  `nip_penandatangan_akhir` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `prodi_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nip` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nama_singkat` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id`, `role_id`, `prodi_id`, `nip`, `password`, `nama`, `nama_singkat`, `email`, `created_at`, `updated_at`) VALUES
(1, 5, 0, 'nipd1', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen1', 'D1', 'dosen1@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:40:57'),
(2, 8, 3, 'nipd2', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen2', 'D2', 'dosen2@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:41:59'),
(3, 11, 3, 'nipd3', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen3', 'D3', 'dosen3@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:41:18'),
(4, NULL, 3, 'nipd4', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen4', 'D4', 'dosen4@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:39:28'),
(5, NULL, 3, 'nipd5', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen5', 'D5', 'dosen5@gmail.com', '2026-02-03 23:04:55', '2026-02-03 23:14:02'),
(6, NULL, 3, 'nipd6', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen6', 'D6', 'dosen6@gmail.com', '2026-02-03 23:04:55', '2026-02-03 23:14:02'),
(7, NULL, 3, 'nipd7', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen7', 'D7', 'dosen7@gmail.com', '2026-02-03 23:04:55', '2026-02-03 23:14:02'),
(8, NULL, 3, 'nipd8', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen8', 'D8', 'dosen8@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:34:49'),
(9, NULL, 3, 'nipd9', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen9', 'D9', 'dosen9@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:35:18'),
(10, NULL, 3, 'nipd10', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen10', 'D10', 'dosen10@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:41:28'),
(11, NULL, 3, 'nipd11', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen11', 'D11', 'dosen11@gmail.com', '2026-02-03 23:04:55', '2026-02-04 06:35:24'),
(12, NULL, 3, 'nipd12', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen12', 'D12', 'dosen12@gmail.com', '2026-02-03 23:04:55', '2026-02-03 23:14:02'),
(13, NULL, 3, 'nipd13', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen13', 'D13', 'dosen13@gmail.com', '2026-02-03 23:04:55', '2026-02-03 23:14:02'),
(14, NULL, 3, 'nipd14', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen14', 'D14', 'dosen14@gmail.com', '2026-02-03 23:04:55', '2026-02-03 23:14:02'),
(15, NULL, 3, 'nipd15', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Dosen15', 'D14', 'dosen15@gmail.com', '2026-02-03 23:04:55', '2026-02-03 23:14:02');

-- --------------------------------------------------------

--
-- Table structure for table `kapasitas_bimbingan`
--

CREATE TABLE `kapasitas_bimbingan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kapasitas_kp` varchar(255) NOT NULL DEFAULT '10',
  `kapasitas_skripsi` varchar(255) NOT NULL DEFAULT '10',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kapasitas_bimbingan`
--

INSERT INTO `kapasitas_bimbingan` (`id`, `kapasitas_kp`, `kapasitas_skripsi`, `created_at`, `updated_at`) VALUES
(1, '10', '10', '2026-02-04 06:04:55', '2026-02-04 06:04:55');

-- --------------------------------------------------------

--
-- Table structure for table `konsentrasi`
--

CREATE TABLE `konsentrasi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_konsentrasi` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `konsentrasi`
--

INSERT INTO `konsentrasi` (`id`, `nama_konsentrasi`, `created_at`, `updated_at`) VALUES
(1, 'Teknik Tenaga Listrik', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(2, 'Teknik Telekomunikasi', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(3, 'Komputasi Cerdas dan Visualiasi', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(4, 'Rekayasa Perangkat Lunak', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(5, 'Komputasi Berbasis Jaringan', '2026-02-04 06:04:55', '2026-02-04 06:04:55');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `prodi_id` bigint(20) UNSIGNED NOT NULL,
  `konsentrasi_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nim` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `angkatan` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `role_id`, `prodi_id`, `konsentrasi_id`, `nim`, `nama`, `angkatan`, `email`, `password`, `created_at`, `updated_at`) VALUES
(1, NULL, 3, 4, '1807125148', 'Mahasiswa 1', '2022', 'mahasiswa1@gmail.com', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', '2026-02-04 06:04:55', '2026-02-04 06:47:02'),
(2, NULL, 3, 3, '1807125149', 'Mahasiswa 2', '2022', 'mahasiswa2@gmail.com', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', '2026-02-04 06:04:55', '2026-02-04 06:47:49'),
(3, NULL, 3, 5, '1807125150', 'Mahasiswa 3', '2022', 'mahasiswa3@gmail.com', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', '2026-02-04 06:04:55', '2026-02-04 06:48:31');

-- --------------------------------------------------------

--
-- Table structure for table `mbkm`
--

CREATE TABLE `mbkm` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `prodi_id` varchar(255) NOT NULL,
  `semester` varchar(255) NOT NULL,
  `konsentrasi_id` varchar(255) NOT NULL,
  `program_id` varchar(255) NOT NULL,
  `perusahaan` varchar(255) NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `bidang_usaha` varchar(255) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `rincian` varchar(255) DEFAULT NULL,
  `rincian_link` varchar(255) DEFAULT NULL,
  `mulai_kegiatan` date NOT NULL,
  `selesai_kegiatan` date NOT NULL,
  `batas` varchar(255) NOT NULL,
  `surat_rekomendasi` varchar(255) NOT NULL,
  `krs_berjalan` varchar(255) NOT NULL,
  `persetujuan_pa` varchar(255) NOT NULL,
  `dosen_pa` varchar(255) NOT NULL,
  `transkrip` varchar(255) DEFAULT NULL,
  `tanggal_disetujui` date DEFAULT NULL,
  `tanggal_dikonversi` date DEFAULT NULL,
  `alasan_undur_diri` varchar(255) DEFAULT NULL,
  `surat_pengunduran` varchar(255) DEFAULT NULL,
  `status` enum('Usulan','Disetujui','Ditolak','Usulan konversi nilai','Konversi diterima','Konversi ditolak','Nilai sudah keluar','Usulan pengunduran diri','Mengundurkan diri') NOT NULL DEFAULT 'Usulan',
  `catatan` varchar(255) NOT NULL DEFAULT '-',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_konversi`
--

CREATE TABLE `mbkm_konversi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mbkm_id` varchar(255) NOT NULL,
  `nama_nilai_matkul` varchar(255) NOT NULL,
  `subjek_mbkm` varchar(255) DEFAULT NULL,
  `kode_matkul` varchar(255) NOT NULL,
  `sks` varchar(255) NOT NULL,
  `jenis_matkul` enum('W','P') NOT NULL,
  `bobot` varchar(255) DEFAULT NULL,
  `nilai_sks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_logbook`
--

CREATE TABLE `mbkm_logbook` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mbkm_id` bigint(20) UNSIGNED NOT NULL,
  `input_date` date NOT NULL,
  `file` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_penilaian_mbkm`
--

CREATE TABLE `mbkm_penilaian_mbkm` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mbkm_id` bigint(20) UNSIGNED NOT NULL,
  `nama_penilaian` varchar(255) NOT NULL,
  `nilai` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_program`
--

CREATE TABLE `mbkm_program` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_sertifikat`
--

CREATE TABLE `mbkm_sertifikat` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `mbkm_id` varchar(255) NOT NULL,
  `file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(3, '2022_07_11_090524_create_prodis_table', 1),
(4, '2022_07_13_074249_create_dosens_table', 1),
(5, '2022_07_13_074534_create_mahasiswas_table', 1),
(6, '2022_07_13_084256_create_roles_table', 1),
(7, '2022_07_13_160542_create_konsentrasis_table', 1),
(8, '2022_07_29_160539_create_penjadwalan_k_p_s_table', 1),
(9, '2022_07_29_161937_create_penjadwalan_sempros_table', 1),
(10, '2022_07_30_032934_create_penilaian_sempro_pembimbings_table', 1),
(11, '2022_07_30_033532_create_penilaian_sempro_pengujis_table', 1),
(12, '2022_08_12_030430_create_penjadwalan_skripsis_table', 1),
(13, '2022_08_12_030717_create_penilaian_skripsi_pembimbings_table', 1),
(14, '2022_08_12_031017_create_penilaian_skripsi_pengujis_table', 1),
(15, '2023_01_02_102541_create_penilaian_k_p_pengujis_table', 1),
(16, '2023_01_02_102813_create_penilaian_k_p_pembimbings_table', 1),
(17, '2023_03_01_163224_create_pendaftaran_kps_table', 1),
(18, '2023_05_05_134037_create_pendaftaran_skripsi_table', 1),
(19, '2023_11_11_161230_create_peminjamen_table', 1),
(20, '2023_11_15_055112_create_barangs_table', 1),
(21, '2023_11_19_132104_create_kapasitas_bimbingan_table', 1),
(22, '2024_01_23_124843_create_publikasi_jurnal_table', 1),
(23, '2024_02_03_220221_create_dokumens_table', 1),
(24, '2024_02_03_220235_create_pengumumen_table', 1),
(25, '2024_02_03_220252_create_surat_cutis_table', 1),
(26, '2024_02_03_220302_create_surats_table', 1),
(27, '2024_02_03_220722_create_dokumen_mentions_table', 1),
(28, '2024_02_03_220736_create_pengumuman_mentions_table', 1),
(29, '2024_02_05_210925_create_sertifikats_table', 1),
(30, '2024_02_10_130352_create_penerima_sertifikats_table', 1),
(31, '2024_02_12_193300_create_logos_table', 1),
(32, '2024_02_13_013859_create_semesters_table', 1),
(33, '2024_03_07_234247_create_sertifikat_logos_table', 1),
(34, '2024_03_23_180536_ab_matakuliah', 1),
(35, '2024_03_23_181454_ab_gedung', 1),
(36, '2024_03_23_181542_ab_ruangan', 1),
(37, '2024_03_23_183437_ab_kelas', 1),
(38, '2024_04_05_225450_create_mbkm_table', 1),
(39, '2024_04_05_225522_create_mbkm_sertifikat_table', 1),
(40, '2024_04_05_225536_create_mbkm_programs_table', 1),
(41, '2024_04_05_230151_create_mbkm_konversi_table', 1),
(42, '2024_04_09_053631_create_logbooks_table', 1),
(43, '2024_05_17_143231_ab_rpsmateri', 1),
(44, '2024_05_28_232445_create_penilaian_mbkm', 1),
(45, '2024_05_30_021905_create_pr__proposals_table', 1),
(46, '2024_05_30_021917_create_pr__skripsis_table', 1),
(47, '2024_06_23_165654_create_batal_seminars_table', 1),
(48, '2024_06_26_192201_ab_perkuliahan', 1),
(49, '2024_06_27_170427_ab_absensi', 1);

-- --------------------------------------------------------

--
-- Table structure for table `peminjamen`
--

CREATE TABLE `peminjamen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `peminjam` varchar(255) NOT NULL,
  `barang_satu` bigint(20) UNSIGNED NOT NULL,
  `barang_dua` bigint(20) UNSIGNED DEFAULT NULL,
  `barang_tiga` bigint(20) UNSIGNED DEFAULT NULL,
  `tujuan` varchar(255) NOT NULL,
  `ruangan` varchar(255) NOT NULL,
  `waktu_pinjam` datetime DEFAULT NULL,
  `penerima` varchar(255) DEFAULT NULL,
  `waktu_kembali` datetime DEFAULT NULL,
  `pengembali` varchar(255) DEFAULT NULL,
  `jaminan` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Usulan'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran_kp`
--

CREATE TABLE `pendaftaran_kp` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_nim` bigint(20) UNSIGNED NOT NULL,
  `prodi_id` bigint(20) UNSIGNED NOT NULL,
  `konsentrasi_id` bigint(20) UNSIGNED NOT NULL,
  `krs_berjalan` varchar(255) NOT NULL,
  `transkip_nilai` varchar(255) NOT NULL,
  `dosen_pembimbing_nip` varchar(255) NOT NULL,
  `nama_perusahaan` varchar(255) NOT NULL,
  `alamat_perusahaan` varchar(255) NOT NULL,
  `bidang_usaha` varchar(255) NOT NULL,
  `tanggal_rencana` varchar(255) NOT NULL,
  `tgl_created_usulankp` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usulankp_admin` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usulankp_pembimbing` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usulankp_koordinator` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usulankp_kaprodi` varchar(255) DEFAULT NULL,
  `surat_balasan` varchar(255) DEFAULT NULL,
  `tanggal_mulai` varchar(255) DEFAULT NULL,
  `tgl_created_balasan` varchar(255) DEFAULT NULL,
  `tgl_disetujui_balasan` varchar(255) DEFAULT NULL,
  `judul_laporan` varchar(255) DEFAULT NULL,
  `laporan_kp` varchar(255) DEFAULT NULL,
  `kpti_11` varchar(255) DEFAULT NULL,
  `sti_31` varchar(255) DEFAULT NULL,
  `tgl_created_semkp` varchar(255) DEFAULT NULL,
  `tgl_disetujui_semkp_admin` varchar(255) DEFAULT NULL,
  `tgl_disetujui_semkp_pembimbing` varchar(255) DEFAULT NULL,
  `tgl_disetujui_semkp_koordinator` varchar(255) DEFAULT NULL,
  `tgl_disetujui_semkp_kaprodi` varchar(255) DEFAULT NULL,
  `tgl_dijadwalkan` varchar(255) DEFAULT NULL,
  `tgl_selesai_semkp` varchar(255) DEFAULT NULL,
  `kpti_10` varchar(255) DEFAULT NULL,
  `laporan_akhir` varchar(255) DEFAULT NULL,
  `tgl_created_kpti10` varchar(255) DEFAULT NULL,
  `tgl_disetujui_kpti_10_koordinator` varchar(255) DEFAULT NULL,
  `tgl_disetujui_kpti_10_kaprodi` varchar(255) DEFAULT NULL,
  `alasan` varchar(255) DEFAULT NULL,
  `pesan` varchar(255) DEFAULT NULL,
  `jenis_usulan` varchar(255) NOT NULL DEFAULT 'Usulan Kerja Praktek',
  `status_kp` varchar(255) NOT NULL DEFAULT 'USULAN KP',
  `keterangan` varchar(255) NOT NULL DEFAULT 'Menunggu persetujuan Admin Prodi',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran_skripsi`
--

CREATE TABLE `pendaftaran_skripsi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_nim` bigint(20) UNSIGNED NOT NULL,
  `prodi_id` bigint(20) UNSIGNED NOT NULL,
  `konsentrasi_id` bigint(20) UNSIGNED NOT NULL,
  `judul_skripsi` varchar(255) NOT NULL,
  `krs_berjalan` varchar(255) NOT NULL,
  `khs` varchar(255) NOT NULL,
  `transkip_nilai` varchar(255) NOT NULL,
  `pembimbing_1_nip` varchar(255) NOT NULL,
  `pembimbing_2_nip` varchar(255) DEFAULT NULL,
  `tgl_created_usuljudul` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usuljudul_admin` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usuljudul_pemb1` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usuljudul_pemb2` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usuljudul_koordinator` varchar(255) DEFAULT NULL,
  `tgl_disetujui_usuljudul_kaprodi` varchar(255) DEFAULT NULL,
  `logbook` varchar(255) DEFAULT NULL,
  `naskah` varchar(255) DEFAULT NULL,
  `naskah_proposal` varchar(255) DEFAULT NULL,
  `sti_30` varchar(255) DEFAULT NULL,
  `sti_31` varchar(255) DEFAULT NULL,
  `tgl_created_sempro` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sempro_pemb1` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sempro_pemb2` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sempro_admin` varchar(255) DEFAULT NULL,
  `tgl_disetujui_jadwalsempro` varchar(255) DEFAULT NULL,
  `tgl_semproselesai` varchar(255) DEFAULT NULL,
  `sti_22` varchar(255) DEFAULT NULL,
  `tgl_created_perpanjangan1` varchar(255) DEFAULT NULL,
  `tgl_disetujui_perpanjangan1_pemb1` varchar(255) DEFAULT NULL,
  `tgl_disetujui_perpanjangan1_kaprodi` varchar(255) DEFAULT NULL,
  `tgl_created_perpanjangan2` varchar(255) DEFAULT NULL,
  `tgl_disetujui_perpanjangan2_pemb1` varchar(255) DEFAULT NULL,
  `tgl_disetujui_perpanjangan2_kaprodi` varchar(255) DEFAULT NULL,
  `skor_turnitin` varchar(255) DEFAULT NULL,
  `resume_turnitin` varchar(255) DEFAULT NULL,
  `sti_9` varchar(255) DEFAULT NULL,
  `konsultasi_pa` varchar(255) DEFAULT NULL,
  `toefl` varchar(255) DEFAULT NULL,
  `pasang_poster` varchar(255) DEFAULT NULL,
  `sti_10` varchar(255) DEFAULT NULL,
  `url_poster` varchar(255) DEFAULT NULL,
  `tgl_created_sidang` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sidang_admin` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sidang_pemb1` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sidang_pemb2` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sidang_koordinator` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sidang_kaprodi` varchar(255) DEFAULT NULL,
  `tgl_disetujui_jadwal_sidang` varchar(255) DEFAULT NULL,
  `tgl_selesai_sidang` varchar(255) DEFAULT NULL,
  `sti_17` varchar(255) DEFAULT NULL,
  `sti_29` varchar(255) DEFAULT NULL,
  `tgl_created_sti_17` varchar(255) DEFAULT NULL,
  `tgl_disetujui_sti_17_koordinator` varchar(255) DEFAULT NULL,
  `sti_23` varchar(255) DEFAULT NULL,
  `tgl_created_revisi` varchar(255) DEFAULT NULL,
  `tgl_disetujui_revisi_pemb1` varchar(255) DEFAULT NULL,
  `tgl_disetujui_revisi_kaprodi` varchar(255) DEFAULT NULL,
  `tgl_revisi_spesial` varchar(255) DEFAULT NULL,
  `alasan` varchar(255) DEFAULT NULL,
  `jenis_usulan` varchar(255) NOT NULL DEFAULT 'Usulan Judul Skripsi',
  `status_skripsi` varchar(255) NOT NULL DEFAULT 'USULAN JUDUL',
  `keterangan` varchar(255) NOT NULL DEFAULT 'Menunggu persetujuan Admin Prodi',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_kp_pembimbing`
--

CREATE TABLE `penilaian_kp_pembimbing` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_kp_id` bigint(20) UNSIGNED NOT NULL,
  `pembimbing_nip` varchar(255) NOT NULL,
  `presentasi` varchar(255) DEFAULT NULL,
  `materi` varchar(255) DEFAULT NULL,
  `tanya_jawab` varchar(255) DEFAULT NULL,
  `total_nilai_huruf` varchar(255) DEFAULT NULL,
  `total_nilai_angka` varchar(255) DEFAULT NULL,
  `catatan1` varchar(255) DEFAULT NULL,
  `catatan2` varchar(255) DEFAULT NULL,
  `catatan3` varchar(255) DEFAULT NULL,
  `nilai_pembimbing_lapangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_kp_penguji`
--

CREATE TABLE `penilaian_kp_penguji` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_kp_id` bigint(20) UNSIGNED NOT NULL,
  `penguji_nip` varchar(255) NOT NULL,
  `presentasi` varchar(255) DEFAULT NULL,
  `materi` varchar(255) DEFAULT NULL,
  `tanya_jawab` varchar(255) DEFAULT NULL,
  `revisi_naskah1` varchar(255) DEFAULT NULL,
  `revisi_naskah2` varchar(255) DEFAULT NULL,
  `revisi_naskah3` varchar(255) DEFAULT NULL,
  `revisi_naskah4` varchar(255) DEFAULT NULL,
  `revisi_naskah5` varchar(255) DEFAULT NULL,
  `total_nilai_huruf` varchar(255) DEFAULT NULL,
  `total_nilai_angka` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_sempro_pembimbing`
--

CREATE TABLE `penilaian_sempro_pembimbing` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_sempro_id` bigint(20) UNSIGNED NOT NULL,
  `pembimbing_nip` varchar(255) NOT NULL,
  `penguasaan_dasar_teori` varchar(255) DEFAULT NULL,
  `tingkat_penguasaan_materi` varchar(255) DEFAULT NULL,
  `tinjauan_pustaka` varchar(255) DEFAULT NULL,
  `tata_tulis` varchar(255) DEFAULT NULL,
  `sikap_dan_kepribadian` varchar(255) DEFAULT NULL,
  `total_nilai_angka` varchar(255) DEFAULT NULL,
  `total_nilai_huruf` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_sempro_penguji`
--

CREATE TABLE `penilaian_sempro_penguji` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_sempro_id` bigint(20) UNSIGNED NOT NULL,
  `penguji_nip` varchar(255) NOT NULL,
  `presentasi` varchar(255) DEFAULT NULL,
  `tingkat_penguasaan_materi` varchar(255) DEFAULT NULL,
  `keaslian` varchar(255) DEFAULT NULL,
  `ketepatan_metodologi` varchar(255) DEFAULT NULL,
  `penguasaan_dasar_teori` varchar(255) DEFAULT NULL,
  `kecermatan_perumusan_masalah` varchar(255) DEFAULT NULL,
  `tinjauan_pustaka` varchar(255) DEFAULT NULL,
  `tata_tulis` varchar(255) DEFAULT NULL,
  `sumbangan_pemikiran` varchar(255) DEFAULT NULL,
  `revisi_naskah1` varchar(255) DEFAULT NULL,
  `revisi_naskah2` varchar(255) DEFAULT NULL,
  `revisi_naskah3` varchar(255) DEFAULT NULL,
  `revisi_naskah4` varchar(255) DEFAULT NULL,
  `revisi_naskah5` varchar(255) DEFAULT NULL,
  `total_nilai_huruf` varchar(255) DEFAULT NULL,
  `total_nilai_angka` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_skripsi_pembimbing`
--

CREATE TABLE `penilaian_skripsi_pembimbing` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_skripsi_id` bigint(20) UNSIGNED NOT NULL,
  `pembimbing_nip` varchar(255) NOT NULL,
  `penguasaan_dasar_teori` varchar(255) DEFAULT NULL,
  `tingkat_penguasaan_materi` varchar(255) DEFAULT NULL,
  `tinjauan_pustaka` varchar(255) DEFAULT NULL,
  `tata_tulis` varchar(255) DEFAULT NULL,
  `hasil_dan_pembahasan` varchar(255) DEFAULT NULL,
  `sikap_dan_kepribadian` varchar(255) DEFAULT NULL,
  `total_nilai_angka` varchar(255) DEFAULT NULL,
  `total_nilai_huruf` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_skripsi_penguji`
--

CREATE TABLE `penilaian_skripsi_penguji` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_skripsi_id` bigint(20) UNSIGNED NOT NULL,
  `penguji_nip` varchar(255) NOT NULL,
  `presentasi` varchar(255) DEFAULT NULL,
  `tingkat_penguasaan_materi` varchar(255) DEFAULT NULL,
  `keaslian` varchar(255) DEFAULT NULL,
  `ketepatan_metodologi` varchar(255) DEFAULT NULL,
  `penguasaan_dasar_teori` varchar(255) DEFAULT NULL,
  `kecermatan_perumusan_masalah` varchar(255) DEFAULT NULL,
  `tinjauan_pustaka` varchar(255) DEFAULT NULL,
  `tata_tulis` varchar(255) DEFAULT NULL,
  `tools` varchar(255) DEFAULT NULL,
  `penyajian_data` varchar(255) DEFAULT NULL,
  `hasil` varchar(255) DEFAULT NULL,
  `pembahasan` varchar(255) DEFAULT NULL,
  `kesimpulan` varchar(255) DEFAULT NULL,
  `luaran` varchar(255) DEFAULT NULL,
  `sumbangan_pemikiran` varchar(255) DEFAULT NULL,
  `revisi_naskah1` varchar(255) DEFAULT NULL,
  `revisi_naskah2` varchar(255) DEFAULT NULL,
  `revisi_naskah3` varchar(255) DEFAULT NULL,
  `revisi_naskah4` varchar(255) DEFAULT NULL,
  `revisi_naskah5` varchar(255) DEFAULT NULL,
  `total_nilai_huruf` varchar(255) DEFAULT NULL,
  `total_nilai_angka` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penjadwalan_kp`
--

CREATE TABLE `penjadwalan_kp` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `pembimbing_nip` varchar(255) NOT NULL,
  `penguji_nip` varchar(255) DEFAULT NULL,
  `prodi_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_seminar` varchar(255) NOT NULL DEFAULT 'KP',
  `judul_kp` varchar(255) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `waktu` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `status_seminar` varchar(255) NOT NULL DEFAULT '0',
  `dibuat_oleh` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penjadwalan_sempro`
--

CREATE TABLE `penjadwalan_sempro` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `pembimbingsatu_nip` varchar(255) NOT NULL,
  `pembimbingdua_nip` varchar(255) DEFAULT NULL,
  `pengujisatu_nip` varchar(255) DEFAULT NULL,
  `pengujidua_nip` varchar(255) DEFAULT NULL,
  `pengujitiga_nip` varchar(255) DEFAULT NULL,
  `prodi_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_seminar` varchar(255) NOT NULL DEFAULT 'Proposal',
  `judul_proposal` varchar(255) NOT NULL,
  `revisi_proposal` varchar(255) DEFAULT NULL,
  `catatan1` varchar(255) DEFAULT NULL,
  `catatan2` varchar(255) DEFAULT NULL,
  `catatan3` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `waktu` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `status_seminar` varchar(255) NOT NULL DEFAULT '0',
  `dibuat_oleh` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penjadwalan_skripsi`
--

CREATE TABLE `penjadwalan_skripsi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `pembimbingsatu_nip` varchar(255) NOT NULL,
  `pembimbingdua_nip` varchar(255) DEFAULT NULL,
  `pengujisatu_nip` varchar(255) DEFAULT NULL,
  `pengujidua_nip` varchar(255) DEFAULT NULL,
  `pengujitiga_nip` varchar(255) DEFAULT NULL,
  `prodi_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_seminar` varchar(255) NOT NULL DEFAULT 'Skripsi',
  `judul_skripsi` varchar(255) DEFAULT NULL,
  `revisi_skripsi` varchar(255) DEFAULT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `waktu` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `status_seminar` varchar(255) NOT NULL DEFAULT '0',
  `dibuat_oleh` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_prodi` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id`, `nama_prodi`, `created_at`, `updated_at`) VALUES
(1, 'Teknik Elektro D3', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(2, 'Teknik Elektro S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(3, 'Teknik Informatika S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55');

-- --------------------------------------------------------

--
-- Table structure for table `pr_proposals`
--

CREATE TABLE `pr_proposals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pendaftaran_skripsi` bigint(20) UNSIGNED NOT NULL,
  `bimbingan` int(11) NOT NULL DEFAULT 0,
  `progress_report` int(11) NOT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `mahasiswa_nama` varchar(255) NOT NULL,
  `pembimbing_nip` varchar(255) NOT NULL,
  `pembimbing_nama` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'LogBook PROPOSAL',
  `bab1` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab1`)),
  `bab2` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab2`)),
  `bab3` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab3`)),
  `keterangan` varchar(255) DEFAULT NULL,
  `diskusi` varchar(255) DEFAULT NULL,
  `komentar` varchar(255) DEFAULT NULL,
  `naskah` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pr_skripsis`
--

CREATE TABLE `pr_skripsis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pendaftaran_skripsi` bigint(20) UNSIGNED NOT NULL,
  `bimbingan` int(11) NOT NULL DEFAULT 0,
  `progress_report` int(11) NOT NULL,
  `mahasiswa_nim` varchar(255) NOT NULL,
  `mahasiswa_nama` varchar(255) NOT NULL,
  `pembimbing_nip` varchar(255) NOT NULL,
  `pembimbing_nama` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'LogBook SKRIPSI',
  `bab1` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab1`)),
  `bab2` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab2`)),
  `bab3` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab3`)),
  `bab4` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab4`)),
  `bab5` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bab5`)),
  `keterangan` varchar(255) DEFAULT NULL,
  `diskusi` varchar(255) DEFAULT NULL,
  `komentar` varchar(255) DEFAULT NULL,
  `naskah` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `publikasi_jurnal`
--

CREATE TABLE `publikasi_jurnal` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pendaftaran_skripsi_id` bigint(20) UNSIGNED NOT NULL,
  `penjadwalan_skripsi_id` bigint(20) UNSIGNED DEFAULT NULL,
  `mahasiswa_nim` bigint(20) UNSIGNED DEFAULT NULL,
  `judul_jurnal` varchar(255) DEFAULT NULL,
  `file_jurnal` varchar(255) DEFAULT NULL,
  `link_jurnal` varchar(255) DEFAULT NULL,
  `indeksasi_jurnal` varchar(255) DEFAULT NULL,
  `status_publikasi_jurnal` varchar(255) DEFAULT NULL,
  `nilai` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_akses` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `role_akses`, `created_at`, `updated_at`) VALUES
(1, 'Staff Jurusan', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(2, 'Staff Prodi TE D3', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(3, 'Staff Prodi TE S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(4, 'Staff Prodi TI S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(5, 'Ketua Jurusan', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(6, 'Ketua Prodi TE D3', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(7, 'Ketua Prodi TE S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(8, 'Ketua Prodi TI S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(9, 'Koordinator KP & Skripsi TE D3', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(10, 'Koordinator KP & Skripsi TE S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(11, 'Koordinator KP & Skripsi TI S1', '2026-02-04 06:04:55', '2026-02-04 06:04:55'),
(12, 'PLP', '2026-02-04 06:04:55', '2026-02-04 06:04:55');

-- --------------------------------------------------------

--
-- Table structure for table `semester`
--

CREATE TABLE `semester` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `semester` enum('Ganjil','Genap') NOT NULL,
  `tahun_ajaran` varchar(255) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `username`, `password`, `nama`, `email`, `created_at`, `updated_at`) VALUES
(1, 1, 'adminjur', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Admin Jurusan Elektro', 'adminjur@email.com', '2026-02-04 06:04:55', '2026-02-04 06:45:49'),
(2, 2, 'admint3', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Admin D3 TE', 'admint3@gmail.com', '2026-02-04 06:04:55', '2026-02-04 06:44:49'),
(3, 3, 'adminte', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Admin S1 TE', 'adminte@gmail.com', '2026-02-04 06:04:55', '2026-02-04 06:44:32'),
(4, 4, 'adminti', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Admin S1 TI', 'adminti@gmail.com', '2026-02-04 06:04:55', '2026-02-04 06:45:11'),
(5, 12, 'jatwoko', '$2y$10$lC1tvm.sh5mlUE3x8kgw4OPTRGQBYGOJyjlKKYcKnp5KjHDz9TDgK', 'Jatwoko', 'jatwoko@gmail.com', '2026-02-04 06:04:55', '2026-02-04 06:14:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ab_absensi`
--
ALTER TABLE `ab_absensi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ab_gedung`
--
ALTER TABLE `ab_gedung`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ab_kelas`
--
ALTER TABLE `ab_kelas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ab_matakuliah`
--
ALTER TABLE `ab_matakuliah`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ab_perkuliahan`
--
ALTER TABLE `ab_perkuliahan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ab_perkuliahan_mata_kuliah_id_foreign` (`mata_kuliah_id`);

--
-- Indexes for table `ab_rpsmateri`
--
ALTER TABLE `ab_rpsmateri`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ab_ruangan`
--
ALTER TABLE `ab_ruangan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `barangs`
--
ALTER TABLE `barangs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `batal_seminar`
--
ALTER TABLE `batal_seminar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_dokumen`
--
ALTER TABLE `doc_dokumen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_dokumen_mentions`
--
ALTER TABLE `doc_dokumen_mentions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_logo`
--
ALTER TABLE `doc_logo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_penerima_sertifikat`
--
ALTER TABLE `doc_penerima_sertifikat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_pengumuman`
--
ALTER TABLE `doc_pengumuman`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_pengumuman_mentions`
--
ALTER TABLE `doc_pengumuman_mentions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_sertifikat`
--
ALTER TABLE `doc_sertifikat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_sertif_logo`
--
ALTER TABLE `doc_sertif_logo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_surat`
--
ALTER TABLE `doc_surat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doc_surat_cuti`
--
ALTER TABLE `doc_surat_cuti`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kapasitas_bimbingan`
--
ALTER TABLE `kapasitas_bimbingan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `konsentrasi`
--
ALTER TABLE `konsentrasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mbkm`
--
ALTER TABLE `mbkm`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mbkm_konversi`
--
ALTER TABLE `mbkm_konversi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mbkm_logbook`
--
ALTER TABLE `mbkm_logbook`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mbkm_penilaian_mbkm`
--
ALTER TABLE `mbkm_penilaian_mbkm`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mbkm_program`
--
ALTER TABLE `mbkm_program`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mbkm_sertifikat`
--
ALTER TABLE `mbkm_sertifikat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `peminjamen`
--
ALTER TABLE `peminjamen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pendaftaran_kp`
--
ALTER TABLE `pendaftaran_kp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pendaftaran_skripsi`
--
ALTER TABLE `pendaftaran_skripsi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penilaian_kp_pembimbing`
--
ALTER TABLE `penilaian_kp_pembimbing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penilaian_kp_penguji`
--
ALTER TABLE `penilaian_kp_penguji`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penilaian_sempro_pembimbing`
--
ALTER TABLE `penilaian_sempro_pembimbing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penilaian_sempro_penguji`
--
ALTER TABLE `penilaian_sempro_penguji`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penilaian_skripsi_pembimbing`
--
ALTER TABLE `penilaian_skripsi_pembimbing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penilaian_skripsi_penguji`
--
ALTER TABLE `penilaian_skripsi_penguji`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penjadwalan_kp`
--
ALTER TABLE `penjadwalan_kp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penjadwalan_sempro`
--
ALTER TABLE `penjadwalan_sempro`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penjadwalan_skripsi`
--
ALTER TABLE `penjadwalan_skripsi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pr_proposals`
--
ALTER TABLE `pr_proposals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pr_skripsis`
--
ALTER TABLE `pr_skripsis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `publikasi_jurnal`
--
ALTER TABLE `publikasi_jurnal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `semester`
--
ALTER TABLE `semester`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ab_absensi`
--
ALTER TABLE `ab_absensi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ab_gedung`
--
ALTER TABLE `ab_gedung`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ab_kelas`
--
ALTER TABLE `ab_kelas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ab_matakuliah`
--
ALTER TABLE `ab_matakuliah`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ab_perkuliahan`
--
ALTER TABLE `ab_perkuliahan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ab_rpsmateri`
--
ALTER TABLE `ab_rpsmateri`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ab_ruangan`
--
ALTER TABLE `ab_ruangan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `barangs`
--
ALTER TABLE `barangs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `batal_seminar`
--
ALTER TABLE `batal_seminar`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_dokumen`
--
ALTER TABLE `doc_dokumen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_dokumen_mentions`
--
ALTER TABLE `doc_dokumen_mentions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_logo`
--
ALTER TABLE `doc_logo`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_penerima_sertifikat`
--
ALTER TABLE `doc_penerima_sertifikat`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_pengumuman`
--
ALTER TABLE `doc_pengumuman`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_pengumuman_mentions`
--
ALTER TABLE `doc_pengumuman_mentions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_sertifikat`
--
ALTER TABLE `doc_sertifikat`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_sertif_logo`
--
ALTER TABLE `doc_sertif_logo`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_surat`
--
ALTER TABLE `doc_surat`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doc_surat_cuti`
--
ALTER TABLE `doc_surat_cuti`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dosen`
--
ALTER TABLE `dosen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `kapasitas_bimbingan`
--
ALTER TABLE `kapasitas_bimbingan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `konsentrasi`
--
ALTER TABLE `konsentrasi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `mbkm`
--
ALTER TABLE `mbkm`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_konversi`
--
ALTER TABLE `mbkm_konversi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_logbook`
--
ALTER TABLE `mbkm_logbook`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_penilaian_mbkm`
--
ALTER TABLE `mbkm_penilaian_mbkm`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_program`
--
ALTER TABLE `mbkm_program`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_sertifikat`
--
ALTER TABLE `mbkm_sertifikat`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `peminjamen`
--
ALTER TABLE `peminjamen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pendaftaran_kp`
--
ALTER TABLE `pendaftaran_kp`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pendaftaran_skripsi`
--
ALTER TABLE `pendaftaran_skripsi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian_kp_pembimbing`
--
ALTER TABLE `penilaian_kp_pembimbing`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian_kp_penguji`
--
ALTER TABLE `penilaian_kp_penguji`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian_sempro_pembimbing`
--
ALTER TABLE `penilaian_sempro_pembimbing`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian_sempro_penguji`
--
ALTER TABLE `penilaian_sempro_penguji`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian_skripsi_pembimbing`
--
ALTER TABLE `penilaian_skripsi_pembimbing`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian_skripsi_penguji`
--
ALTER TABLE `penilaian_skripsi_penguji`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penjadwalan_kp`
--
ALTER TABLE `penjadwalan_kp`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penjadwalan_sempro`
--
ALTER TABLE `penjadwalan_sempro`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penjadwalan_skripsi`
--
ALTER TABLE `penjadwalan_skripsi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prodi`
--
ALTER TABLE `prodi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pr_proposals`
--
ALTER TABLE `pr_proposals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pr_skripsis`
--
ALTER TABLE `pr_skripsis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `publikasi_jurnal`
--
ALTER TABLE `publikasi_jurnal`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `semester`
--
ALTER TABLE `semester`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ab_perkuliahan`
--
ALTER TABLE `ab_perkuliahan`
  ADD CONSTRAINT `ab_perkuliahan_mata_kuliah_id_foreign` FOREIGN KEY (`mata_kuliah_id`) REFERENCES `ab_matakuliah` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
