-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 26, 2026 at 06:59 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.1.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rajvi-associates`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT '#',
  `parent_id` int(11) DEFAULT 0,
  `brochure_pdf` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `image_path`, `link`, `parent_id`, `brochure_pdf`) VALUES
(4, 'Health Care', 'uploads/categories/1768209076_ICON.avif', '#', 0, NULL),
(5, 'Hair Care', 'uploads/categories/1768544656_logo.jpg', '#', 0, NULL),
(6, 'apple food', 'uploads/categories/1768567241_icon.webp', '#', 0, NULL),
(38, 'skin care', 'uploads/categories/1774436172_shopping.jpg', '#', 0, 'uploads/brochures/1774436172_mango-fruit-juice.pdf'),
(39, 'Food', 'uploads/categories/1774436434_snacks-packaging-pouch.jpg', '#', 0, 'uploads/brochures/1774436434_Samrat-Catalogue.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `inquiries`
--

CREATE TABLE `inquiries` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `message` text DEFAULT NULL,
  `status` enum('New','Contacted','Completed') DEFAULT 'New',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inquiries`
--

INSERT INTO `inquiries` (`id`, `customer_name`, `phone`, `message`, `status`, `created_at`) VALUES
(1, 'Herin Patel', '9023897448', 'price', 'New', '2026-01-05 09:15:25'),
(2, 'test', '1234567890', '', 'New', '2026-01-06 04:54:01'),
(3, 'herin', '1234567890', '', 'Contacted', '2026-01-06 05:14:03'),
(4, 'Herin Patel', '1234567890', '', 'New', '2026-01-06 05:26:18'),
(5, 'Herin Patel', '9023897448', '', 'New', '2026-01-06 09:23:30'),
(6, 'Herin Patel', '9023897448', '', 'Completed', '2026-01-09 09:24:44');

-- --------------------------------------------------------

--
-- Table structure for table `inquiry_items`
--

CREATE TABLE `inquiry_items` (
  `id` int(11) NOT NULL,
  `inquiry_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inquiry_items`
--

INSERT INTO `inquiry_items` (`id`, `inquiry_id`, `product_id`, `quantity`) VALUES
(1, 1, 1, 1),
(2, 2, 2, 10),
(3, 3, 1, 1),
(4, 4, 2, 3),
(5, 4, 1, 2),
(6, 5, 3, 1),
(7, 6, 5, 0),
(8, 6, 1, 1),
(9, 6, 4, 15);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `original_price` decimal(10,2) DEFAULT NULL,
  `discounted_price` decimal(10,2) DEFAULT NULL,
  `discount_percent` int(11) DEFAULT NULL,
  `stock_status` varchar(50) DEFAULT 'In Stock',
  `rating` decimal(3,1) DEFAULT 4.5,
  `available_units` int(11) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `long_description` text DEFAULT NULL,
  `key_features` text DEFAULT NULL,
  `category_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`category_details`)),
  `image` varchar(255) DEFAULT NULL,
  `brochure_pdf` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `min_qty` int(11) DEFAULT 1,
  `additional_images` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand`, `product_name`, `sku`, `original_price`, `discounted_price`, `discount_percent`, `stock_status`, `rating`, `available_units`, `short_description`, `long_description`, `key_features`, `category_details`, `image`, `brochure_pdf`, `created_at`, `min_qty`, `additional_images`) VALUES
