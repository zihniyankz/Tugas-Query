-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 11 Agu 2025 pada 21.52
-- Versi server: 10.4.27-MariaDB
-- Versi PHP: 8.1.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `test`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `customers`
--

CREATE TABLE `customers` (
  `Customer_id` int(10) NOT NULL,
  `Customer_name` varchar(50) DEFAULT NULL,
  `Customer_city` varchar(30) DEFAULT NULL,
  `Customer_since` date NOT NULL,
  `Customer_category` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `customers`
--

INSERT INTO `customers` (`Customer_id`, `Customer_name`, `Customer_city`, `Customer_since`, `Customer_category`) VALUES
(1, 'Alpha Corp', 'Japrax', '2020-01-15', 'Premium'),
(2, 'Beta Ltd', 'London', '2021-05-20', 'Regular'),
(3, 'Gamma Inc', 'Sydney', '2019-11-03', 'Premium'),
(4, 'Delta Corp', 'Madrid', '2022-02-28', 'Regular'),
(5, 'Epsilon LLC', 'Berlin', '2023-01-10', 'New');

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `Salesman_id` int(11) DEFAULT NULL,
  `Customer_id` int(11) DEFAULT NULL,
  `payment_method` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `orders`
--

INSERT INTO `orders` (`order_id`, `order_date`, `amount`, `Salesman_id`, `Customer_id`, `payment_method`) VALUES
(1, '2025-01-01', '200.00', 1, 1, 'Credit Card'),
(2, '2025-01-02', '250.00', 2, 1, 'Bank Transfer'),
(3, '2025-01-03', '150.00', 3, 2, 'Credit Card'),
(4, '2025-01-04', '300.00', 4, 3, 'Paypal'),
(5, '2025-01-05', '400.00', 1, 2, 'Bank Transfer'),
(6, '2025-01-06', '350.00', 2, 3, 'Credit Card'),
(7, '2025-01-07', '500.00', 3, 1, 'Bank Transfer'),
(8, '2025-01-08', '200.00', 4, 3, 'Credit Card'),
(9, '2025-01-09', '450.00', 5, NULL, 'Paypal'),
(10, '2025-01-10', '320.00', NULL, 4, 'Bank Transfer');

-- --------------------------------------------------------

--
-- Struktur dari tabel `salesman`
--

CREATE TABLE `salesman` (
  `Salesman_id` int(11) NOT NULL,
  `Salesman_name` varchar(50) DEFAULT NULL,
  `Salesman_city` varchar(30) DEFAULT NULL,
  `Commision` decimal(5,2) NOT NULL,
  `Join_date` date NOT NULL,
  `Is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `salesman`
--

INSERT INTO `salesman` (`Salesman_id`, `Salesman_name`, `Salesman_city`, `Commision`, `Join_date`, `Is_active`) VALUES
(1, 'Lauda', 'Japrax', '0.15', '2018-03-10', 1),
(2, 'MioMio', 'Los Angeles', '0.12', '2019-07-22', 1),
(3, 'Karmin', 'Boston', '0.10', '2020-01-15', 0),
(4, 'Ucok', 'Sentani', '0.14', '2021-05-30', 1),
(5, 'Budi', 'Singapore', '0.18', '2022-11-11', 1);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`Customer_id`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`Customer_id`),
  ADD KEY `salesman_id` (`Salesman_id`);

--
-- Indeks untuk tabel `salesman`
--
ALTER TABLE `salesman`
  ADD PRIMARY KEY (`Salesman_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `customers`
--
ALTER TABLE `customers`
  MODIFY `Customer_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `salesman`
--
ALTER TABLE `salesman`
  MODIFY `Salesman_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