(10, 4, 'dabur', 'Dabur Khajurprash - 900g | 3X Immunity Action | Supports Healthy Haemoglobin Levels ', 'HC05', '450.00', '344.00', 24, 'In Stock', '4.2', 500, 'Helps fight iron deficiency; Supports healthy haemoglobin levels\r\nHigh natural sugar content in dates provides a quick and sustained energy boost.\r\nHerbal components strengthen the immune system\r\nRich in antioxidants which help fight free radicals and reduce inflammation.\r\nTarget Gender: Unisex', 'Helps fight iron deficiency; Supports healthy haemoglobin levels\r\nHigh natural sugar content in dates provides a quick and sustained energy boost.\r\nHerbal components strengthen the immune system\r\nRich in antioxidants which help fight free radicals and reduce inflammation.\r\nTarget Gender: Unisex', '', '{\"item_form\":\"Tablet\",\"flavour\":\"berry\"}', '1768284214_71hADEo+YIL._SL1500_.jpg', 'brochure_1768299939_Dabur broser-1.pdf', '2026-01-13 06:03:34', 10, '1768284214_81PcGU73nkL._SL1500_.jpg,1768284214_81yjOf-Ex1L._SL1500_.jpg,1768284214_91K-jhmQHXL._SL1500_.jpg,1768284214_919mGn7LFpL._SL1500_.jpg'),
(11, 4, 'dabur', 'Dabur Honey - 1.2kg | 100% Pure | World\'s No.1 Honey Brand with No Sugar Adulteration', 'HC06', '570.00', '384.00', 33, 'In Stock', '4.3', 500, 'One tablespoon of Dabur honey with warm water daily morning will help you in managing weight and reducing one size in 90days (clinically tested)\r\nDabur honey conforms strictly with all the 22 parameters mandated by FSSAI for testing honey.\r\nIn addition, Dabur Honey is also LCMS - MS tested for zero presence of antibiotics, as further mandated by FSSAI\r\nDabur Honey is IRMS tested for zero added sugar and SMR tested for zero presence of rice syrup.; Dabur honey is rich in antioxidants and hence will help in strengthening your immunity\r\nContainer Type: Bottle;Flavor Name: Pure Honey;Form Factor: Liquid', 'One tablespoon of Dabur honey with warm water daily morning will help you in managing weight and reducing one size in 90days (clinically tested)\r\nDabur honey conforms strictly with all the 22 parameters mandated by FSSAI for testing honey.\r\nIn addition, Dabur Honey is also LCMS - MS tested for zero presence of antibiotics, as further mandated by FSSAI\r\nDabur Honey is IRMS tested for zero added sugar and SMR tested for zero presence of rice syrup.; Dabur honey is rich in antioxidants and hence will help in strengthening your immunity\r\nContainer Type: Bottle;Flavor Name: Pure Honey;Form Factor: Liquid', '', '{\"item_form\":\"Syrup\",\"flavour\":\"honey\"}', '1768284406_61dCfPt1-hL._SL1500_.jpg', 'brochure_1768299930_Dabur broser-1.pdf', '2026-01-13 06:06:46', 10, '1768284406_61hOUWyQQtL.jpg,1768284406_61jKslh6OML.jpg,1768284406_61pnqUwwSzL._SL1500_.jpg,1768284406_61Uy4Qz2qGL.jpg,1768284406_61y4xM9fzpL._SL1500_.jpg'),
(12, 4, 'dabur', 'Dabur Honey - 800g | 100% Pure | World\'s No.1 Honey Brand with No Sugar Adulteration', 'HC07', '399.00', '264.00', 34, 'In Stock', '4.3', 500, 'It is 100% pure with no sugar adulteration\r\nIt is 100% compliant on all the 22 parameters mandated by FSSAI for testing honey.\r\nIt is tested and packed in USFDA registered facilities\r\nIt is 100% indigenous – sourced entirely from India\r\nIt clears all European (including German) standards for sugar adulteration\r\nOne tablespoon of Dabur honey with lukewarm water daily in morning can help you in boosting metabolism and reduce one waist size in 90 days (clinically tested)*(One size reduction in waist size vs baseline, after 90 days regular usage in clinical study)\r\nIt contains natural antioxidants and minerals that can help in strengthening your immunity', 'It is 100% pure with no sugar adulteration\r\nIt is 100% compliant on all the 22 parameters mandated by FSSAI for testing honey.\r\nIt is tested and packed in USFDA registered facilities\r\nIt is 100% indigenous – sourced entirely from India\r\nIt clears all European (including German) standards for sugar adulteration\r\nOne tablespoon of Dabur honey with lukewarm water daily in morning can help you in boosting metabolism and reduce one waist size in 90 days (clinically tested)*(One size reduction in waist size vs baseline, after 90 days regular usage in clinical study)\r\nIt contains natural antioxidants and minerals that can help in strengthening your immunity', '', '{\"item_form\":\"Syrup\",\"flavour\":\"honey\"}', '1768284667_81-J0Qwn50L._SL1500_.jpg', 'brochure_1768299921_Dabur broser-1.pdf', '2026-01-13 06:11:07', 10, '1768284667_71GcwXsQE6L._SL1500_.jpg,1768284667_71N7EMcZ5WL._SL1500_.jpg,1768284667_81L0Gj1c01L._SL1500_.jpg,1768284667_81Uc84esNrL._SL1500_.jpg,1768284667_715vP0lHWWL._SL1500_.jpg'),
(13, 4, 'dabur', 'Dabur Chyawanprash (Awaleha)', 'HC08', '450.00', '355.00', 21, 'In Stock', '4.3', 500, 'Dabur Chyawanprash boosts ability to fight illnesses*\r\n43 spoons of Dabur Chyawanprash daily help to keep your child protected\r\nIt is 2 spoons of protection with good taste\r\nDabur Chyawanprash is a daily dose for your family to build Strength & Stamina\r\nIt fights illness* with the power of double immunity - (*Illness refers to common day to day infections and allergies)', 'Dabur Chyawanprash boosts ability to fight illnesses*\r\n43 spoons of Dabur Chyawanprash daily help to keep your child protected\r\nIt is 2 spoons of protection with good taste\r\nDabur Chyawanprash is a daily dose for your family to build Strength & Stamina\r\nIt fights illness* with the power of double immunity - (*Illness refers to common day to day infections and allergies)', '', '{\"item_form\":\"Tablet\",\"flavour\":\"-\"}', '1768284990_71tH6y4K-SL._SL1500_.jpg', 'brochure_1768299913_Dabur broser-1.pdf', '2026-01-13 06:16:30', 10, '1768284990_71ZoTgBkqxL._SL1500_.jpg,1768284990_81E4ybKJYPL._SL1500_.jpg,1768284990_81xptpsDHFL._SL1500_.jpg'),
(16, 5, 'Dabur', 'Dabur Sarso Amla Badam Shakti hair oil &&(pack of 500ml) Hair Oil (500 ml)', 'HAC01', '300.00', '287.00', 4, 'In Stock', '4.2', 500, 'Shop wide range of Edible Oil Vegetable from the house of Nestlã on Amazon. Elevate your cooking and culinary creations with our Edible Vegetable Oils. Our oils are carefully selected and refined to provide you with versatile and healthy cooking options. Whether you\'re sautéing, frying, or baking, our selection offers a variety of vegetable oils to enhance the flavor and quality of your dishes. Enjoy the convenience and nutrition of our high-quality edible oils.', 'Shop wide range of Edible Oil Vegetable from the house of Nestlã on Amazon. Elevate your cooking and culinary creations with our Edible Vegetable Oils. Our oils are carefully selected and refined to provide you with versatile and healthy cooking options. Whether you\'re sautéing, frying, or baking, our selection offers a variety of vegetable oils to enhance the flavor and quality of your dishes. Enjoy the convenience and nutrition of our high-quality edible oils.', '', '{\"item_form\":\"Oil\",\"scent_net\":\"500Ml\",\"quantity_pack\":\"1\",\"composition\":\"Mineral Oil, Vegetable Oils (Mustard Oil & Amla Extract), Perfume, and Antioxidants (TBHQ), often with Almond Oil for added nourishment\"}', '1768545507_81UrgHUmCjL._SL1500_.jpg', 'brochure_1768545337_hair care broser.pdf', '2026-01-16 06:35:37', 10, '1768545337_81RiMB-xMwL._SL1500_.jpg,1768546702_ext_81RiMB-xMwL._SL1500_.jpg'),
(17, 5, 'Dabur', 'Dabur Amla Hair Oil for Strong , Long and Thick Hair -450ml', 'HAC02', '235.00', '233.00', 1, 'In Stock', '3.6', 500, 'Dabur Amla Hair Oil infuses your hair with surprising strength, thanks to amla extract which is renowned as the power fruit for hair. As the power of amla nourishes your scalp from deep within, your hair is strengthened from root to tip. This helps give you thick, long & silky hair.', 'Dabur Amla Hair Oil infuses your hair with surprising strength, thanks to amla extract which is renowned as the power fruit for hair. As the power of amla nourishes your scalp from deep within, your hair is strengthened from root to tip. This helps give you thick, long & silky hair.', '', '{\"item_form\":\"Oil\",\"scent_net\":\"450Ml\",\"quantity_pack\":\"1\",\"composition\":\"amyl cinnamal, benzyl alcohol, citral, citronellol, coumarin, eugenol, geraniol, isoeugenol, linalool, and limonene\"}', '1768564980_61vZwmRzOGL._SL1186_ (1).jpg', 'brochure_1768564980_hair care broser.pdf', '2026-01-16 12:03:00', 10, ''),
(18, 5, 'Dabur', 'Dabur Badam Amla Hair Oil (500 ml)', 'HAC03', '295.00', '218.00', 26, 'In Stock', '4.2', 500, 'Do you suffer from hairfall or dry and dull hair? Well to solve this, you need to address the problem at source. Hair is made up of protein. Environmental problems like pollution, stress or even hair styling leads to loss of this protein in hair which in turn leads to hair damage. The hair damage eventually results in dry and dull hair or hairfall problems. Now say bye-bye to hair damage with Dabur Almond Hair Oil! Specially formulated with the goodness of Almond, Vitamin E and enriched with Soya protein, Dabur Almond Hair Oil gives damage free hair and helps make your hair strong from root to tip. So why wait? Switch to Dabur Almond Hair Oil today!', 'Do you suffer from hairfall or dry and dull hair? Well to solve this, you need to address the problem at source. Hair is made up of protein. Environmental problems like pollution, stress or even hair styling leads to loss of this protein in hair which in turn leads to hair damage. The hair damage eventually results in dry and dull hair or hairfall problems. Now say bye-bye to hair damage with Dabur Almond Hair Oil! Specially formulated with the goodness of Almond, Vitamin E and enriched with Soya protein, Dabur Almond Hair Oil gives damage free hair and helps make your hair strong from root to tip. So why wait? Switch to Dabur Almond Hair Oil today!', '', '{\"item_form\":\"Oil\",\"scent_net\":\"500Ml\",\"quantity_pack\":\"1\",\"composition\":\"Mineral Oil, Vegetable Oil Including Almond Oil, Soya Protein Ester (Veg Keratin Protein), Sugandhit Dravya (fragrance blend), Vitamin E Acetate, Avobenzone (UV filter)\"}', '1768565233_71NuWKR2zRL._SL1500_.jpg', 'brochure_1768565233_hair care broser.pdf', '2026-01-16 12:07:13', 0, '1768565233_61ElzCiLNEL._SL1080_.jpg,1768565233_71fHYu6HXmL._SL1500_.jpg,1768565233_71fIQk7aqbL._SL1500_.jpg,1768565233_71It52h43eL._SL1500_.jpg,1768565233_71oqXSnl1-L._SL1500_.jpg,1768565233_71WX+viEyOL._SL1500_.jpg,1768565315_ext_61ElzCiLNEL._SL1080_.jpg,1768565315_ext_71fHYu6HXmL._SL1500_.jpg,1768565315_ext_71fIQk7aqbL._SL1500_.jpg,1768565315_ext_71It52h43eL._SL1500_.jpg'),
(20, 6, 'Apple', 'Apple Besan', 'AB01', '90.00', '90.00', 0, 'In Stock', '3.9', 500, 'Our company has been associated with the food industry since 1997 through Gulab Besan. Venu Group was established in 2006 at Chhatral, a renowned industrial town in Gujarat, India, with the objective of making people happy through good food. Now we are a leading manufacturer and supplier of premium quality Besan, Maida, Atta, Rawa and Suji under our flagship brand, Apple. Apple Foods is synonymous in the market with purity, rich taste, high nutritional value, freshness and longer shelf-life.\r\n\r\n', 'Our company has been associated with the food industry since 1997 through Gulab Besan. Venu Group was established in 2006 at Chhatral, a renowned industrial town in Gujarat, India, with the objective of making people happy through good food. Now we are a leading manufacturer and supplier of premium quality Besan, Maida, Atta, Rawa and Suji under our flagship brand, Apple. Apple Foods is synonymous in the market with purity, rich taste, high nutritional value, freshness and longer shelf-life.\r\n\r\n', '', '{}', '1768621778_51L9FHeDIkL.jpg', 'brochure_1768621778_Apple Foods- Product Detailer B2B.pdf', '2026-01-17 03:49:38', 10, '1768621778_ext_51qBnPzPnNL.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(11) NOT NULL,
  `feature_key` varchar(100) NOT NULL,
  `is_enabled` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `feature_key`, `is_enabled`) VALUES
(1, 'show_price', 0),
(2, 'show_brochure', 1),
(3, 'show_rating', 1);

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `title`, `subtitle`, `image_path`, `created_at`) VALUES
(5, 'Personal Service', 'Get personalized recommendations from our luxury specialists', 'uploads/1767423605_hero.jpg', '2026-01-03 07:00:05'),
(6, 'Luxury Redefined', 'Get personalized recommendations from our luxury specialists', 'uploads/1767424179_7d81aefc4a3542bc145f778abbcf6564.jpg', '2026-01-03 07:09:40');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Super Admin','Admin','Staff') DEFAULT 'Admin',
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `status`, `created_at`) VALUES
(1, 'Admin User', 'admin@rajvi.com', '1', 'Super Admin', 'Active', '2026-01-10 11:58:56');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `product_id`, `ip_address`, `created_at`) VALUES
(82, 20, '::1', '2026-02-25 03:57:40'),
(89, 17, '::1', '2026-03-17 12:20:04'),
(91, 18, '::1', '2026-03-17 12:20:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inquiries`
--
ALTER TABLE `inquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inquiry_items`
--
ALTER TABLE `inquiry_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inquiry_id` (`inquiry_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `feature_key` (`feature_key`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `inquiries`
--
ALTER TABLE `inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `inquiry_items`
--
ALTER TABLE `inquiry_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inquiry_items`
--
ALTER TABLE `inquiry_items`
  ADD CONSTRAINT `inquiry_items_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `inquiries` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
