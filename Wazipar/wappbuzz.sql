-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Feb 02, 2026 at 03:02 AM
-- Server version: 10.11.10-MariaDB-log
-- PHP Version: 8.1.32

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wappbuzz`
--

-- --------------------------------------------------------

--
-- Table structure for table `sp_accounts`
--

CREATE TABLE `sp_accounts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` varchar(255) DEFAULT NULL,
  `module` varchar(255) DEFAULT NULL,
  `social_network` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `login_type` int(11) DEFAULT NULL,
  `can_post` int(1) DEFAULT NULL,
  `pid` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `token` text DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `tmp` text DEFAULT NULL,
  `data` mediumtext DEFAULT NULL,
  `proxy` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL,
  `chatwoot` mediumtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_accounts`
--

INSERT INTO `sp_accounts` (`id`, `ids`, `module`, `social_network`, `category`, `team_id`, `login_type`, `can_post`, `pid`, `name`, `username`, `token`, `avatar`, `url`, `tmp`, `data`, `proxy`, `status`, `changed`, `created`, `chatwoot`) VALUES
(2, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance 1mi6hiyzubp7c', NULL, '1mi6hiyzubp7c', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1767043861, NULL),
(27, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance mjhqnobdmd8it', NULL, 'mjhqnobdmd8it', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1769852276, NULL),
(28, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance qdqeob0s3bsyz', NULL, 'qdqeob0s3bsyz', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1769852598, NULL),
(29, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance xxthw7zoql19b', NULL, 'xxthw7zoql19b', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1769852892, NULL),
(30, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance li28afegvbqa0', NULL, 'li28afegvbqa0', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1769853015, NULL),
(31, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance 02y74oaravjkq', NULL, '02y74oaravjkq', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1769853275, NULL),
(22, 'e02guxul5e9jf', 'whatsapp_profiles', 'whatsapp', 'profile', 19, 2, 0, '919885423463@s.whatsapp.net', '919885423463@s.whatsapp.net', '919885423463', '69653A9236E06', 'avatar/69653b91d0c6e.jpg', 'https://web.whatsapp.com/', '{\"id\":\"919885423463:90@s.whatsapp.net\",\"name\":\"919885423463@s.whatsapp.net\",\"avatar\":\"https://pps.whatsapp.net/v/t61.24694-24/425937675_1355460419186201_3092995927466663602_n.jpg?stp=dst-jpg_s96x96_tt6&ccb=11-4&oh=01_Q5Aa3gFuHBqL8xZgJjKbUIO0QIUqHUOegI3rFO8R6wFyhCia8Q&oe=69724FB0&_nc_sid=5e03e0&_nc_cat=111\"}', NULL, NULL, 0, 1768243505, 1768242065, NULL),
(19, 'sjowbbkcdirty', 'whatsapp_profiles', 'whatsapp', 'profile', 15, 2, 0, '917273887475@s.whatsapp.net', 'Jai Yadav', '917273887475', '69620B7450113', 'avatar/69620b9ba87b9.jpg', 'https://web.whatsapp.com/', '{\"id\":\"917273887475:59@s.whatsapp.net\",\"name\":\"Jai Yadav\",\"avatar\":\"https://pps.whatsapp.net/v/t61.24694-24/489565088_2075089099631420_1917222505261590251_n.jpg?stp=dst-jpg_s96x96_tt6&ccb=11-4&oh=01_Q5Aa3gFJIhGMZFzG6MWiSub0AkuB9i3NXIUdROZVInCo7Rq8Eg&oe=696F274E&_nc_sid=5e03e0&_nc_cat=101\"}', NULL, NULL, 0, 1768210040, 1768033177, NULL),
(32, 'tftfaxiyda0q5', 'whatsapp_profiles', 'whatsapp', 'profile', 2, 2, 0, '917357935653@s.whatsapp.net', 'MQ Tech Guru YT', '917357935653', '697F9F389EA21', 'avatar/697fa15abb4d0.jpg', 'https://web.whatsapp.com/', '{\"id\":\"917357935653:43@s.whatsapp.net\",\"name\":\"MQ Tech Guru YT\",\"avatar\":\"https://pps.whatsapp.net/v/t61.24694-24/316996832_819735552419156_1972143147487910185_n.jpg?stp=dst-jpg_s96x96_tt6&ccb=11-4&oh=01_Q5Aa3gEluKvEqo1fDlW_je303dpGvrFCh9fcdHJsrcvOuwTP4A&oe=698CCCA4&_nc_sid=5e03e0&_nc_cat=108\"}', NULL, NULL, 0, 1769972430, 1769972058, NULL),
(24, 'sb2jswudbokf8', 'whatsapp_profiles', 'whatsapp', 'profile', 20, 2, 0, '917997042457@s.whatsapp.net', 'Dr.Sateesh Duvvasi', '917997042457', '697C58169A4FE', 'avatar/697c586fa8407.jpg', 'https://web.whatsapp.com/', '{\"id\":\"917997042457:34@s.whatsapp.net\",\"name\":\"917997042457@s.whatsapp.net\",\"avatar\":\"https://pps.whatsapp.net/v/t61.24694-24/590481905_851481994486888_2376737497880855357_n.jpg?stp=dst-jpg_s96x96_tt6&ccb=11-4&oh=01_Q5Aa3gEH2n7S1svyQDl0sUqnfdZunOfC53o7p3fuj8Slpc9cPg&oe=69897ECA&_nc_sid=5e03e0&_nc_cat=100\"}', NULL, NULL, 1, 1769972553, 1769756755, NULL),
(25, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance tujpu3okjomqb', NULL, 'tujpu3okjomqb', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1769851416, NULL),
(26, NULL, NULL, NULL, NULL, 2, 0, NULL, NULL, 'Instance rjrqfii0uff6l', NULL, 'rjrqfii0uff6l', NULL, NULL, NULL, NULL, NULL, 0, NULL, 1769851672, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sp_account_sessions`
--

CREATE TABLE `sp_account_sessions` (
  `id` int(11) UNSIGNED NOT NULL,
  `team_id` int(11) DEFAULT NULL,
  `social_network` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `settings` longtext DEFAULT NULL,
  `cookies` longtext DEFAULT NULL,
  `last_modified` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_ai_prompt_categories`
--

CREATE TABLE `sp_ai_prompt_categories` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `desc` varchar(500) DEFAULT NULL,
  `icon` varchar(150) DEFAULT NULL,
  `color` varchar(30) DEFAULT NULL,
  `status` int(1) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_ai_prompt_categories`
--

INSERT INTO `sp_ai_prompt_categories` (`id`, `ids`, `name`, `desc`, `icon`, `color`, `status`, `changed`, `created`) VALUES
(1, '65b1e6772ee83', 'Suggested', '', 'fas fa-stars', '#D28E8E', 1, 1706157687, 1706157687),
(2, '65b1e6772f72e', 'Facebook', '', 'fab fa-facebook', '#D2B08E', 1, 1706157687, 1706157687),
(3, '65b1e6772fcdc', 'Instagram', '', 'fab fa-instagram', '#D2D28E', 1, 1706157687, 1706157687),
(4, '65b1e67730525', 'Twitter', '', 'fab fa-twitter-square', '#B0D28E', 1, 1706157687, 1706157687),
(5, '65b1e67730d8c', 'LinkedIn', '', 'fab fa-linkedin', '#8ED28E', 1, 1706157687, 1706157687),
(6, '65b1e6773131a', 'Pinterest', '', 'fab fa-pinterest-p', '#8ED2B0', 1, 1706157687, 1706157687),
(7, '65b1e677317fa', 'Google Business Profile', '', 'fab fa-google', '#D0D28E', 1, 1706157687, 1706157687),
(8, '65b1e67731d22', 'TikTok', '', 'fab fa-tiktok', '#AED28E', 1, 1706157687, 1706157687),
(9, '65b1e67732275', 'Youtube', '', 'fab fa-youtube', '#8ED290', 1, 1706157687, 1706157687),
(10, '65b1e677327e5', 'Rewrite', '', 'fad fa-file-signature', '#8ED2B2', 1, 1706157687, 1706157687),
(11, '65b1e67732d76', 'Edit', '', 'fad fa-pencil-alt', '#8ED0D2', 1, 1706157687, 1706157687),
(12, '65b1e677332e3', 'Explain & Expand', '', 'fad fa-expand', '#8EAED2', 1, 1706157687, 1706157687),
(13, '65b1e6773377c', 'Summarize', '', 'fad fa-filter', '#9BD28E', 1, 1706157687, 1706157687),
(14, '65b1e67733b65', 'Psychological Frameworks', '', 'fad fa-head-side-brain', '#8ED2A3', 1, 1706157687, 1706157687),
(15, '65b1e67733f54', 'Content Creation Frameworks', '', 'fad fa-lightbulb-on', '#8ED2C5', 1, 1706157687, 1706157687),
(16, '65b1e67734356', 'Promotional', '', 'fad fa-bullhorn', '#8EBDD2', 1, 1706157687, 1706157687),
(17, '65b1e67734767', 'Ads', '', 'fad fa-ad', '#8E9BD2', 1, 1706157687, 1706157687),
(18, '65b1e67734b9a', 'Company-Related', '', 'fad fa-building', '#A38ED2', 1, 1706157687, 1706157687),
(19, '65b1e67734f7a', 'CTA Prompts', '', 'fad fa-mouse-pointer', '#8ED2A7', 1, 1706157687, 1706157687),
(20, '65b1e67735358', 'Educational', '', 'fad fa-graduation-cap', '#8ED2C9', 1, 1706157687, 1706157687),
(21, '65b1e67735785', 'Fun Prompts', '', 'fad fa-smile-beam', '#8EB9D2', 1, 1706157687, 1706157687),
(22, '65b1e67735c40', 'Interactive', '', 'fad fa-retweet', '#8E97D2', 1, 1706157687, 1706157687),
(23, '65b1e6773609a', 'Inspirational', '', 'fad fa-house-leave', '#A78ED2', 1, 1706157687, 1706157687),
(24, '65b1e67736493', 'Holiday', '', 'fad fa-umbrella-beach', '#C98ED2', 1, 1706157687, 1706157687),
(25, '65b1e6773688c', 'Small Businesses', '', 'fad fa-suitcase', '#8EAAD2', 1, 1706157687, 1706157687),
(26, '65b1e67736d60', 'Business Coaches', '', 'fad fa-user-chart', '#948ED2', 1, 1706157687, 1706157687),
(27, '65b1e67737202', 'Lifestyle Coaches', '', 'fad fa-chalkboard-teacher', '#B68ED2', 1, 1706157687, 1706157687),
(28, '65b1e677377a0', 'Realtors', '', 'fad fa-house-day', '#D28ECC', 1, 1706157687, 1706157687),
(29, '65b1e67737d8b', 'NGOs', '', 'fad fa-home-heart', '#D2948E', 1, 1706157687, 1706157687),
(30, '65b1e67738170', 'Entreprenuers', '', 'fad fa-user-tie', '#D28EAA', 1, 1706157687, 1706157687),
(31, '65b1e6773856b', 'Marketing Agencies', '', 'fad fa-bullseye-arrow', '#D28EAE', 1, 1706157687, 1706157687),
(32, '65b1e6773898a', 'Authors', '', 'fad fa-book-reader', '#D2908E', 1, 1706157687, 1706157687),
(33, '65b1e67738e09', 'Accountants', '', 'fad fa-hand-holding-usd', '#8ED290', 1, 1706157687, 1706157687),
(34, '65b1e6773929a', 'Restaurants', '', 'fad fa-utensils', '#D0D28E', 1, 1706157687, 1706157687),
(35, '65b1e67739673', 'Fitness Trainers', '', 'fad fa-dumbbell', '#C88ED2', 1, 1706157687, 1706157687),
(36, '65b1e67739b26', 'Photographers', '', 'fad fa-camera-retro', '#D28EBA', 1, 1706157687, 1706157687);

-- --------------------------------------------------------

--
-- Table structure for table `sp_ai_prompt_templates`
--

CREATE TABLE `sp_ai_prompt_templates` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `pid` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_ai_prompt_templates`
--

INSERT INTO `sp_ai_prompt_templates` (`id`, `ids`, `pid`, `content`, `status`, `changed`, `created`) VALUES
(1, '65b1e79adcf30', 1, 'Summarize the following:', 1, 1706157978, 1706157978),
(2, '65b1e79add610', 1, 'Create a promotional ad for:', 1, 1706157978, 1706157978),
(3, '65b1e79addaa3', 1, 'Create a social media post for:', 1, 1706157978, 1706157978),
(4, '65b1e79ade55e', 1, 'Write a witty Instagram caption about:', 1, 1706157978, 1706157978),
(5, '65b1e79ade9e9', 1, 'Rewrite and improve the following content:', 1, 1706157978, 1706157978),
(6, '65b1e79adee79', 2, 'Write an engaging Facebook post about the company described below:', 1, 1706157978, 1706157978),
(7, '65b1e79adf2dc', 2, 'Produce a Facebook status about the benefits of {{ topic }}.', 1, 1706157978, 1706157978),
(8, '65b1e79adf76f', 2, 'Write a Facebook post about {{ topic }}.', 1, 1706157978, 1706157978),
(9, '65b1e79adfbea', 2, 'Give me an interesting question to post on my Facebook Group about {{ topic }}.', 1, 1706157978, 1706157978),
(10, '65b1e79ae002f', 2, 'Rephrase the following content as a catchy Facebook post.', 1, 1706157978, 1706157978),
(11, '65b1e79ae0460', 2, 'Generate question ideas for a Facebook poll about {{ topic }}.', 1, 1706157978, 1706157978),
(12, '65b1e79ae095e', 2, 'Craft a compelling story on how you can change your life for the better by using {{ product/service }}.', 1, 1706157978, 1706157978),
(13, '65b1e79ae0df4', 2, 'Share a behind-the-scenes look at {{ company/project }} and the hard work that goes into it.', 1, 1706157978, 1706157978),
(14, '65b1e79ae1294', 2, 'Create a Facebook post that highlights the unique features of {{ product/service }}.', 1, 1706157978, 1706157978),
(15, '65b1e79ae1763', 2, 'Write a Facebook status that educates your audience on the importance of {{ topic }}.', 1, 1706157978, 1706157978),
(16, '65b1e79ae1c9a', 2, 'Come up with a Facebook post that inspires your followers to take action regarding {{ issue }}.', 1, 1706157978, 1706157978),
(17, '65b1e79ae21d6', 2, 'Develop a thought-provoking Facebook post that sparks a conversation about {{ topic }}.', 1, 1706157978, 1706157978),
(18, '65b1e79ae2686', 2, 'Design a Facebook quiz that challenges your followers\' knowledge on {{ topic }}.', 1, 1706157978, 1706157978),
(19, '65b1e79ae2bdf', 2, 'Share a personal experience that impacted your life about {{ topic }}.', 1, 1706157978, 1706157978),
(20, '65b1e79ae319b', 2, 'Write a Facebook post that encourages your followers to share their opinions on {{ topic }}.', 1, 1706157978, 1706157978),
(21, '65b1e79ae36d2', 2, 'Create a Facebook status that showcases how today\'s society is impacted by {{ product/service }}.', 1, 1706157978, 1706157978),
(22, '65b1e79ae3c05', 2, 'Develop a Facebook post that asks for improvement feedback on {{ company/project }}.', 1, 1706157978, 1706157978),
(23, '65b1e79ae4145', 2, 'Share a funny or relatable meme about {{ topic }}.', 1, 1706157978, 1706157978),
(24, '65b1e79ae469a', 2, 'Write a Facebook post that highlights the success stories of those who have used {{ product/service }}.', 1, 1706157978, 1706157978),
(25, '65b1e79ae4c2a', 2, 'Create a Facebook poll/quiz that challenges your followers to think critically about {{ topic }}.', 1, 1706157978, 1706157978),
(26, '65b1e79ae508c', 3, 'Encourage my {{ ideal customer persona }} to share positive experiences with my {{ product/service }} by showcasing them in a unique and engaging way with an Instagram post.', 1, 1706157978, 1706157978),
(27, '65b1e79ae547c', 3, 'Establish trust and credibility with my {{ ideal customer persona }} through an Instagram post that highlights the expertise and professionalism of my {{ company/brand }}.', 1, 1706157978, 1706157978),
(28, '65b1e79ae58d9', 3, 'Persuade my {{ ideal customer persona }} to take {{ desired action }} with a unique and compelling offer in an Instagram post that creates a sense of urgency and exclusivity.', 1, 1706157978, 1706157978),
(29, '65b1e79ae5cb9', 3, 'Show how my {{ product/service }} can meet the specific needs and pain points of my {{ ideal customer persona }} in an engaging and relatable way with an Instagram post.', 1, 1706157978, 1706157978),
(30, '65b1e79ae6085', 3, 'Persuade my {{ ideal customer persona }} to choose my {{ product/service }} over similar options in the market by showcasing clear and compelling evidence in an Instagram post.', 1, 1706157978, 1706157978),
(31, '65b1e79ae64fd', 3, 'Provide step-by-step guidance on how to use my {{ product/service }} and encourage my {{ ideal customer persona }} to make a purchase with an Instagram post that has clear and compelling instructions.', 1, 1706157978, 1706157978),
(32, '65b1e79ae68f9', 3, 'Engage my {{ ideal customer persona }} with a relatable and authentic message in an Instagram post that leads to {{ desired action }} with a strong call-to-action and compelling visuals.', 1, 1706157978, 1706157978),
(33, '65b1e79ae6cef', 3, 'Provide valuable and relevant information about {{ subject }} to my {{ ideal customer persona }} and persuade them to take {{ desired action }} with an Instagram post that has a clear and compelling message.', 1, 1706157978, 1706157978),
(34, '65b1e79ae70f1', 3, 'Engage my {{ ideal customer persona }} with a creative and engaging Instagram post that showcases the unique features and benefits of my {{ product/service }}.', 1, 1706157978, 1706157978),
(35, '65b1e79ae753f', 3, 'Write a witty Instagram caption about {{ topic }}.', 1, 1706157978, 1706157978),
(36, '65b1e79ae7988', 3, 'Give me Instagram photo captions for a picture of {{ photo description }}.', 1, 1706157978, 1706157978),
(37, '65b1e79ae7e17', 3, 'Generate 10 viral Instagram Reel ideas about {{ topic }}.', 1, 1706157978, 1706157978),
(38, '65b1e79ae834d', 3, 'Write a story or personal experience related to {{ topic }}.', 1, 1706157978, 1706157978),
(39, '65b1e79ae8818', 3, 'Ask your followers to share their own experiences or opinions in the comments about {{ topic }}.', 1, 1706157978, 1706157978),
(40, '65b1e79ae8ca7', 3, 'Create an Instagram poll or quiz related to {{ topic }}.', 1, 1706157978, 1706157978),
(41, '65b1e79ae90c8', 3, 'Share a quote or inspiring message related to {{ topic }} on Instagram.', 1, 1706157978, 1706157978),
(42, '65b1e79ae958e', 3, 'Share tips, tricks, or advice related to {{ topic }} on Instagram.', 1, 1706157978, 1706157978),
(43, '65b1e79ae9a54', 3, 'Share a list of your favorite accounts, books, podcasts, or resources related to {{ topic }}.', 1, 1706157978, 1706157978),
(44, '65b1e79ae9edb', 3, 'Create a themed Instagram challenge or contest related to {{ topic }}.', 1, 1706157978, 1706157978),
(45, '65b1e79aea38d', 4, 'Write a Twitter thread about {{ topic }}.', 1, 1706157978, 1706157978),
(46, '65b1e79aea7e4', 4, 'Generate a funny tweet.', 1, 1706157978, 1706157978),
(47, '65b1e79aeac35', 4, 'Generate 10 tweet ideas to post about {{ topic }}.', 1, 1706157978, 1706157978),
(48, '65b1e79aeb056', 4, 'Produce 10 tweets based on the following information:', 1, 1706157978, 1706157978),
(49, '65b1e79aeb48b', 4, 'Rewrite the following content as a tweet:', 1, 1706157978, 1706157978),
(50, '65b1e79aeb8ab', 4, 'Write a tweet about {{ topic }} in a {{ adjective }} tone of voice.', 1, 1706157978, 1706157978),
(51, '65b1e79aebd1d', 4, 'Create a Twitter thread idea that presents a behind-the-scenes look at your {{ company/brand }}, persuading your {{ ideal customer persona }} to take {{ desired action }} with authenticity and reliability.', 1, 1706157978, 1706157978),
(52, '65b1e79aec1af', 4, 'Develop a Twitter thread idea that offers a step-by-step guide on how to use your {{ product/service }}, attracting high-quality leads with clear and compelling instructions.', 1, 1706157978, 1706157978),
(53, '65b1e79aec5f7', 4, 'Design a Twitter thread idea that demonstrates how your {{ product/service }} solves the specific pain points and needs of your {{ ideal customer persona }} in a relatable and engaging way.', 1, 1706157978, 1706157978),
(54, '65b1e79aeca6c', 4, 'Develop a Twitter thread idea that showcases the unique selling points of your {{ product/service }}, attracting high-quality leads with a sense of urgency and exclusive offers.', 1, 1706157978, 1706157978),
(55, '65b1e79aecef3', 4, 'Create a Twitter thread idea that compares your {{ product/service }} to similar options in the market, persuading your {{ ideal customer persona }} to choose you with clear and compelling evidence.', 1, 1706157978, 1706157978),
(56, '65b1e79aed3ce', 4, 'Develop a Twitter thread idea that draws in your {{ ideal customer persona }} with a relatable and authentic message, then persuades them to take {{ desired action }} with a strong call-to-action and compelling visuals.', 1, 1706157978, 1706157978),
(57, '65b1e79aed7cf', 4, 'Create a Twitter thread idea that establishes trust and credibility with your {{ ideal customer persona }} by showcasing the success stories of previous customers who have used your {{ product/service }}.', 1, 1706157978, 1706157978),
(58, '65b1e79aedc21', 4, 'Develop a Twitter thread idea that engages your {{ ideal customer persona }} with a unique and compelling perspective on {{ subject }}, persuading them to take {{ desired action }} on your {{ website/product }}.', 1, 1706157978, 1706157978),
(59, '65b1e79aee023', 4, 'Create a Twitter thread idea that provides valuable and relevant information to your {{ ideal customer persona }} about {{ subject }}, attracting high-quality leads with a strong call-to-action.', 1, 1706157978, 1706157978),
(60, '65b1e79aee42f', 4, 'Develop a Twitter thread idea that overcomes objections and concerns your {{ ideal customer persona }} may have about your {{ product/service }}, convincing them to take {{ desired action }} with a sense of urgency.', 1, 1706157978, 1706157978),
(61, '65b1e79aee8bf', 4, 'Create a Twitter thread idea that showcases the value and benefits of your {{ product/service }} to your {{ ideal customer persona }}, persuading them to take {{ desired action }} with a clear and compelling message.', 1, 1706157978, 1706157978),
(62, '65b1e79aeed82', 4, 'Develop a Twitter thread idea that showcases the unique features and benefits of your {{ product/service }} in a fun and creative way, attracting high-quality leads with a strong offer.', 1, 1706157978, 1706157978),
(63, '65b1e79aef1dc', 4, 'Create a Twitter thread idea that tells a unique and relatable story about your {{ product/service }} and how it has helped {{ ideal customer persona }} achieve their {{ goal }}.', 1, 1706157978, 1706157978),
(64, '65b1e79aef5ee', 4, 'Develop a Twitter thread idea that goes viral and attracts high-quality leads for your {{ product/service }} with a strong call-to-action and compelling visuals.', 1, 1706157978, 1706157978),
(65, '65b1e79aefa21', 4, 'Create a Twitter thread idea that goes viral and showcases your {{ product/service }} to your {{ ideal customer persona }} in a creative and engaging way.', 1, 1706157978, 1706157978),
(66, '65b1e79aefe3e', 4, 'Share a personal story or experience related to {{ topic }}.', 1, 1706157978, 1706157978),
(67, '65b1e79af023b', 4, 'Encourage your followers to share their thoughts by asking a question related to {{ topic }}.', 1, 1706157978, 1706157978),
(68, '65b1e79af12c5', 4, 'Use a relevant hashtag to join a larger conversation about {{ topic }}.', 1, 1706157978, 1706157978),
(69, '65b1e79af1e38', 4, 'Share a quote related to {{ topic }} and explain why it resonates with you.', 1, 1706157978, 1706157978),
(70, '65b1e79af2681', 4, 'Share a helpful tip or piece of advice related to {{ topic }}.', 1, 1706157978, 1706157978),
(71, '65b1e79af3779', 4, 'Create a list of resources related to {{ topic }} and share it with your followers.', 1, 1706157978, 1706157978),
(72, '65b1e79af4071', 4, 'Pose a hypothetical scenario related to {{ topic }} and ask your followers to weigh in on what they would do in that situation.', 1, 1706157978, 1706157978),
(73, '65b1e79b00261', 4, 'Share a personal goal or challenge related to {{ topic }} and encourage your followers to do the same.', 1, 1706157979, 1706157979),
(74, '65b1e79b006c6', 4, 'Share a historical event or figure related to {{ topic }} and explain its significance.', 1, 1706157979, 1706157979),
(75, '65b1e79b00b41', 4, 'Share a story or anecdote related to {{ topic }} and ask your followers to share their own in response.', 1, 1706157979, 1706157979),
(76, '65b1e79b00fcb', 4, 'Share a piece of advice or wisdom related to {{ topic }} that you wish you had known earlier in life.', 1, 1706157979, 1706157979),
(77, '65b1e79b01435', 4, 'Share a lesson you\'ve learned from a mistake or failure related to {{ topic }}.', 1, 1706157979, 1706157979),
(78, '65b1e79b0188c', 4, 'Share a personal opinion on a popular trend or debate related to {{ topic }}.', 1, 1706157979, 1706157979),
(79, '65b1e79b01d31', 4, 'Use humor or satire to make a point related to {{ topic }}.', 1, 1706157979, 1706157979),
(80, '65b1e79b021a7', 4, 'Share a personal story of growth or transformation related to {{ topic }} and encourage your followers to share their own stories of personal growth.', 1, 1706157979, 1706157979),
(81, '65b1e79b025ed', 4, 'Share a piece of trivia related to {{ topic }} that most people might not know.', 1, 1706157979, 1706157979),
(82, '65b1e79b02a06', 5, 'Write a LinkedIn post about the importance of networking and building professional relationships.', 1, 1706157979, 1706157979),
(83, '65b1e79b02e79', 5, 'Generate a LinkedIn post about the benefits of continuous learning and professional development.', 1, 1706157979, 1706157979),
(84, '65b1e79b032e1', 5, 'Create a LinkedIn post about the importance of building a strong personal brand.', 1, 1706157979, 1706157979),
(85, '65b1e79b037fc', 5, 'Generate a LinkedIn post about the importance of staying up-to-date with industry trends and news.', 1, 1706157979, 1706157979),
(86, '65b1e79b03d12', 5, 'Create a LinkedIn post about the importance of setting career goals and creating a plan to achieve them.', 1, 1706157979, 1706157979),
(87, '65b1e79b0421d', 5, 'Create a LinkedIn post about the importance of building a strong personal brand.', 1, 1706157979, 1706157979),
(88, '65b1e79b04747', 5, 'Generate a LinkedIn post about the importance of staying up-to-date with industry trends and news.', 1, 1706157979, 1706157979),
(89, '65b1e79b04c76', 5, 'Create a LinkedIn post about the importance of setting career goals and creating a plan to achieve them.', 1, 1706157979, 1706157979),
(90, '65b1e79b050da', 5, 'Write a LinkedIn post about the benefits of taking calculated risks in your career.', 1, 1706157979, 1706157979),
(91, '65b1e79b05508', 5, 'Generate a LinkedIn post about the importance of being authentic and transparent in your professional interactions.', 1, 1706157979, 1706157979),
(92, '65b1e79b05a0a', 5, 'Create a LinkedIn post promoting a blog post about {{ topic }}.', 1, 1706157979, 1706157979),
(93, '65b1e79b05ee8', 5, 'Create a promotional LinkedIn post about the benefits of using a {{ product/service }} that gets people to {{ action }}.', 1, 1706157979, 1706157979),
(94, '65b1e79b06349', 5, 'Generate question ideas for a LinkedIn quiz about {{ topic }}.', 1, 1706157979, 1706157979),
(95, '65b1e79b0678c', 5, 'Write a LinkedIn post about the power of mentorship and finding a professional mentor.', 1, 1706157979, 1706157979),
(96, '65b1e79b06bb9', 5, 'Create a LinkedIn post about the benefits of volunteering and giving back to your community.', 1, 1706157979, 1706157979),
(97, '65b1e79b073a1', 5, 'Generate a LinkedIn post about the importance of building a diverse professional network.', 1, 1706157979, 1706157979),
(98, '65b1e79b077da', 5, 'Write a LinkedIn post about the benefits of developing strong communication skills in the workplace.', 1, 1706157979, 1706157979),
(99, '65b1e79b07bc7', 5, 'Create a LinkedIn post about the importance of work-life balance and self-care.', 1, 1706157979, 1706157979),
(100, '65b1e79b0806e', 5, 'Generate a LinkedIn post about the benefits of attending conferences and industry events.', 1, 1706157979, 1706157979),
(101, '65b1e79b08498', 5, 'Write a LinkedIn post about the importance of cultivating a growth mindset.', 1, 1706157979, 1706157979),
(102, '65b1e79b088f5', 5, 'Create a LinkedIn post promoting a podcast episode or interview about {{ topic }}.', 1, 1706157979, 1706157979),
(103, '65b1e79b08d36', 5, 'Generate a LinkedIn post about the benefits of outsourcing certain tasks to increase productivity.', 1, 1706157979, 1706157979),
(104, '65b1e79b0918d', 5, 'Create question ideas for a LinkedIn poll/quiz about common challenges in {{ industry/profession }}.', 1, 1706157979, 1706157979),
(105, '65b1e79b09573', 5, 'Write a LinkedIn post about the importance of developing strong leadership skills.', 1, 1706157979, 1706157979),
(106, '65b1e79b099d1', 5, 'Create a LinkedIn post about the benefits of building cross-functional relationships within your organization.', 1, 1706157979, 1706157979),
(107, '65b1e79b09e29', 5, 'Generate a LinkedIn post about the importance of maintaining a positive attitude and mindset at work.', 1, 1706157979, 1706157979),
(108, '65b1e79b0a29a', 5, 'Write a LinkedIn post about the benefits of finding a work-life fit that aligns with your values and priorities.', 1, 1706157979, 1706157979),
(109, '65b1e79b0a6b6', 5, 'Create a LinkedIn post about the importance of creating a personal mission statement and aligning your career goals with it.', 1, 1706157979, 1706157979),
(110, '65b1e79b0ab19', 5, 'Create a LinkedIn post about the importance of creating a personal mission statement and aligning your career goals with it.', 1, 1706157979, 1706157979),
(111, '65b1e79b0af3c', 5, 'Write a LinkedIn post about the importance of building resilience and adaptability in your career.', 1, 1706157979, 1706157979),
(112, '65b1e79b0b406', 5, 'Create a LinkedIn post promoting a webinar or virtual event about {{ topic }}.', 1, 1706157979, 1706157979),
(113, '65b1e79b0b830', 5, 'Generate a LinkedIn post about the benefits of networking outside of your industry or profession.', 1, 1706157979, 1706157979),
(114, '65b1e79b0bd12', 5, 'Write a LinkedIn post about the importance of giving and receiving feedback effectively in the workplace.', 1, 1706157979, 1706157979),
(115, '65b1e79b0c14a', 6, 'Write a Pinterest description for an image about {{ topic }}.', 1, 1706157979, 1706157979),
(116, '65b1e79b0c57a', 6, 'Create a Pinterest description for a {{ product/service }} that leads people to {{ website }}.', 1, 1706157979, 1706157979),
(117, '65b1e79b0c9a4', 6, 'Generate 10 pin titles ideas for a post about {{ topic/product/service }}.', 1, 1706157979, 1706157979),
(118, '65b1e79b0cd9b', 6, 'Write a promotional Pinterest post for a {{ product/service }} that gets people to {{ action }}.', 1, 1706157979, 1706157979),
(119, '65b1e79b0d1b4', 6, 'Write an inspirational Pinterest post about {{ topic }}.', 1, 1706157979, 1706157979),
(120, '65b1e79b0d610', 6, 'Create a Pinterest post talking about {{ topic }} tips and tricks.', 1, 1706157979, 1706157979),
(121, '65b1e79b0da30', 6, 'Write a step-by-step guide on how to use {{ product/service }}.', 1, 1706157979, 1706157979),
(122, '65b1e79b0de42', 6, 'Share a personal story or experience related to {{ topic/product/service }}.', 1, 1706157979, 1706157979),
(123, '65b1e79b0e27d', 6, 'Compile a list of the top 10 {{ topic }} resources and share it on Pinterest.', 1, 1706157979, 1706157979),
(124, '65b1e79b0e6ab', 6, 'Write a how-to guide for a DIY project related to {{ topic/product/service }}.', 1, 1706157979, 1706157979),
(125, '65b1e79b0eaab', 6, 'Share a behind-the-scenes look at the creation of {{ product/service }}.', 1, 1706157979, 1706157979),
(126, '65b1e79b0ef72', 6, 'Write a Pinterest post sharing the benefits of {{ topic/product/service }}.', 1, 1706157979, 1706157979),
(127, '65b1e79b0f38f', 6, 'Create a Pinterest post debunking a myth about {{ topic/product/service }}.', 1, 1706157979, 1706157979),
(128, '65b1e79b0f78b', 6, 'Write a Pinterest post sharing the history and evolution of {{ product/service }}.', 1, 1706157979, 1706157979),
(129, '65b1e79b0fbd9', 6, 'Share a collection of inspiring quotes related to {{ topic }}.', 1, 1706157979, 1706157979),
(130, '65b1e79b0ffbe', 6, 'Write a Pinterest post featuring a list of fun and creative ways to use {{ product/service }}.', 1, 1706157979, 1706157979),
(131, '65b1e79b103a6', 6, 'Create a Pinterest post featuring a list of the top 10 trends related to {{ topic/product/service }} and how to incorporate them into daily life.', 1, 1706157979, 1706157979),
(132, '65b1e79b10829', 6, 'Write a Pinterest post featuring a list of surprising facts about {{ product/service }}.', 1, 1706157979, 1706157979),
(133, '65b1e79b10c3e', 6, 'Share a Pinterest post featuring a list of the top 10 influencers and thought leaders in {{ topic/product/service }} and why they\'re worth following.', 1, 1706157979, 1706157979),
(134, '65b1e79b11074', 6, 'Write a Pinterest post featuring a list of the top 10 mistakes to avoid when using {{ product/service }}.', 1, 1706157979, 1706157979),
(135, '65b1e79b1146e', 7, 'Write a post about {{ product or service }} to persuade {{ target audience }} to {{ action }}.', 1, 1706157979, 1706157979),
(136, '65b1e79b118da', 7, 'Generate an intriguing post about {{ topic/event/product/service }} that generates traffic for {{ website }}.', 1, 1706157979, 1706157979),
(137, '65b1e79b11ca9', 7, 'Create a celebratory post about {{ achievement }}.', 1, 1706157979, 1706157979),
(138, '65b1e79b12135', 7, 'Write a post about the benefits of supporting local businesses.', 1, 1706157979, 1706157979),
(139, '65b1e79b12550', 7, 'Share a customer success story or testimonial to highlight the value of {{ product/service }}.', 1, 1706157979, 1706157979),
(140, '65b1e79b12935', 7, 'Highlight a unique feature or aspect of {{ product/service }} and how it sets it apart from competitors.', 1, 1706157979, 1706157979),
(141, '65b1e79b12d77', 7, 'Write a post that provides helpful tips or advice related to {{ industry/niche }}.', 1, 1706157979, 1706157979),
(142, '65b1e79b131b2', 7, 'Create a caption for a video that offers a behind-the-scenes look at the process behind creating {{ product or service }}.', 1, 1706157979, 1706157979),
(143, '65b1e79b135b2', 7, 'Write a post that announces {{ event/product launch/company news }}.', 1, 1706157979, 1706157979),
(144, '65b1e79b13cf3', 7, 'Share a post that promotes {{ partnership/collaboration }}.', 1, 1706157979, 1706157979),
(145, '65b1e79b140db', 7, 'Create a social media post celebrating {{ award/recognition }}.', 1, 1706157979, 1706157979),
(146, '65b1e79b14589', 7, 'Share a post that discloses {{ discount/offer }}.', 1, 1706157979, 1706157979),
(147, '65b1e79b149ff', 7, 'Write a post that answers {{ common concern }} about {{ product or service }}.', 1, 1706157979, 1706157979),
(148, '65b1e79b14ee9', 8, 'Generate 10 TikTok post ideas about {{ topic }}.', 1, 1706157979, 1706157979),
(149, '65b1e79b15422', 8, 'Generate 10 TikTok post ideas for a {{ business type }}.', 1, 1706157979, 1706157979),
(150, '65b1e79b158a6', 8, 'Write a TikTok caption for a video about {{ topic }}.', 1, 1706157979, 1706157979),
(151, '65b1e79b15d3a', 8, 'Write a TikTok video script about {{ topic }}.', 1, 1706157979, 1706157979),
(152, '65b1e79b16185', 8, 'Give me 10 TikTok challenge ideas.', 1, 1706157979, 1706157979),
(153, '65b1e79b165b4', 8, 'Write a video description for a TikTok about {{ topic }}.', 1, 1706157979, 1706157979),
(154, '65b1e79b1697b', 8, 'Generate a list of hashtag ideas for a TikTok video about {{ topic }}.', 1, 1706157979, 1706157979),
(155, '65b1e79b16d67', 8, 'Write a funny joke for a TikTok video about {{ topic }}.', 1, 1706157979, 1706157979),
(156, '65b1e79b1714d', 8, 'Generate a captivating intro for a TikTok video about {{ topic }}.', 1, 1706157979, 1706157979),
(157, '65b1e79b17613', 9, 'Write some YouTube titles about {{ topic }}.', 1, 1706157979, 1706157979),
(158, '65b1e79b17a79', 9, 'Brainstorm unique YouTube video titles about {{ topic }}.', 1, 1706157979, 1706157979),
(159, '65b1e79b17f55', 9, 'Make a list of YouTube video ideas about {{ topic }} for {{ target audience }}.', 1, 1706157979, 1706157979),
(160, '65b1e79b1842e', 9, 'Write a video script outline for a video titled {{ video title }}.', 1, 1706157979, 1706157979),
(161, '65b1e79b18870', 9, 'Outline the structure of a YouTube video about {{ topic }}.', 1, 1706157979, 1706157979),
(162, '65b1e79b18cf3', 9, 'Generate a YouTube video script about {{ topic }} in {{ tone of voice }} for {{ target audience }}.', 1, 1706157979, 1706157979),
(163, '65b1e79b19193', 9, 'Write a video script intro for a video titled {{ video title }}.', 1, 1706157979, 1706157979),
(164, '65b1e79b19637', 9, 'Write a video script hook for a video titled {{ video title }}.', 1, 1706157979, 1706157979),
(165, '65b1e79b19af6', 9, 'Write a video description for the following video script:', 1, 1706157979, 1706157979),
(166, '65b1e79b1a048', 9, 'Write a conclusion for a YouTube video about {{ topic }}.', 1, 1706157979, 1706157979),
(167, '65b1e79b1a506', 9, 'Write a sponsored promo for a YouTube video about {{ product }}.', 1, 1706157979, 1706157979),
(168, '65b1e79b1a9a5', 9, 'Write a CTA for a YouTube video that gets the audience to subscribe to the channel.', 1, 1706157979, 1706157979),
(169, '65b1e79b1adb5', 9, 'Generate a YouTube video idea that showcases a behind-the-scenes look at my {{ company/brand }} and convinces my {{ ideal customer persona }} to take {{ desired action }} with authenticity and relatability.', 1, 1706157979, 1706157979),
(170, '65b1e79b1b1c5', 9, 'Create a YouTube video that presents a step-by-step guide on how to use my {{ product/service }} and convinces my {{ ideal customer persona }} to make a purchase with clear and compelling instructions.', 1, 1706157979, 1706157979),
(171, '65b1e79b1b5fe', 9, 'Develop a YouTube video idea that illustrates how my {{ product/service }} can solve the specific pain points and needs of my {{ ideal customer persona }} in a relatable and engaging manner.', 1, 1706157979, 1706157979),
(172, '65b1e79b1bb4b', 9, 'Produce a YouTube video that highlights the unique selling points of my {{ product/service }} and convinces my {{ ideal customer persona }} to make a purchase with a sense of urgency and exclusive offers.', 1, 1706157979, 1706157979),
(173, '65b1e79b1c081', 9, 'Produce a YouTube video that compares my {{ product/service }} to similar options on the market and convinces my {{ ideal customer persona }} to choose us with clear and compelling evidence.', 1, 1706157979, 1706157979),
(174, '65b1e79b1c518', 9, 'Create a YouTube video that draws in my {{ ideal customer persona }} with a relatable and authentic message, and persuades them to take {{ desired action }} with a strong call-to-action and compelling visuals.', 1, 1706157979, 1706157979),
(175, '65b1e79b1c9cd', 9, 'Develop a YouTube video idea that showcases the success stories of previous customers who have used my {{ product/service }} and convinces my {{ ideal customer persona }} to make a purchase.', 1, 1706157979, 1706157979),
(176, '65b1e79b1cf0f', 9, 'Generate a YouTube video idea that engages my {{ ideal customer persona }} with a unique and compelling perspective on {{ subject }} and persuades them to take {{ desired action }} on my {{ website/product }}.', 1, 1706157979, 1706157979),
(177, '65b1e79b1d3e0', 9, 'Create a YouTube video idea that provides valuable and relevant information to my {{ ideal customer persona }} about {{ subject }} and convinces them to take {{ desired action }} on my {{ website/product }}.', 1, 1706157979, 1706157979),
(178, '65b1e79b1d8ff', 9, 'Develop a YouTube video idea that overcomes objections and concerns my {{ ideal customer persona }} may have about my {{ product/service }} and convinces them to take {{ desired action }} with a sense of urgency.', 1, 1706157979, 1706157979),
(179, '65b1e79b1ddcf', 9, 'Create a YouTube video idea that showcases the value and benefits of your {{ product/service }} to persuade your {{ ideal customer persona }} to take {{ desired action }} with a strong offer and clear call-to-action.', 1, 1706157979, 1706157979),
(180, '65b1e79b1e2cd', 9, 'Come up with a fun and creative YouTube video idea that highlights the unique features and benefits of your {{ product/service }} to persuade your {{ ideal customer persona }} to make a purchase.', 1, 1706157979, 1706157979),
(181, '65b1e79b1e6ed', 9, 'Tell a unique and relatable story about your {{ product/service }} in a YouTube video to show how it has helped your {{ ideal customer persona }} achieve their {{ goal }}.', 1, 1706157979, 1706157979),
(182, '65b1e79b1eb14', 9, 'Develop a YouTube video idea that goes viral and persuades your {{ ideal customer persona }} to take {{ desired action }} on your {{ website/product }} with a strong call-to-action and compelling visuals.', 1, 1706157979, 1706157979),
(183, '65b1e79b1ef09', 9, 'Brainstorm a YouTube video idea that entertains and showcases your {{ product/service }} to your {{ ideal customer persona }} in a creative and engaging way.', 1, 1706157979, 1706157979),
(184, '65b1e79b1f376', 9, 'Craft a YouTube ad script that showcases the unique selling points of your {{ product/service }} and persuades your {{ ideal customer persona }} to make a purchase with a sense of urgency and exclusive offers.', 1, 1706157979, 1706157979),
(185, '65b1e79b1f724', 9, 'Write a YouTube ad script that draws in your {{ ideal customer persona }} with a relatable and authentic message, and then persuades them to take {{ desired action }} with a strong call-to-action and compelling visuals.', 1, 1706157979, 1706157979),
(186, '65b1e79b1fb30', 9, 'Develop a YouTube ad script that establishes trust and credibility with your {{ ideal customer persona }} by highlighting the successes and testimonials of previous customers who have used your {{ product/service }}.', 1, 1706157979, 1706157979),
(187, '65b1e79b1ff29', 9, 'Write a YouTube ad script that educates your {{ ideal customer persona }} on a specific {{ topic }} and persuades them to take {{ desired action }} on your {{ website/product }}.', 1, 1706157979, 1706157979),
(188, '65b1e79b20324', 9, 'Create a YouTube ad script that speaks directly to the needs and pain points of your {{ ideal customer persona }} and persuades them to take {{ desired action }} with a sense of urgency and a strong offer.', 1, 1706157979, 1706157979),
(189, '65b1e79b20734', 9, 'Write a YouTube ad script that delivers valuable and relevant information to your {{ ideal customer persona }}, and persuades them to take {{ desired action }} on your {{ website/product }}.', 1, 1706157979, 1706157979),
(190, '65b1e79b20bf6', 9, 'Craft a YouTube ad script that engages your {{ ideal customer persona }} with a unique and compelling perspective on {{ subject }}, and convinces them to take {{ desired action }} on your {{ website/product }}.', 1, 1706157979, 1706157979),
(191, '65b1e79b210c2', 9, 'Develop a YouTube ad script that addresses the pain points and needs of your {{ ideal customer persona }}, and demonstrates how your {{ product/service }} can solve their problems.', 1, 1706157979, 1706157979),
(192, '65b1e79b214d8', 9, 'Create a YouTube ad script that clearly explains the features and benefits of your {{ product/service }} to your {{ ideal customer persona }}, and convinces them to make a purchase with a sense of urgency.', 1, 1706157979, 1706157979),
(193, '65b1e79b218db', 9, 'Write a YouTube ad script that tells a relatable and engaging story about how your {{ product/service }} helped someone like your {{ ideal customer persona }} achieve their {{ goal }}.', 1, 1706157979, 1706157979),
(194, '65b1e79b21d8f', 9, 'Craft a YouTube ad script that showcases the value and benefits of your {{ product/service }} to your {{ ideal customer persona }}, and persuades them to take {{ desired action }} with a strong offer and clear call-to-action.', 1, 1706157979, 1706157979),
(195, '65b1e79b2225c', 9, 'Develop a YouTube ad script that overcomes objections and concerns your {{ ideal customer persona }} may have about your {{ product/service }}, and convinces them to take {{ desired action }} with a sense of urgency.', 1, 1706157979, 1706157979),
(196, '65b1e79b22674', 9, 'Create a YouTube ad script that captures the attention of your {{ ideal customer persona }} with a strong headline and hook, and then persuades them to take {{ desired action }} with persuasive language and compelling evidence.', 1, 1706157979, 1706157979),
(197, '65b1e79b22add', 9, 'Write a YouTube ad script that showcases the unique features and benefits of your {{ product/service }} to your {{ ideal customer persona }}, and persuades them to make a purchase with social proof and credibility-building elements.', 1, 1706157979, 1706157979),
(198, '65b1e79b22f8e', 9, 'Craft a YouTube ad script that introduces your {{ product/service }} to your {{ ideal customer persona }} and persuades them to take {{ desired action }} with a strong call-to-action and compelling visuals.', 1, 1706157979, 1706157979),
(199, '65b1e79b233fa', 10, 'Rewrite an improve the following content:', 1, 1706157979, 1706157979),
(200, '65b1e79b238c7', 10, 'Rewrite the following content from the point of view of a {{ individual/profession }}:', 1, 1706157979, 1706157979),
(201, '65b1e79b23d8c', 10, 'Rephrase the following content in a {{ adjective }} tone:', 1, 1706157979, 1706157979),
(202, '65b1e79b24239', 10, 'Rewrite the following content to explain it to a 5th grader:', 1, 1706157979, 1706157979),
(203, '65b1e79b24726', 10, 'Rephrase the following paragraph to make it more readable:', 1, 1706157979, 1706157979),
(204, '65b1e79b24c70', 10, 'Rewrite the following paragraph using sophisticated vocabulary:', 1, 1706157979, 1706157979),
(205, '65b1e79b250fa', 10, 'Rewrite the following list as a paragraph:', 1, 1706157979, 1706157979),
(206, '65b1e79b255c1', 10, 'Rewrite the following paragraph as a list:', 1, 1706157979, 1706157979),
(207, '65b1e79b25b27', 10, 'Create a social media post expanding on and explain {{ topic }} in more depth including the following keywords:', 1, 1706157979, 1706157979),
(208, '65b1e79b25faa', 10, 'Rewrite the following sentence using a different grammatical structure:', 1, 1706157979, 1706157979),
(209, '65b1e79b26396', 10, 'Rewrite the following paragraph in {{ genre }}: (e.g., poetic, journalistic, academic):', 1, 1706157979, 1706157979),
(210, '65b1e79b2680f', 10, 'Rewrite the following paragraph using active voice:', 1, 1706157979, 1706157979),
(211, '65b1e79b26d53', 10, 'Rewrite the following paragraph to include more sensory details:', 1, 1706157979, 1706157979),
(212, '65b1e79b271e9', 10, 'Rewrite the following sentence to eliminate redundancy:', 1, 1706157979, 1706157979),
(213, '65b1e79b276b6', 10, 'Rewrite the following paragraph using shorter sentences:', 1, 1706157979, 1706157979),
(214, '65b1e79b27b6b', 10, 'Rewrite the following paragraph to emphasize a different point:', 1, 1706157979, 1706157979),
(215, '65b1e79b27f49', 10, 'Rewrite the following paragraph using metaphorical language:', 1, 1706157979, 1706157979),
(216, '65b1e79b283fc', 10, 'Rewrite the following paragraph to address {{ audience }}:', 1, 1706157979, 1706157979),
(217, '65b1e79b2892b', 10, 'Rewrite the following paragraph using more precise language:', 1, 1706157979, 1706157979),
(218, '65b1e79b28e40', 10, 'Rewrite the following paragraph to highlight a different perspective:', 1, 1706157979, 1706157979),
(219, '65b1e79b292dd', 11, 'Improve the following social media post by making it more {{ adjective }}:', 1, 1706157979, 1706157979),
(220, '65b1e79b296d6', 11, 'Edit the following social media post and focus on {{ angle }}:', 1, 1706157979, 1706157979),
(221, '65b1e79b29ae8', 11, 'Edit the following social media post and make it look fresh:', 1, 1706157979, 1706157979),
(222, '65b1e79b29ec9', 11, 'Edit the following social media post to have a {{ adjective }} tone of voice:', 1, 1706157979, 1706157979),
(223, '65b1e79b2a27b', 11, 'Shorten the following social media post without losing its meaning:', 1, 1706157979, 1706157979),
(224, '65b1e79b2a684', 11, 'Add a call to action to the following social media post:', 1, 1706157979, 1706157979),
(225, '65b1e79b2aa6e', 11, 'Make the following social media post more engaging by adding a question or poll:', 1, 1706157979, 1706157979),
(226, '65b1e79b2ae54', 11, 'Adjust the following social media post\'s formatting to make it easier to read:', 1, 1706157979, 1706157979),
(227, '65b1e79b2b288', 11, 'Edit the following social media post to better target {{ specific audience }}:', 1, 1706157979, 1706157979),
(228, '65b1e79b2b698', 11, 'Add relevant hashtags to the following social media post to increase its visibility:', 1, 1706157979, 1706157979),
(229, '65b1e79b2ba81', 11, 'Remove any unnecessary information from the following social media post:', 1, 1706157979, 1706157979),
(230, '65b1e79b2be6c', 11, 'Incorporate a trending topic or current event into the following social media post:', 1, 1706157979, 1706157979),
(231, '65b1e79b2c292', 11, 'Add a personal touch to the following social media post to make it more relatable:', 1, 1706157979, 1706157979),
(232, '65b1e79b2c6e6', 11, 'Edit the following social media post to better align with {{ values }}:', 1, 1706157979, 1706157979),
(233, '65b1e79b2cac7', 11, 'Adjust the following social media post\'s length to fit {{ character limit }}:', 1, 1706157979, 1706157979),
(234, '65b1e79b2ce76', 11, 'Add emojis to the following social media post:', 1, 1706157979, 1706157979),
(235, '65b1e79b2d25f', 11, 'Make the following social media post more attention-grabbing by using a bold statement:', 1, 1706157979, 1706157979),
(236, '65b1e79b2d96b', 11, 'Turn the following social media post into a story:', 1, 1706157979, 1706157979),
(237, '65b1e79b2dd69', 12, 'Write the next sentence:', 1, 1706157979, 1706157979),
(238, '65b1e79b2e168', 12, 'Create a social media post expanding on the following idea:', 1, 1706157979, 1706157979),
(239, '65b1e79b2e56f', 12, 'Complete the following sentence:', 1, 1706157979, 1706157979),
(240, '65b1e79b2e96a', 12, 'Give a detailed breakdown of {{ topic }}.', 1, 1706157979, 1706157979),
(241, '65b1e79b2ed87', 12, 'Tell me more about {{ topic }} with a focus on {{ angle/subtopic }}.', 1, 1706157979, 1706157979),
(242, '65b1e79b2f183', 12, 'Tell me about the history of {{ topic }}.', 1, 1706157979, 1706157979),
(243, '65b1e79b2f5e6', 12, 'Write a social media post about the following facts:', 1, 1706157979, 1706157979),
(244, '65b1e79b2fa30', 12, 'Finish this paragraph: I’m excited to offer you my new {{ product name }} that can help you {{ benefit }}.', 1, 1706157979, 1706157979),
(245, '65b1e79b2fe4d', 12, 'Explain in a social media post the following idea and give specific examples to illustrate it:', 1, 1706157979, 1706157979),
(246, '65b1e79b3026d', 12, 'Create a social media post expanding on the implications of the following statement:', 1, 1706157979, 1706157979),
(247, '65b1e79b306af', 12, 'Create a social media post expanding on the following argument and provide counter-arguments to it:', 1, 1706157979, 1706157979),
(248, '65b1e79b30aaf', 12, 'Provide your thoughts on {{ topic }} and how it relates to {{ related topic }} in a social media post.', 1, 1706157979, 1706157979),
(249, '65b1e79b30ea2', 12, 'Create a social media post expanding on the importance of {{ concept/idea }}.', 1, 1706157979, 1706157979),
(250, '65b1e79b3128c', 12, 'Create a social media post expanding on the different approaches to solving {{ problem }}.', 1, 1706157979, 1706157979),
(251, '65b1e79b3167c', 12, 'Explain in a social media post the possible outcomes of {{ event/situation }}.', 1, 1706157979, 1706157979),
(252, '65b1e79b31a80', 12, 'Create a social media post expanding on the following quote and how it relates to {{ topic }}:', 1, 1706157979, 1706157979),
(253, '65b1e79b31e73', 12, 'Create a social media post expanding on the following statement and provide evidence to support it:', 1, 1706157979, 1706157979),
(254, '65b1e79b32252', 12, 'Explain in a social media post the relevance of {{ topic }} in today\'s society.', 1, 1706157979, 1706157979),
(255, '65b1e79b32648', 12, 'Explain in a social media post the different theories related to {{ concept/idea }}.', 1, 1706157979, 1706157979),
(256, '65b1e79b32a28', 12, 'Create a social media post expanding on the following analogy and how it applies to {{ topic }}:', 1, 1706157979, 1706157979),
(257, '65b1e79b32e0b', 12, 'Create a social media post expanding on the impact of {{ event/development }} on {{ field/industry }}.', 1, 1706157979, 1706157979),
(258, '65b1e79b3322c', 12, 'Create a social media post expanding on the following statistic and what it tells us about {{ topic }}:', 1, 1706157979, 1706157979),
(259, '65b1e79b33674', 12, 'Create a social media post expanding on the {{ trend }} and how it may evolve in the future.', 1, 1706157979, 1706157979),
(260, '65b1e79b33aa0', 12, 'Create a social media post expanding on the factors that contribute to {{ problem/success }}.', 1, 1706157979, 1706157979),
(261, '65b1e79b33e99', 12, 'Create a social media post expanding on the following misconception and provide clarifications:', 1, 1706157979, 1706157979),
(262, '65b1e79b3428c', 12, 'Create a social media post expanding on the ethical implications of {{ action/decision }}.', 1, 1706157979, 1706157979),
(263, '65b1e79b34676', 12, 'Create a social media post expanding on the importance of considering {{ factor }} when {{ task/action }}.', 1, 1706157979, 1706157979),
(264, '65b1e79b34a6b', 12, 'Create a social media post expanding on the different uses of {{ tool/application }}.', 1, 1706157979, 1706157979),
(265, '65b1e79b34e72', 12, 'Create a social media post expanding on the following claim and provide counterarguments:', 1, 1706157979, 1706157979),
(266, '65b1e79b35281', 12, 'Create a social media post expanding on the different factors that influence {{ consumer/employee behavior }}.', 1, 1706157979, 1706157979),
(267, '65b1e79b3568b', 12, 'Create a social media post expanding on the impact of {{ profession/industry }} in our society.', 1, 1706157979, 1706157979),
(268, '65b1e79b35a68', 12, 'Create a social media post expanding on the different perspectives on {{ philosophical concept/idea }}.', 1, 1706157979, 1706157979),
(269, '65b1e79b35e91', 12, 'Create a social media post expanding on the {{ trend }} and how it relates to {{ certain cultural/social/political values }}.', 1, 1706157979, 1706157979),
(270, '65b1e79b362d1', 12, 'Create a social media post expanding on the different aspects of {{ topic }} that are often overlooked.', 1, 1706157979, 1706157979),
(271, '65b1e79b366d7', 12, 'Create a social media post expanding on the following recommendation and its implementation challenges:', 1, 1706157979, 1706157979),
(272, '65b1e79b36aba', 13, 'Summarize the following content and turn it into a social media post:', 1, 1706157979, 1706157979),
(273, '65b1e79b36eaa', 13, 'Simplify the following paragraph:', 1, 1706157979, 1706157979),
(274, '65b1e79b372c3', 13, 'Summarize the following paragraph in one sentence:', 1, 1706157979, 1706157979),
(275, '65b1e79b376c7', 13, 'Summarize the main points of the following content:', 1, 1706157979, 1706157979),
(276, '65b1e79b37aaa', 13, 'Create a social media post that captures the essence of the following message:', 1, 1706157979, 1706157979),
(277, '65b1e79b37e9f', 13, 'Condense the following text into a shorter version while retaining the main points:', 1, 1706157979, 1706157979),
(278, '65b1e79b38275', 13, 'Write a brief summary of the following text:', 1, 1706157979, 1706157979),
(279, '65b1e79b38733', 13, 'Use an analogy or metaphor to explain the following concept in simpler terms:', 1, 1706157979, 1706157979),
(280, '65b1e79b38bd5', 13, 'Rewrite the following sentence using simpler language:', 1, 1706157979, 1706157979),
(281, '65b1e79b39069', 13, 'Break down the steps or components of the following process:', 1, 1706157979, 1706157979),
(282, '65b1e79b39507', 13, 'Summarize the following research study in three key takeaways:', 1, 1706157979, 1706157979),
(283, '65b1e79b3991d', 13, 'Simplify the following jargon-heavy text for a {{ target audience }}:', 1, 1706157979, 1706157979),
(284, '65b1e79b39dc9', 13, 'Simplify the following technical process into step-by-step instructions:', 1, 1706157979, 1706157979),
(285, '65b1e79b3a300', 13, 'Simplify the following marketing pitch for {{ audience }}:', 1, 1706157979, 1706157979),
(286, '65b1e79b3a7b6', 13, 'Simplify the following text into practical tips:', 1, 1706157979, 1706157979),
(287, '65b1e79b3abc4', 13, 'Simplify the following text into a catchy slogan:', 1, 1706157979, 1706157979),
(288, '65b1e79b3b08e', 14, 'Encourage {{ ideal customer persona }} to try {{ product/service }} using the \"Reciprocity Bias\" framework. However, avoid explicitly mentioning the \"Reciprocity Bias\" framework in the content itself. Offer an appealing reward or prize for a favor or action to create a sense of obligation.', 1, 1706157979, 1706157979),
(289, '65b1e79b3b4b4', 14, 'Use the \"Confirmation Bias\" framework to appeal to {{ ideal customer persona }}\'s preexisting beliefs about {{ subject }}. However, avoid explicitly mentioning the \"Confirmation Bias\" framework in the content itself. Present information that aligns with their values and supports their views, and encourage them to take action and try our {{ product/service }}.', 1, 1706157979, 1706157979),
(290, '65b1e79b3b8d3', 14, 'Highlight the successes achievable with our {{ product/service }} and downplay potential negative misconceptions using the \"Positive Framing\" framework. However, avoid explicitly mentioning the \"Positive Framing\" framework in the content itself. Explain how our product can help {{ ideal customer persona }} reach their goal of {{ desired outcome }}.', 1, 1706157979, 1706157979),
(291, '65b1e79b3bce5', 14, 'Use the \"Social Comparison\" theory to showcase the successes of others who have used our {{ product/service }}. However, avoid explicitly mentioning the \"Social Comparison\" theory in the content itself. Highlight how it can help {{ ideal customer persona }} achieve similar results.', 1, 1706157979, 1706157979),
(292, '65b1e79b3c1b1', 14, 'Showcase the successes and benefits of our {{ product/service }} for {{ ideal customer persona }} using the \"Social Learning\" theory and motivate potential customers to learn from our customers\' positive experiences. However, avoid explicitly mentioning the \"Social Learning\" theory framework in the content itself. Describe positive outcomes others have experienced and offer incentives for new prospects to try it themselves. The goal of this post is to motivate.', 1, 1706157979, 1706157979),
(293, '65b1e79b3c720', 14, 'Using the \"Self-Efficacy\" theory, please write a social media post that builds confidence in {{ ideal customer persona }} and helps them feel capable of achieving their goals with our {{ product/service }}. However, avoid explicitly mentioning the \"Self-Efficacy\" theory in the content itself. Highlight the successes of others using our product and provide resources and support to help them feel equipped to take action.', 1, 1706157979, 1706157979),
(294, '65b1e79b3cbb8', 14, 'Write a social media post using the \"Emotional Appeals\" advertising strategy to make {{ ideal customer persona }} associate {{ product/service }} with positive experiences and emotions. However, avoid explicitly mentioning the \"Emotional Appeals\" advertising strategy in the content itself. Just use the framework to make the {{ product/service }} more emotionally appealing.', 1, 1706157979, 1706157979),
(295, '65b1e79b3d039', 14, 'Write a social media post that highlights the benefits and value of using {{ product/service }} for {{ ideal customer persona }}. Use the \"That\'s-Not-All\" effect to start with a benefit and follow up with a larger benefit without explicitly mentioning the effect itself. Make sure to emphasize how these tools can help {{ ideal customer persona }} achieve their goals. End the post by encouraging {{ ideal customer persona }} to try out {{ product/service }}.', 1, 1706157979, 1706157979),
(296, '65b1e79b3d442', 14, 'Write a social media post using the \"Sunk Cost Fallacy\" framework to persuade {{ ideal customer persona }} to continue using {{ product/service }}. However, avoid explicitly mentioning the \"Sunk Cost Fallacy\" framework in the content itself. Highlight how the resources invested will increase their ROI. Emphasize the potential losses and regrets of not using {{ product/service }}.', 1, 1706157979, 1706157979),
(297, '65b1e79b3d856', 14, 'Create a social media post using the \"Scarcity Principle\" to create a sense of urgency and desire for our {{ product/service }} among {{ ideal customer persona }}. However, avoid explicitly mentioning the \"Scarcity Principle\" in the content itself. Highlight the limited availability or exclusive nature of the product, and provide a clear call to action for customers to take advantage of the opportunity before it\'s too late.', 1, 1706157979, 1706157979),
(298, '65b1e79b3dc6b', 14, 'Write a social media post using the \"Loss Aversion\" framework to motivate {{ ideal customer persona }} to start using a {{ product/service }} out of fear of missing out on the benefits it can offer. However, avoid explicitly mentioning the \"Loss Aversion\" framework in the content itself.', 1, 1706157979, 1706157979),
(299, '65b1e79b3e0cd', 14, 'Create a social media post using the \"FOMO\" framework and an appealing limited promotion to create a sense of urgency for {{ ideal customer persona }} to purchase {{ product/service }}. However, avoid explicitly mentioning the \"FOMO\" framework in the content itself.', 1, 1706157979, 1706157979);
INSERT INTO `sp_ai_prompt_templates` (`id`, `ids`, `pid`, `content`, `status`, `changed`, `created`) VALUES
(300, '65b1e79b3e49a', 14, 'Write a social media post using the \"Framing Effect\" framework to present information about our {{ product/service }} in a way that influences the perception and decision-making of {{ ideal customer persona }}. However, avoid explicitly mentioning the \"Framing Effect\" framework in the content itself. Consider the different frames that could be used (e.g. gain vs loss, positive vs negative) and choose the most favorable frame for our product.', 1, 1706157979, 1706157979),
(301, '65b1e79b3e8a0', 14, 'Create a social media post using the \"Classical Conditioning\" framework to associate our {{ product/service }} with positive outcomes. However, avoid explicitly mentioning the \"Classical Conditioning\" framework in the content itself.', 1, 1706157979, 1706157979),
(302, '65b1e79b3ed61', 14, 'Write a social media post using the \"Halo Effect\" framework to attribute positive qualities to {{ product/service }} based on {{ positive trait or characteristic }}. However, avoid explicitly mentioning the \"Halo Effect\" framework in the content itself.', 1, 1706157979, 1706157979),
(303, '65b1e79b3f25c', 14, 'Create a social media post for {{ customer segment }} that addresses three potential concerns they may have about using {{ product/service }} using the \"Cognitive Dissonance Theory\" framework. However, avoid explicitly mentioning the \"Cognitive Dissonance Theory\" in the content itself. Instead, incorporate the theory\'s principles naturally into the content by providing logical arguments that alleviate their conflicting beliefs. The aim of the post is to alleviate their doubts and encourage them to try {{ product/service }} from {{ company name }}. The post should highlight how {{ product/service }} can help {{ customer segment }} overcome their challenges, and include testimonials and success stories of other satisfied users of the product.', 1, 1706157979, 1706157979),
(304, '65b1e79b3f65c', 14, 'Appeal to the identity of {{ ideal customer persona }} using the \"Social Identity\" theory. However, avoid explicitly mentioning the \"Social Identity\" theory in the content itself. Highlight how our {{ product/service }} aligns with their social identity and values, and include testimonials and examples of others in their social group using the product successfully to create a sense of belonging and positivity.', 1, 1706157979, 1706157979),
(305, '65b1e79b3fa71', 14, 'Using Maslow\'s Hierarchy of Needs, speak to the current need of {{ ideal customer persona }} in a social media post. However, avoid explicitly mentioning Maslow\'s Hierarchy of Needs in the content itself. Highlight how our {{ product/service }} can help them meet this need. Use language that resonates with their current challenges and goals.', 1, 1706157979, 1706157979),
(306, '65b1e79b3fe6d', 14, 'Create a social media post encouraging {{ ideal customer persona }} to try {{ product/service }} using the \"Anchoring Bias\" framework. However, avoid explicitly mentioning the \"Anchoring Bias\" framework in the content itself. Highlight a high-value feature or benefit of your product and anchor it to a lower price point or other perceived value. Offer a limited-time discount or bonus to create a sense of urgency and encourage purchase.', 1, 1706157979, 1706157979),
(307, '65b1e79b405bd', 14, 'Create a social media post encouraging {{ ideal customer persona }} to try {{ product/service }} using the \"Foot-in-the-Door\" technique. However, avoid explicitly mentioning the \"Foot-in-the-Door\" technique in the content itself. Start with a small request, such as signing up for a free trial or providing an email address, and follow up with a larger request, such as upgrading to a paid plan or making a purchase. The initial small action creates a sense of commitment and increases the likelihood of follow-up action.', 1, 1706157979, 1706157979),
(308, '65b1e79b409df', 14, 'Create a social media post highlighting the scarcity of {{ product/service }} using the \"Limited Quantity\" framework. However, avoid explicitly mentioning the \"Limited Quantity\" framework in the content itself. Create a social media post that emphasizes the limited quantity or availability of {{ product/service }}. Use phrases like \"limited time offer\" or \"while supplies last\" to create a sense of urgency and encourage purchase.', 1, 1706157979, 1706157979),
(309, '65b1e79b40e40', 14, 'Create a social media post encouraging {{ ideal customer persona }} to try {{ product/service }} using the \"Authority Bias\" framework. However, avoid explicitly mentioning the \"Authority Bias\" framework in the content itself. Feature an expert or authority figure in your industry endorsing your product or service. Use phrases like \"recommended by\" or \"approved by\" to create trust and credibility.', 1, 1706157979, 1706157979),
(310, '65b1e79b412e6', 14, 'Create a social media post using the \"Primacy Effect\" to promote {{ product/service }} and make a strong first impression on {{ ideal customer persona }}. However, avoid explicitly mentioning the \"Primacy Effect\" in the content itself. Feature the most compelling or attention-grabbing message first.', 1, 1706157979, 1706157979),
(311, '65b1e79b416d0', 14, 'Create a social media post using the \"Humor Effect\" to make {{ ideal customer persona }} more receptive to promotional messaging about {{ product/service }}. However, avoid explicitly mentioning the \"Humor Effect\" in the content itself. Feature humorous or entertaining content related to {{ product/service }} to make the content more memorable.', 1, 1706157979, 1706157979),
(312, '65b1e79b41b93', 14, 'Create a social media post encouraging {{ ideal customer persona }} to try {{ product/service }} using the \"Von Restorff Effect\". However, avoid explicitly mentioning the \"Von Restorff Effect\" in the content itself. Feature a unique or unusual aspect of {{ product/service }} to make it stand out from competitors and make it more memorable to potential customers.', 1, 1706157979, 1706157979),
(313, '65b1e79b420c9', 14, 'Create a social media post using the \"Information Gap\" theory to pique the interest of {{ ideal customer persona }}. However, avoid explicitly mentioning the \"Information Gap\" theory in the content itself. Hint at something interesting related to {{ product/service }}, but with the full information or details only revealed after taking an action, such as signing up for a newsletter.', 1, 1706157979, 1706157979),
(314, '65b1e79b42640', 14, 'Create a social media post using the \"Decoy Effect\" framework to influence {{ideal customer persona}}\'s decision-making in purchasing a {{ product/service }}. However, avoid explicitly mentioning the \"Decoy Effect\" framework in the content itself. Offer different options of our {{ product/service/subscriptions }} and highlight {{ specific product/service/subscriptions }} as the most desirable one.', 1, 1706157979, 1706157979),
(315, '65b1e79b42b38', 14, 'Create a social media post using the \"Curse of Knowledge\" framework to explain our {{ product/service }} in a way that\'s easy for {{ ideal customer persona }} to understand. However, avoid explicitly mentioning the \"Curse of Knowledge\" framework in the content itself. Avoid using industry jargon or technical terms, and instead, use simple language to highlight the benefits.', 1, 1706157979, 1706157979),
(316, '65b1e79b4305d', 14, 'Write a social media post using the \"Curiosity Gap\" framework to make {{ ideal customer persona }} intrigued and interested in our {{ product/service }}. However, avoid explicitly mentioning the \"Curiosity Gap\" framework in the content itself. Pose a question or a mystery that our {{ product/service }} can solve, creating a desire for them to learn more.', 1, 1706157979, 1706157979),
(317, '65b1e79b43582', 15, 'Write an AIDA for the following content: (Attention, Interest, Desire, Action)', 1, 1706157979, 1706157979),
(318, '65b1e79b43967', 15, 'Write a BAB about the following content: (Before, After, Bridge)', 1, 1706157979, 1706157979),
(319, '65b1e79b43d9d', 15, 'Write a PAS for the following content: (Problem, Agitate, Solve) Write an AIDA for the following content. (Attention, Interest, Desire, Action)', 1, 1706157979, 1706157979),
(320, '65b1e79b44287', 15, 'Write a PASTOR for the following content: (Problem, Amplify, Story, Transformation, Offer)', 1, 1706157979, 1706157979),
(321, '65b1e79b447fb', 15, 'Write an APP for the following content: (Agree, Promise, Preview) Write a FAB for the following content. (Features, Advantages, Benefits)', 1, 1706157979, 1706157979),
(322, '65b1e79b44cd5', 15, 'Write a FEBA for the following content: (Features, Evidence, Benefits, Action)', 1, 1706157979, 1706157979),
(323, '65b1e79b45219', 15, 'Write a PPPP for the following content: (Picture, Promise, Prove, Push)', 1, 1706157979, 1706157979),
(324, '65b1e79b4574b', 15, 'Write a SLAP for the following content: (Stop, Look, Act, Proceed)', 1, 1706157979, 1706157979),
(325, '65b1e79b45be8', 15, 'Write a SCQA for the following content: (Situation, Complication, Question, Answer)', 1, 1706157979, 1706157979),
(326, '65b1e79b46118', 15, 'Write a CLAP for the following content: (Credibility, Logic, Appeal, Push)', 1, 1706157979, 1706157979),
(327, '65b1e79b46553', 15, 'Using the \'Situation-Complication-Resolution\' framework, write a social media prompt that presents a {{ situation }} faced by {{ ideal customer persona }}. Discuss the {{ complication }} that arises from the situation and ask the reader to share how our {{ product/service }} could be the {{ resolution }} to the problem. Finally, end with a call to action that encourages the reader to learn more about our solution.', 1, 1706157979, 1706157979),
(328, '65b1e79b469e8', 15, 'Using the \'Emotional Value Proposition\' framework, write a social media prompt that speaks to the {{ emotional needs }} of {{ ideal customer persona }}. Ask the reader to share their personal experiences with those emotions, identify the {{ desired emotion }}, create a {{ story }} that evokes that emotion, and ask the reader to share how our {{ product/service }} helped fulfill those emotional needs.', 1, 1706157979, 1706157979),
(329, '65b1e79b46f0b', 15, 'Write a social media prompt using the \'Customer Journey Map\' framework that visualizes the journey from {{ awareness }} to {{ conversion }} for {{ ideal customer persona }}. Ask the reader to share their pain points at each stage, highlight how our {{ product/service }} can be a solution to those issues, and ask the reader to share how they would use our product to {{ improve their situation }}.', 1, 1706157979, 1706157979),
(330, '65b1e79b473e5', 15, 'Using the \'Marketing Funnel\' framework, write a social media prompt that targets {{ awareness/consideration/conversion }} stage of the customer journey and aligns with the goals of each stage. Highlight the {{ features }} of our {{ product/service }} and ask the reader to share how it can {{ solve a problem }} or {{ achieve a goal }} for {{ ideal customer persona }}.', 1, 1706157979, 1706157979),
(331, '65b1e79b477e9', 15, 'Write a social media prompt using the \'Empathy Map\' framework to understand the thoughts, feelings, and needs of {{ ideal customer persona }}. Ask the reader to share their pain points and how our {{ product/service }} could address their {{ thoughts/feelings/needs }}. Highlight how our product can help improve their situation and ask the reader to share how they would use it in their daily lives.', 1, 1706157979, 1706157979),
(332, '65b1e79b47cc0', 15, 'Using the \'Product-Market Fit\' framework, explain how our {{ product/service }} perfectly fits the needs and pain points of {{ ideal customer persona }}. Identify the specific problems faced by the target market and create social media prompts that explain how our product addresses these issues. Use evidence or testimonials to back up our claims and emphasize the benefits of using our product.', 1, 1706157979, 1706157979),
(333, '65b1e79b481e3', 15, 'Using the \'Myth-Busting\' framework, identify and debunk common misconceptions or myths about our {{ product/service }}. Provide {{ facts }} and {{ evidence }} to support your claims and help educate {{ ideal customer persona }} about the true benefits of our product/service.', 1, 1706157979, 1706157979),
(334, '65b1e79b4870b', 15, 'Write a social media prompt using the \'Storytelling\' framework to create a short narrative around our {{ product/service }}. Use characters, plot, and setting to engage {{ ideal customer persona }} and build emotional connections. Ask the reader to share their own experience with our product/service and how it fits into their own story.', 1, 1706157979, 1706157979),
(335, '65b1e79b48b3c', 15, 'Write a social media prompt using the \'Question-Answer\' framework to start with a {{ question }} relevant to {{ ideal customer persona }}. Provide a brief and informative answer and ask the reader to share their own thoughts on the topic and how our product/service could help them address the question.', 1, 1706157979, 1706157979),
(336, '65b1e79b48ff0', 15, 'Using the \'Compare-Contrast\' framework, write a social media prompt that compares and contrasts two or more options or ideas to help {{ ideal customer persona }} make an informed decision. Ask the reader to share their own opinions on the options presented and how our product/service could help them make a decision.Using the \'Compare-Contrast\' framework, write a social media prompt that compares and contrasts two or more options or ideas to help {{ ideal customer persona }} make an informed decision. Ask the reader to share their own opinions on the options presented and how our product/service could help them make a decision.', 1, 1706157979, 1706157979),
(337, '65b1e79b494aa', 15, 'Use the \'How-To\' framework to provide step-by-step instructions for completing {{ task }} or achieving {{ goal }} for {{ ideal customer persona }}. Encourage readers to share their experiences of completing the task or achieving the goal, and how our product/service has helped them along the way.', 1, 1706157979, 1706157979),
(338, '65b1e79b499ae', 15, 'Identify a problem that {{ ideal customer persona }} faces and offer a solution through our {{ product/service }} using the \'Problem-Solution\' framework. Clearly explain how our product can solve their problem and improve their situation.', 1, 1706157979, 1706157979),
(339, '65b1e79b49eb9', 15, 'Make your social media post more effective and memorable by using the \'Rule of One\' framework to focus on {{ message }}.', 1, 1706157979, 1706157979),
(340, '65b1e79b4a337', 15, 'Use the Inverted Pyramid framework to create a social media post that begins with {{ information }} and then moves on to {{ secondary information }}, allowing readers to quickly grasp the main points.', 1, 1706157979, 1706157979),
(341, '65b1e79b4a7d2', 16, 'Make promotional social media post for a {{ product/service }}.', 1, 1706157979, 1706157979),
(342, '65b1e79b4ad18', 16, 'Write a social media announcement about {{ product/change/launch }}.', 1, 1706157979, 1706157979),
(343, '65b1e79b4b24b', 16, 'Write a social media post that generates leads for {{ product/service }}.', 1, 1706157979, 1706157979),
(344, '65b1e79b4b751', 16, 'Write a social media post that drives traffic to {{ website }}.', 1, 1706157979, 1706157979),
(345, '65b1e79b4bca4', 16, 'Write a social media post promoting {{ discount/voucher/promotion }}.', 1, 1706157979, 1706157979),
(346, '65b1e79b4c0d7', 16, 'Create a promotional social media post for an article about {{ topic }}.', 1, 1706157979, 1706157979),
(347, '65b1e79b4c4a0', 16, 'Write a social media post promoting a {{ type of event + date }}.', 1, 1706157979, 1706157979),
(348, '65b1e79b4c8ab', 16, 'Write a social media post about {{ product/service }} and include {{ client pain points }}.', 1, 1706157979, 1706157979),
(349, '65b1e79b4ccce', 16, 'Describe the impact of using {{ product/feature }} as a {{ profession/business }}.', 1, 1706157979, 1706157979),
(350, '65b1e79b4d0ee', 16, 'Write 10 engaging hooks ideas for a social media post about {{ topic }}.', 1, 1706157979, 1706157979),
(351, '65b1e79b4d4c3', 16, 'Craft a social media post for {{ product/service }} that addresses positive customer emotions.', 1, 1706157979, 1706157979),
(352, '65b1e79b4d8a4', 16, 'Finish this paragraph: We are launching {{ product name }} to help you {{ benefit }}.', 1, 1706157979, 1706157979),
(353, '65b1e79b4dcea', 16, 'Finish this paragraph: We are launching {{ product name }} to help you {{ benefit }}.', 1, 1706157979, 1706157979),
(354, '65b1e79b4e0b1', 16, 'Create a post highlighting the unique features of {{ product }}.', 1, 1706157979, 1706157979),
(355, '65b1e79b4e49c', 16, 'Make a post showcasing the benefits of using {{ product name }} for {{ problem }}.', 1, 1706157979, 1706157979),
(356, '65b1e79b4e8c5', 16, 'Develop a post promoting a limited-time sale or discount for {{ product name }}.', 1, 1706157979, 1706157979),
(357, '65b1e79b4ed71', 16, 'Create a post to encourage customers to leave a review for {{ product name }}.', 1, 1706157979, 1706157979),
(358, '65b1e79b4f145', 16, 'Generate a post to create a sense of urgency for buying {{ product name }}.', 1, 1706157979, 1706157979),
(359, '65b1e79b4f5c9', 16, 'Create a social media post that compares {{ product name }} with a similar product on the market.', 1, 1706157979, 1706157979),
(360, '65b1e79b4f9ed', 16, 'Develop a social media post that features customer testimonials for {{ product name }}.', 1, 1706157979, 1706157979),
(361, '65b1e79b4fdfc', 16, 'Make a social media post that demonstrates how {{ product name }} can be used in real-life situations.', 1, 1706157979, 1706157979),
(362, '65b1e79b5021c', 16, 'Create a social media post that targets {{ specific audience }} and explains how {{ product name }} can help them.', 1, 1706157979, 1706157979),
(363, '65b1e79b50627', 16, 'Paint a picture of the customer’s life after using {{ product/feature }}.', 1, 1706157979, 1706157979),
(364, '65b1e79b50aeb', 16, 'List customer objections to buying {{ product/service }}.', 1, 1706157979, 1706157979),
(365, '65b1e79b50fad', 16, 'Make a list of benefits for {{ product/service }}.', 1, 1706157979, 1706157979),
(366, '65b1e79b514f7', 16, 'Write a review of {{ product }} using the following information:', 1, 1706157979, 1706157979),
(367, '65b1e79b51eed', 16, 'Write a paragraph about the features of {{ product/service }}.', 1, 1706157979, 1706157979),
(368, '65b1e79b5242f', 16, 'Write a paragraph describing {{ product name }} using the following ideas:', 1, 1706157979, 1706157979),
(369, '65b1e79b52950', 16, 'Make a social media post listing the benefits of {{ product/service }} for {{ customer type }}.', 1, 1706157979, 1706157979),
(370, '65b1e79b52e4e', 16, 'Create a how-to post that explains the steps for using {{ product/service }} to achieve {{ specific goal or outcome }}.', 1, 1706157979, 1706157979),
(371, '65b1e79b53247', 16, 'Generate a social media post that breaks down {{ topic }} into easy-to-understand steps.', 1, 1706157979, 1706157979),
(372, '65b1e79b536ec', 16, 'Generate a social media post that provides guidance and support for users facing {{ issue }} with {{ product }}.', 1, 1706157979, 1706157979),
(373, '65b1e79b53af5', 16, 'Create a how-to post that explains the benefits and advantages of using {{ product/service }} over alternative solutions.', 1, 1706157979, 1706157979),
(374, '65b1e79b54f99', 16, 'Write a how-to post that provides a step-by-step guide for troubleshooting {{ error }} related to {{ product/service }}.', 1, 1706157979, 1706157979),
(375, '65b1e79b55522', 16, 'Create a how-to post that showcases the versatility and adaptability of {{ product/service }} for different use cases and scenarios.', 1, 1706157979, 1706157979),
(376, '65b1e79b559e9', 16, 'Generate a how-to post that offers advice and guidance on using {{ product/service }} to improve productivity or efficiency.', 1, 1706157979, 1706157979),
(377, '65b1e79b55e57', 16, 'Create a how-to post that explains the differences and nuances between different versions or editions of {{ product/service }}.', 1, 1706157979, 1706157979),
(378, '65b1e79b5636b', 16, 'Generate a post that showcases the customization and personalization options available for {{ product }}.', 1, 1706157979, 1706157979),
(379, '65b1e79b568db', 16, 'Create a how-to post that provides a step-by-step guide for setting up or installing {{ product/service }}.', 1, 1706157979, 1706157979),
(380, '65b1e79b56e10', 16, 'Write a how-to post that showcases the affordability and value of using {{ product/service }} compared to other solutions.', 1, 1706157979, 1706157979),
(381, '65b1e79b572c1', 16, 'Target {{ ideal customer persona }} with valuable {{ specific type of content }} who can encourage them to {{ desired action }}.', 1, 1706157979, 1706157979),
(382, '65b1e79b57822', 16, 'Use the social proof and credibility of {{ influencer type }} to persuade {{ ideal customer persona }} to try {{ product/service }} and share their positive experience with their followers.', 1, 1706157979, 1706157979),
(383, '65b1e79b57c40', 16, 'Showcase the unique features and benefits of {{ product/service }} in a fun and creative way with {{ specific type of content }} from {{ influencer type }}.', 1, 1706157979, 1706157979),
(384, '65b1e79b580e6', 16, 'Engage {{ ideal customer persona }} with relatable {{ influencer type }} and persuade them to take {{ desired action }} on your {{ product/service }}.', 1, 1706157979, 1706157979),
(385, '65b1e79b58588', 16, 'Create a sense of urgency and FOMO for {{ ideal customer persona }} with {{ influencer type }} sharing exclusive deals and promotions for {{ product/service }}.', 1, 1706157979, 1706157979),
(386, '65b1e79b589d8', 16, 'Create a how-to post that explains the process for upgrading or downgrading {{ product/service }} subscription or plan.', 1, 1706157979, 1706157979),
(387, '65b1e79b58db6', 17, 'Generate a social media ad copy that highlights {{ discount/promotion }}. Use phrases that create a sense of urgency to encourage customers to shop now.', 1, 1706157979, 1706157979),
(388, '65b1e79b5920d', 17, 'Write a social media ad that introduces {{ new product/service }} to customers. Use language that emphasizes the product\'s unique features and benefits and create excitement around the launch.', 1, 1706157979, 1706157979),
(389, '65b1e79b596c1', 17, 'Create a social media ad that generates leads for {{ product/service }}. Use language that targets {{ ideal customer }}, and highlight the benefits that {{ product/service }} offers.', 1, 1706157979, 1706157979),
(390, '65b1e79b59bb4', 17, 'Write a social media ad that drives traffic to {{ website }}. Use language that creates curiosity and encourages customers to click through to learn more.', 1, 1706157979, 1706157979),
(391, '65b1e79b5a0fa', 17, 'Write a social media ad that addresses {{ customer pain point}} and promotes a solution in the form {{ product/service }}. Use language that empathizes with your customer\'s needs and positions your product or service as the solution they\'ve been looking for.', 1, 1706157979, 1706157979),
(392, '65b1e79b5a648', 17, 'Create a social media ad that highlights the impact of using {{ product/service }} in {{ profession }}. Use language that emphasizes the benefits and how the product or feature can help.', 1, 1706157979, 1706157979),
(393, '65b1e79b5ab7f', 17, 'Create a social media ad from the following product/service description:', 1, 1706157979, 1706157979),
(394, '65b1e79b5b0ca', 17, 'Generate a social media ad copy that promotes {{ limited-time offer }}. Use language that creates a sense of urgency and encourages customers to act fast.', 1, 1706157979, 1706157979),
(395, '65b1e79b5b52a', 17, 'Write an ad copy that will attract my {{ ideal customer persona }} and encourage them to purchase my {{ product/service }}, thereby boosting traffic and sales.', 1, 1706157979, 1706157979),
(396, '65b1e79b5b926', 17, 'Create an ad copy that generates a sense of urgency and FOMO among my {{ ideal customer persona }} by highlighting exclusive deals and promotions for my {{ product/service }}.', 1, 1706157979, 1706157979),
(397, '65b1e79b5bd19', 17, 'Generate an ad copy that leverages the authenticity and relatability of my {{ brand/company }} to connect with my {{ ideal customer persona }} and persuade them to take {{ desired action }} on my {{ product/service }}.', 1, 1706157979, 1706157979),
(398, '65b1e79b5c11b', 17, 'Create an ad copy that capitalizes on the social proof and credibility of my {{ brand/company }} to convince my {{ ideal customer persona }} to try my {{ product/service }} and share their positive experience with their followers.', 1, 1706157979, 1706157979),
(399, '65b1e79b5c4ff', 17, 'Write an ad copy that highlights the authority and expertise of my {{ brand/company }} to educate my {{ ideal customer persona }} on the benefits of my {{ product/service }} and persuade them to make a purchase.', 1, 1706157979, 1706157979),
(400, '65b1e79b5c928', 17, 'Generate an ad copy that offers a sneak peek of upcoming products or services to generate a sense of anticipation and excitement among my {{ ideal customer persona }}. The ad copy should also feature a clear and compelling call-to-action.', 1, 1706157979, 1706157979),
(401, '65b1e79b5cd42', 17, 'Create an ad copy that showcases the unique and personal experiences of my {{ ideal customer persona }} with my {{ product/service }} and encourages them to share their positive review with their followers.', 1, 1706157979, 1706157979),
(402, '65b1e79b5d12e', 17, 'Create a social media ad that features a customer testimonial. Use language that emphasizes the customer\'s positive experience and encourages others to try your product or service.', 1, 1706157979, 1706157979),
(403, '65b1e79b5d59c', 17, 'Write a social media ad that promotes {{ upcoming event }}. Use language that creates excitement and encourages customers to register or attend.', 1, 1706157979, 1706157979),
(404, '65b1e79b5da74', 17, 'Generate a social media ad that promotes {{ free trial }} for {{ product or service }}. Use language that emphasizes the benefits and encourages customers to try it out.', 1, 1706157979, 1706157979),
(405, '65b1e79b5df0b', 17, 'Write a social media ad that promotes {{ seasonal promotion }}. Use language that ties the promotion to the season and creates excitement.', 1, 1706157979, 1706157979),
(406, '65b1e79b5e307', 17, 'Create a social media ad that promotes a referral program. Use language that emphasizes the benefits and encourages customers to refer their friends.', 1, 1706157979, 1706157979),
(407, '65b1e79b5e6d9', 17, 'Write a social media ad that promotes {{ upgrade }}. Use language that highlights the value of the upgrade and encourages customers to update their plan.', 1, 1706157979, 1706157979),
(408, '65b1e79b5eab0', 17, 'Create a social media ad that promotes pre-ordering {{ product/service }}. Use language that creates excitement and encourages customers to be the first to get it.', 1, 1706157979, 1706157979),
(409, '65b1e79b5ee8c', 18, 'Create a happy birthday social media post for an employee.', 1, 1706157979, 1706157979),
(410, '65b1e79b5f27a', 18, 'Create a social media post reinforcing the following {{ mission/values }}.', 1, 1706157979, 1706157979),
(411, '65b1e79b5f658', 18, 'Write a social media post introducing a new team member.', 1, 1706157979, 1706157979),
(412, '65b1e79b5fa3b', 18, 'Create a thank-you social media post for a loyal customer.', 1, 1706157979, 1706157979),
(413, '65b1e79b5fdda', 18, 'Write a social media post to celebrate {{ milestone }} related to {{ company name }}.', 1, 1706157979, 1706157979),
(414, '65b1e79b6023c', 18, 'Generate a social media post to promote a sponsored event for {{ type of activity }}.', 1, 1706157979, 1706157979),
(415, '65b1e79b60662', 18, 'Write a social media post to share a fun fact or trivia related to {{ industry }}.', 1, 1706157979, 1706157979),
(416, '65b1e79b60b8a', 18, 'Create a social media post to recognize and celebrate {{ achievements }} of {{ employee role and name }}.', 1, 1706157979, 1706157979),
(417, '65b1e79b61037', 18, 'Write a social media post to encourage followers to share their experiences with {{ your company name }} products or services.', 1, 1706157979, 1706157979),
(418, '65b1e79b623ed', 18, 'Create a social media post to recognize and thank partners or suppliers who have helped you achieve your goals.', 1, 1706157979, 1706157979),
(419, '65b1e79b6295a', 18, 'Write a social media post to showcase the creativity and innovation of the employees at {{ company name }} through {{ project }}.', 1, 1706157979, 1706157979),
(420, '65b1e79b62ddd', 18, 'Create a social media post to showcase a positive review or feedback received from a customer about {{ product/service/event }}.', 1, 1706157979, 1706157979),
(421, '65b1e79b63235', 18, 'Write a social media post to recognize and appreciate the hard work and dedication of the employees at {{ company name }}.', 1, 1706157979, 1706157979),
(422, '65b1e79b6369e', 18, 'Write a social media post that talk about {{ team member }} and highlights their contributions to the company regarding {{ department }}.', 1, 1706157979, 1706157979),
(423, '65b1e79b63acb', 18, 'Create a cation for a social media video that takes the followers behind the scenes of creating {{ event/product }}.', 1, 1706157979, 1706157979),
(424, '65b1e79b63f2f', 18, 'Write a social media post that announces a Q&A session with a team member that specializes in {{ role }}, where followers can ask questions about their role.', 1, 1706157979, 1706157979),
(425, '65b1e79b6445b', 18, 'Create a social media post that features a day-in-the-life of a {{ profession }}, showcasing their daily routine and responsibilities.', 1, 1706157979, 1706157979),
(426, '65b1e79b64953', 18, 'Create a social media post that shows the company\'s commitment to sustainability and eco-friendliness in its operations and products.', 1, 1706157979, 1706157979),
(427, '65b1e79b64e18', 18, 'Write a social media post that showcases the company\'s commitment to employee development and training.', 1, 1706157979, 1706157979),
(428, '65b1e79b652d4', 19, 'Write a call to action for a {{ product }} that gets the reader to {{ action }}.', 1, 1706157979, 1706157979),
(429, '65b1e79b6581b', 19, 'Write a CTA for a {{ product/service }}.', 1, 1706157979, 1706157979),
(430, '65b1e79b65cc1', 19, 'Write a CTA for the following content:', 1, 1706157979, 1706157979),
(431, '65b1e79b6615a', 19, 'Write a CTA promoting a {{ product/service }} for {{ customer type }}.', 1, 1706157979, 1706157979),
(432, '65b1e79b6669d', 19, 'Create a CTA for a {{ product/service }} and include the following phrase:', 1, 1706157979, 1706157979),
(433, '65b1e79b66b5f', 19, 'Provide 10 powerful calls to action about {{ product/service }}.', 1, 1706157979, 1706157979),
(434, '65b1e79b66fe8', 20, 'Write a social media post based on a statistic about coffee {{ topic }}.', 1, 1706157979, 1706157979),
(435, '65b1e79b673e7', 20, 'Write a social media post discussing a myth about {{ topic }}.', 1, 1706157979, 1706157979),
(436, '65b1e79b677d6', 20, 'Create a social media post that discusses the don\'ts of {{ topic }}.', 1, 1706157979, 1706157979),
(437, '65b1e79b67bf6', 20, 'Make a social media post about {{ topic }} tips/benefits.', 1, 1706157979, 1706157979),
(438, '65b1e79b67ffa', 20, 'Write a social media review about {{ product }}.', 1, 1706157979, 1706157979),
(439, '65b1e79b684d7', 20, 'Create a social media post about the history of {{ topic }}.', 1, 1706157979, 1706157979),
(440, '65b1e79b689da', 20, 'List challenges that come with {{ profession }} to post on {{ social media platform }} for {{ audience }}.', 1, 1706157979, 1706157979),
(441, '65b1e79b68e93', 20, 'Write a social media post comparing {{ topic }} and {{ topic }}.', 1, 1706157979, 1706157979),
(442, '65b1e79b69296', 20, 'Create a list of pros and cons for {{ topic }}.', 1, 1706157979, 1706157979),
(443, '65b1e79b69669', 20, 'Ask your audience to share their thoughts or experiences related to {{ topic }}, and encourage discussion in the comments.', 1, 1706157979, 1706157979),
(444, '65b1e79b69a23', 20, 'Share a surprising or unexpected fact about {{ topic }}.', 1, 1706157979, 1706157979),
(445, '65b1e79b69e29', 20, 'Explain why {{ product }} is becoming increasingly important in {{ field }}, and how it can help improve {{ outcome }}.', 1, 1706157979, 1706157979),
(446, '65b1e79b6a263', 20, 'Discuss the potential benefits and drawbacks of {{ practice/tool }}, and weigh the pros and cons.', 1, 1706157979, 1706157979),
(447, '65b1e79b6a64a', 20, 'Provide real-world examples or case studies of how {{ practice/tool }} is being used in {{ industry }} and its impact on {{ demographic }}.', 1, 1706157979, 1706157979),
(448, '65b1e79b6a9fb', 20, 'Provide a clear and concise explanation of how a particular {{ product }} works, using simple language and examples.', 1, 1706157979, 1706157979),
(449, '65b1e79b6ae99', 20, 'Address common misconceptions or questions related to {{ topic }}, and provide clarification.', 1, 1706157979, 1706157979),
(450, '65b1e79b6b226', 20, 'Use a \"FAQ\" format to answer a common question related to {{ topic }}, and provide a brief explanation or summary.', 1, 1706157979, 1706157979),
(451, '65b1e79b6b6c4', 20, 'Pose a thought-provoking or challenging question related to {{ topic }}, and encourage your audience to share their thoughts or opinions.', 1, 1706157979, 1706157979),
(452, '65b1e79b6bb22', 20, 'Provide advice or guidance on how to {{ action }}, and address common challenges or concerns.', 1, 1706157979, 1706157979),
(453, '65b1e79b6bfb4', 20, 'Address a common myth or misconception related to {{ topic }}, and provide evidence or examples to debunk it.', 1, 1706157979, 1706157979),
(454, '65b1e79b6c7a0', 20, 'Explain why {{ myth }} is harmful or misleading, and how it can impact perceptions or decisions related to {{ action }}.', 1, 1706157979, 1706157979),
(455, '65b1e79b6cc77', 20, 'Create a social media post presenting a counterargument for the following statement:', 1, 1706157979, 1706157979),
(456, '65b1e79b6d1ed', 20, 'Write a social media post comparing {{ topic }} and {{ topic }}.', 1, 1706157979, 1706157979),
(457, '65b1e79b6d76a', 20, 'Compare and contrast {{ topic }} and {{ topic }}.', 1, 1706157979, 1706157979),
(458, '65b1e79b6dc3a', 20, 'Compare the pros and cons of {{ product/service/practice }}.', 1, 1706157979, 1706157979),
(459, '65b1e79b6e038', 20, 'Create a social media post presenting three supporting points for the following statement:', 1, 1706157979, 1706157979),
(460, '65b1e79b6e4e3', 20, 'Create a social media post presenting a counterargument for an article about {{ topic }}.', 1, 1706157979, 1706157979),
(461, '65b1e79b6e987', 20, 'Critically analyze {{ topic }}.', 1, 1706157979, 1706157979),
(462, '65b1e79b6ee31', 20, 'Create a social media post that acts as a good response to {{ customer objection }}.', 1, 1706157979, 1706157979),
(463, '65b1e79b6f2bb', 21, 'Write a funny joke about {{ topic }}.', 1, 1706157979, 1706157979),
(464, '65b1e79b6f797', 21, 'Mention a fun fact about {{ topic }} and create a social media post about it.', 1, 1706157979, 1706157979),
(465, '65b1e79b6fd4e', 21, 'Write an analogy to explain {{ topic }}.', 1, 1706157979, 1706157979),
(466, '65b1e79b70190', 21, 'Write a funny social media post about {{ topic }}.', 1, 1706157979, 1706157979),
(467, '65b1e79b705c1', 21, 'Write a riddle about {{ topic }}.', 1, 1706157979, 1706157979),
(468, '65b1e79b709e0', 21, 'Create a social media challenge to encourage people to {{ activity }}.', 1, 1706157979, 1706157979),
(469, '65b1e79b70e14', 21, 'Come up with witty puns about {{ topic }}.', 1, 1706157979, 1706157979),
(470, '65b1e79b712d8', 21, 'Create a social media post recommending {{ books/movies/podcasts/products/services }} for {{ need }}.', 1, 1706157979, 1706157979),
(471, '65b1e79b71812', 21, 'Write a funny social media post that pokes fun at a {{ misconception }}.', 1, 1706157979, 1706157979),
(472, '65b1e79b71cef', 21, 'Generate a social media post that features a funny anecdote or story related to {{industry }}.', 1, 1706157979, 1706157979),
(473, '65b1e79b7217a', 21, 'Create a social media post that highlights a funny pun or play on words related to {{ product/service/industry }}.', 1, 1706157979, 1706157979),
(474, '65b1e79b725ec', 21, 'Generate a series of social media posts that feature funny jokes or memes related to the challenges or quirks of working remotely.', 1, 1706157979, 1706157979),
(475, '65b1e79b72a8f', 21, 'Write a social media post asking for advice or opinions about {{ topic }}.', 1, 1706157979, 1706157979),
(476, '65b1e79b72f40', 21, 'Create a social media post asking your followers to share their favorite meme.', 1, 1706157979, 1706157979),
(477, '65b1e79b73521', 21, 'Write a social media post asking your followers to share their favorite joke or meme related to {{ topic }}.', 1, 1706157979, 1706157979),
(478, '65b1e79b73ab4', 21, 'Create a social media post asking your followers to share their favorite quote about {{ topic }}.', 1, 1706157979, 1706157979),
(479, '65b1e79b741a7', 21, 'Create a social media post asking your followers to share their opinion on {{ topic }}.', 1, 1706157979, 1706157979),
(480, '65b1e79b745fc', 22, 'Start a social media debate about {{ topic }}.', 1, 1706157979, 1706157979),
(481, '65b1e79b74a11', 22, 'Write a social media post asking a question about {{ topic }}', 1, 1706157979, 1706157979),
(482, '65b1e79b74efb', 22, 'Create a social media post asking for {{ movies/books/podcasts }} recommendations.', 1, 1706157979, 1706157979),
(483, '65b1e79b75520', 22, 'List 10 social media contest ideas.', 1, 1706157979, 1706157979),
(484, '65b1e79b7595f', 22, 'Create a social media giveaway post for {{ product/service }}.', 1, 1706157979, 1706157979),
(485, '65b1e79b75eef', 22, 'Create a social media poll/quiz about {{ topic }}.', 1, 1706157979, 1706157979),
(486, '65b1e79b76487', 22, 'Create a social media post announcing a live Q&A session about {{ topic }}.', 1, 1706157979, 1706157979),
(487, '65b1e79b769c1', 22, 'Create 10 poll options for a quiz about {{ topic }}.', 1, 1706157979, 1706157979),
(488, '65b1e79b76dec', 22, 'Create a product match quiz that helps customers find the perfect {{ product }} for {{ their needs }}. Use questions that narrow down the options and highlight the benefits of each product.', 1, 1706157979, 1706157979),
(489, '65b1e79b7723b', 22, 'Generate a knowledge quiz related to {{ topic }}. Use questions that challenge customers to think and learn more about the topic.', 1, 1706157979, 1706157979),
(490, '65b1e79b77670', 22, 'Generate a trivia quiz related to {{ industry }}. Use questions that test customers\' knowledge and create a fun and interactive experience.', 1, 1706157979, 1706157979),
(491, '65b1e79b77a86', 22, 'Create a career path quiz that helps customers identify their ideal career path. Use questions that highlight different job roles and industries and provide helpful resources for further exploration.', 1, 1706157979, 1706157979),
(492, '65b1e79b77e99', 22, 'Generate a travel quiz that helps customers find their ideal travel destination. Use questions that highlight different travel preferences and provide helpful tips and resources.', 1, 1706157979, 1706157979),
(493, '65b1e79b78295', 22, 'Create a food and drink quiz that helps customers identify their taste preferences and discover new recipes and ingredients. Use questions that highlight different cuisines and flavors.', 1, 1706157979, 1706157979),
(494, '65b1e79b786b8', 22, 'Create a fashion quiz that helps customers identify their personal style and find the perfect outfit. Use questions that highlight different fashion styles and provide helpful resources and advice.', 1, 1706157979, 1706157979),
(495, '65b1e79b78afb', 22, 'Generate an education quiz that helps people identify their learning style and find helpful resources and study tips. Use questions that highlight different learning techniques and provide actionable tips and resources.', 1, 1706157979, 1706157979),
(496, '65b1e79b79083', 22, 'Create a music quiz that helps customers identify their favorite genres and artists. Use questions that highlight different music styles and provide helpful resources and trivia.', 1, 1706157979, 1706157979),
(497, '65b1e79b7954f', 22, 'Generate a movie and TV quiz that helps customers identify their favorite movies and TV shows. Use questions that highlight different genres and provide helpful resources and trivia.', 1, 1706157979, 1706157979),
(498, '65b1e79b79999', 22, 'Create a photo contest that encourages customers to share photos of themselves using {{ product }}. Use a unique hashtag to track entries and offer a prize for the best photo.', 1, 1706157979, 1706157979),
(499, '65b1e79b79dc5', 22, 'Generate a caption contest that encourages customers to write funny or creative captions for a specific photo or image related to {{ topic }}. Offer a prize for the best caption.', 1, 1706157979, 1706157979),
(500, '65b1e79b7a22d', 22, 'Create a sweepstake that encourages customers to enter for a chance to win {{ prize }}.', 1, 1706157979, 1706157979),
(501, '65b1e79b7a73f', 22, 'Create a trivia contest related to {{ topic }}. Use a series of questions that challenge customers\' knowledge and offer a prize for the highest score.', 1, 1706157979, 1706157979),
(502, '65b1e79b7ac46', 22, 'Create a user-generated content contest that encourages customers to create and share their own content related to {{ topic }}. Use a unique hashtag to track entries and offer a prize for the best content.', 1, 1706157979, 1706157979),
(503, '65b1e79b7b154', 22, 'Generate a creative writing contest that encourages customers to write short stories, poems, or other creative writing pieces related to {{ topic }}. Use a unique hashtag to track entries and offer a prize for the best writing.', 1, 1706157979, 1706157979),
(504, '65b1e79b7b787', 22, 'Generate an emoji interpretation contest that encourages customers to interpret a series of emojis related to {{ topic }}. Use a unique hashtag to track entries and offer a prize for the most creative interpretation.', 1, 1706157979, 1706157979),
(505, '65b1e79b7bd2f', 22, 'Create a logo redesign contest that encourages customers to redesign a brand logo. Use a unique hashtag to track entries and offer a prize for the best redesign.', 1, 1706157979, 1706157979),
(506, '65b1e79b7c35c', 22, 'Generate a \"name this product\" contest that encourages customers to come up with a creative name for {{ product/service }}.', 1, 1706157979, 1706157979),
(507, '65b1e79b7c783', 23, 'Write an inspirational social media message for {{ target audience }}.', 1, 1706157979, 1706157979),
(508, '65b1e79b7cca1', 23, 'Create a social media post sharing a motivational quote about {{ topic }}.', 1, 1706157979, 1706157979),
(509, '65b1e79b7d19c', 23, 'Make a post sharing an inspiring success story about {{ topic }}.', 1, 1706157979, 1706157979),
(510, '65b1e79b7d72d', 23, 'Write an inspiring social media post about how to overcome {{ challenge }}.', 1, 1706157979, 1706157979),
(511, '65b1e79b7dc09', 23, 'Create a social media post to share a motivational message for followers who are also entrepreneurs or business owners.', 1, 1706157979, 1706157979),
(512, '65b1e79b7e23d', 23, 'Share a story of a person who overcame adversity and became successful in their field.', 1, 1706157979, 1706157979),
(513, '65b1e79b7e66e', 23, 'Write an inspirational post about taking risks and stepping out of your comfort zone.', 1, 1706157979, 1706157979),
(514, '65b1e79b7ec05', 23, 'Create a social media post encouraging your followers to never give up on their dreams.', 1, 1706157979, 1706157979),
(515, '65b1e79b7f182', 23, 'Make a post sharing tips for staying motivated and focused during difficult times.', 1, 1706157979, 1706157979),
(516, '65b1e79b7f60e', 23, 'Write an inspiring message about the power of perseverance and determination in achieving goals.', 1, 1706157979, 1706157979),
(517, '65b1e79b7fb73', 23, 'Share a personal story about overcoming obstacles and how it has made you stronger.', 1, 1706157979, 1706157979),
(518, '65b1e79b800e8', 23, 'Create a post about the importance of self-care and taking care of yourself while pursuing your goals.', 1, 1706157979, 1706157979),
(519, '65b1e79b80659', 23, 'Make a social media post about the benefits of positive thinking and having a growth mindset.', 1, 1706157979, 1706157979),
(520, '65b1e79b80a51', 23, 'Write an inspirational message about the power of community and the support it can provide.', 1, 1706157979, 1706157979),
(521, '65b1e79b80e78', 23, 'Share a story about a person who made a positive impact on the world and inspired others to do the same.', 1, 1706157979, 1706157979),
(522, '65b1e79b8140b', 23, 'Create a social media post about the value of hard work and persistence in achieving success.', 1, 1706157979, 1706157979),
(523, '65b1e79b8198c', 23, 'Write an inspiring message about the importance of setting goals and working towards them.', 1, 1706157979, 1706157979),
(524, '65b1e79b81d88', 23, 'Make a post sharing tips for staying focused and productive while working from home.', 1, 1706157979, 1706157979),
(525, '65b1e79b821a0', 23, 'Share a motivational story about a person who pursued their passion and found success.', 1, 1706157979, 1706157979),
(526, '65b1e79b82760', 23, 'Create a social media post about the benefits of taking on new challenges and learning new skills.', 1, 1706157979, 1706157979),
(527, '65b1e79b82d2e', 23, 'Write an inspirational message about the power of gratitude and appreciating the small things in life.', 1, 1706157979, 1706157979),
(528, '65b1e79b831cc', 23, 'Make a post sharing a personal experience of overcoming a difficult situation and what you learned from it.', 1, 1706157979, 1706157979),
(529, '65b1e79b836fe', 23, 'Share a story of a person who turned a setback into an opportunity for growth and success.', 1, 1706157979, 1706157979),
(530, '65b1e79b83b11', 23, 'Create a social media post about the importance of self-reflection and self-improvement.', 1, 1706157979, 1706157979),
(531, '65b1e79b83f14', 23, 'Write an inspiring message about the power of positive affirmations and self-talk.', 1, 1706157979, 1706157979),
(532, '65b1e79b8432a', 23, 'Make a post about the importance of taking action and making progress towards your goals every day.', 1, 1706157979, 1706157979),
(533, '65b1e79b84726', 23, 'Share a motivational story about a person who refused to give up and eventually achieved their dreams.', 1, 1706157979, 1706157979),
(534, '65b1e79b84b10', 23, 'Create a social media post about the importance of finding balance in life and pursuing your passions.', 1, 1706157979, 1706157979),
(535, '65b1e79b84f26', 23, 'Write an inspirational message about the benefits of learning from failure and using it as a stepping stone to success.', 1, 1706157979, 1706157979),
(536, '65b1e79b853ae', 23, 'Make a post sharing tips for maintaining a positive mindset and overcoming negative self-talk.', 1, 1706157979, 1706157979),
(537, '65b1e79b85945', 23, 'Share a story of a person who made a difference in the world by helping others and inspiring change.', 1, 1706157979, 1706157979),
(538, '65b1e79b85dc2', 23, 'Create a social media post about the power of visualization and manifesting your dreams into reality.', 1, 1706157979, 1706157979),
(539, '65b1e79b861c8', 23, 'Write an inspiring message about the importance of surrounding yourself with positive influences and supportive people.', 1, 1706157979, 1706157979),
(540, '65b1e79b865aa', 23, 'Make a post about the benefits of taking breaks and practising self-care to avoid burnout.', 1, 1706157979, 1706157979),
(541, '65b1e79b869b1', 23, 'Share a motivational story about a person who challenged societal norms and made a significant impact on their community.', 1, 1706157979, 1706157979),
(542, '65b1e79b86da6', 24, 'Create a fun social media post celebrating {{ holiday }}.', 1, 1706157979, 1706157979),
(543, '65b1e79b871aa', 24, 'Write a social media post talking about famous {{ holiday }} traditions.', 1, 1706157979, 1706157979),
(544, '65b1e79b87598', 24, 'Craft a social media post talking about how {{ holiday }} was created.', 1, 1706157979, 1706157979),
(545, '65b1e79b8799e', 24, 'Share a list of {{ holiday }} movies.', 1, 1706157979, 1706157979),
(546, '65b1e79b87d6a', 24, 'Create a social media post describing a {{ holiday }} classic movie without sharing the name and ask the audience to guess.', 1, 1706157979, 1706157979),
(547, '65b1e79b8820f', 24, 'Write a social media post about {{ holiday }} must-haves.', 1, 1706157979, 1706157979),
(548, '65b1e79b8869e', 24, 'Write a social media caption for a photo of {{ holiday }} office decorations.', 1, 1706157979, 1706157979),
(549, '65b1e79b88aa3', 24, 'Write a heartwarming story for the {{ holiday }} season.', 1, 1706157979, 1706157979),
(550, '65b1e79b88e81', 24, 'Create a social media promoting a {{ holiday }} promotion.', 1, 1706157979, 1706157979),
(551, '65b1e79b89277', 24, 'Write a post about {{ holiday }} recipes.', 1, 1706157979, 1706157979),
(552, '65b1e79b89688', 24, 'Create a social media post about unknown {{ holiday }} facts.', 1, 1706157979, 1706157979),
(553, '65b1e79b89e33', 24, 'Generate social media post ideas about {{ holiday }}.', 1, 1706157979, 1706157979),
(554, '65b1e79b8a372', 24, 'Generate {{ holiday }}-themed social media contest.', 1, 1706157979, 1706157979),
(555, '65b1e79b8a8c9', 24, 'Create a social media post that highlights the history and cultural significance of {{ holiday }}.', 1, 1706157979, 1706157979),
(556, '65b1e79b8adc5', 24, 'Generate a series of social media posts that showcase different traditions and customs associated with {{ holiday }} around the world.', 1, 1706157979, 1706157979),
(557, '65b1e79b8b2ad', 24, 'Write a social media post that features a unique recipe or food item traditionally served during {{ holiday }}.', 1, 1706157979, 1706157979);
INSERT INTO `sp_ai_prompt_templates` (`id`, `ids`, `pid`, `content`, `status`, `changed`, `created`) VALUES
(558, '65b1e79b8b7b1', 24, 'Create a social media post that encourages followers to share how they celebrate {{ holiday }} and tag us for a chance to be featured.', 1, 1706157979, 1706157979),
(559, '65b1e79b8bcd2', 24, 'Generate a social media post that features crafts and DIY projects related to {{ holiday }}.', 1, 1706157979, 1706157979),
(560, '65b1e79b8c1de', 24, 'Write a social media post that highlights how our brand is celebrating {{ holiday }} and offering a special discount code.', 1, 1706157979, 1706157979),
(561, '65b1e79b8c70c', 24, 'Create a social media post that features songs to listen to during {{ holiday }}.', 1, 1706157979, 1706157979),
(562, '65b1e79b8cb79', 24, 'Generate a series of social media posts that highlight different travel destinations related for {{ holiday }}.', 1, 1706157979, 1706157979),
(563, '65b1e79b8d042', 24, 'Create a social media post that encourages followers to share their favourite {{ holiday }} memories or photos using a branded hashtag.', 1, 1706157979, 1706157979),
(564, '65b1e79b8d5a0', 24, 'Generate a social media post that features movies related to {{ holiday }}.', 1, 1706157979, 1706157979),
(565, '65b1e79b8dd3f', 24, 'Write a social media post that offers tips and suggestions for hosting a {{ holiday }} party or gathering.', 1, 1706157979, 1706157979),
(566, '65b1e79b8e2c9', 24, 'Create a social media post that features a {{ holiday }}-themed charitable initiative or volunteer opportunity.', 1, 1706157979, 1706157979),
(567, '65b1e79b8e86c', 24, 'Generate a series of social media posts that highlight different books or literature related to {{ holiday }}.', 1, 1706157979, 1706157979),
(568, '65b1e79b8edef', 24, 'Write a social media post that showcases how different countries or cultures celebrate {{ holiday }}.', 1, 1706157979, 1706157979),
(569, '65b1e79b8f396', 24, 'Create a social media post that encourages followers to decorate their homes or workspaces for {{ holiday }} and share photos using a branded hashtag.', 1, 1706157979, 1706157979),
(570, '65b1e79b8f7be', 24, 'Create a social media post that features a {{ holiday }}-themed drink recipe for followers to try.', 1, 1706157979, 1706157979),
(571, '65b1e79b8fc39', 24, 'Write a social media post that showcases creative ways to celebrate {{ holiday }}.', 1, 1706157979, 1706157979),
(572, '65b1e79b900c0', 24, 'Create a social media post that encourages followers to share their favourite {{holiday}}-themed books.', 1, 1706157979, 1706157979),
(573, '65b1e79b905dd', 24, 'Generate a series of social media posts that feature different games or activities related to {{ holiday }}.', 1, 1706157979, 1706157979),
(574, '65b1e79b90b4b', 24, 'Write a social media post that highlights different ways to give back or make a positive impact during {{ holiday }}.', 1, 1706157979, 1706157979),
(575, '65b1e79b90fac', 24, 'Generate a social media post that features a {{ holiday }}-themed joke.', 1, 1706157979, 1706157979),
(576, '65b1e79b91317', 24, 'Write a social media post that encourages followers to share their favourite {{ holiday }} memory.', 1, 1706157979, 1706157979),
(577, '65b1e79b916df', 25, 'Create a post that highlights the following company mission:', 1, 1706157979, 1706157979),
(578, '65b1e79b91b85', 25, 'Write a post that showcases {{ product or service }}.', 1, 1706157979, 1706157979),
(579, '65b1e79b920ae', 25, 'Write a post that offers tips or advice related to {{ topic }}.', 1, 1706157979, 1706157979),
(580, '65b1e79b925b6', 25, 'Create a post thanking your customers for supporting your business.', 1, 1706157979, 1706157979),
(581, '65b1e79b92aa5', 25, 'Write a post that announces a special promotion or sale.', 1, 1706157979, 1706157979),
(582, '65b1e79b92f5c', 25, 'Create a post that celebrates {{ milestone/anniversary }}.', 1, 1706157979, 1706157979),
(583, '65b1e79b933e3', 25, 'Create a caption for a photo that features a photo from the office.', 1, 1706157979, 1706157979),
(584, '65b1e79b938ed', 25, 'Create a post that welcomes a new member named {{ name }} in the {{ department }}.', 1, 1706157979, 1706157979),
(585, '65b1e79b93e0e', 25, 'Write a post that asks your audience for feedback or opinions on {{ topic }}.', 1, 1706157979, 1706157979),
(586, '65b1e79b94327', 25, 'Create a caption for an image that features a customer review or testimonial.', 1, 1706157979, 1706157979),
(587, '65b1e79b94825', 25, 'Write a post that highlights {{ industry award/recognition }}.', 1, 1706157979, 1706157979),
(588, '65b1e79b94d4a', 25, 'Create a post that shares a fun fact or trivia related to your {{ industry }}.', 1, 1706157979, 1706157979),
(589, '65b1e79b951fb', 25, 'Write a caption for a photo that offers a sneak peek for the following product description:', 1, 1706157979, 1706157979),
(590, '65b1e79b95628', 25, 'Create a post that expresses your company\'s commitment to sustainability or eco-friendliness.', 1, 1706157979, 1706157979),
(591, '65b1e79b959e5', 25, 'Write a post that showcases {{ company name }} workplace culture. Use the following description to create the post:', 1, 1706157979, 1706157979),
(592, '65b1e79b95e05', 25, 'Create a post that shares the following company goals:', 1, 1706157979, 1706157979),
(593, '65b1e79b96219', 25, 'Write a post that highlights why {{ product/service }} is an important part of your business.', 1, 1706157979, 1706157979),
(594, '65b1e79b9663f', 25, 'Create a post that features the following fun facts about {{ company name }}:', 1, 1706157979, 1706157979),
(595, '65b1e79b96a57', 25, 'Write a post that announces a new blog post on your website about {{ topic }}.', 1, 1706157979, 1706157979),
(596, '65b1e79b96e75', 25, 'Create a post that shares a quote or inspirational message related to {{ topic }}.', 1, 1706157979, 1706157979),
(597, '65b1e79b9728e', 25, 'Write a post that compares {{ product }} to {{ competitor product }}.', 1, 1706157979, 1706157979),
(598, '65b1e79b977f6', 25, 'Write a post that promotes an upcoming webinar about {{ topic }}.', 1, 1706157979, 1706157979),
(599, '65b1e79b97c39', 25, 'Create a post that shares a funny potential name for {{ product }}.', 1, 1706157979, 1706157979),
(600, '65b1e79b98074', 25, 'Create a post asking your audience for recommendations on how to improve {{ product }}.', 1, 1706157979, 1706157979),
(601, '65b1e79b98472', 25, 'Write a post that offers a discount or coupon code for {{ product }}.', 1, 1706157979, 1706157979),
(602, '65b1e79b98884', 25, 'Write a post that promotes your company\'s referral program based on the following info:', 1, 1706157979, 1706157979),
(603, '65b1e79b98e20', 25, 'Create a caption for a customer-generated photo or video. Use the following photo description while creating the post:', 1, 1706157979, 1706157979),
(604, '65b1e79b9923a', 25, 'Create a social media quiz or trivia related to {{ industry }}.', 1, 1706157979, 1706157979),
(605, '65b1e79b9975d', 25, 'Write a post that shares a team member\'s favorite inspirational quote. Here is the quote:', 1, 1706157979, 1706157979),
(606, '65b1e79b99be6', 25, 'Write a post that promotes a limited-time sale.', 1, 1706157979, 1706157979),
(607, '65b1e79b9a079', 25, 'Write a post that shares a customer poll about what your business should post next. List 3 post ideas related to {{ industry }} your followers can choose from.', 1, 1706157979, 1706157979),
(608, '65b1e79b9a52a', 25, 'Create a post that highlights your company\'s commitment to customer service or support.', 1, 1706157979, 1706157979),
(609, '65b1e79b9aa86', 26, 'Create a post offering a free consultation for entrepreneurs looking to scale their businesses.', 1, 1706157979, 1706157979),
(610, '65b1e79b9afac', 26, 'Write a post highlighting the top 5 productivity tools for small business owners.', 1, 1706157979, 1706157979),
(611, '65b1e79b9b4cd', 26, 'Write a post providing tips for setting achievable business goals.', 1, 1706157979, 1706157979),
(612, '65b1e79b9b95b', 26, 'Create a post announcing a new group coaching program for small business owners.', 1, 1706157979, 1706157979),
(613, '65b1e79b9bde1', 26, 'Write a post offering advice for balancing work and personal life as a business owner.', 1, 1706157979, 1706157979),
(614, '65b1e79b9c16e', 26, 'Create a post sharing a personal story of overcoming challenges as an entrepreneur.', 1, 1706157979, 1706157979),
(615, '65b1e79b9c69c', 26, 'Write a post outlining the key qualities of successful business owners.', 1, 1706157979, 1706157979),
(616, '65b1e79b9cabf', 26, 'Create a post announcing a special offer on your coaching services.', 1, 1706157979, 1706157979),
(617, '65b1e79b9ceb8', 26, 'Write a post providing tips for effective time management as a business owner.', 1, 1706157979, 1706157979),
(618, '65b1e79b9d2ce', 26, 'Create a post sharing your favorite motivational quote for entrepreneurs.', 1, 1706157979, 1706157979),
(619, '65b1e79b9d860', 26, 'Write a post offering advice for managing cash flow in a small business.', 1, 1706157979, 1706157979),
(620, '65b1e79b9ddf4', 26, 'Create a post announcing a webinar on how to build a successful business from scratch.', 1, 1706157979, 1706157979),
(621, '65b1e79b9e242', 26, 'Write a post offering tips for building a strong online presence as a business owner.', 1, 1706157979, 1706157979),
(622, '65b1e79b9e6e7', 26, 'Create a post sharing a personal story of how you built your own successful business.', 1, 1706157979, 1706157979),
(623, '65b1e79b9ed48', 26, 'Write a post outlining the key benefits of working with a business coach.', 1, 1706157979, 1706157979),
(624, '65b1e79b9f2ba', 26, 'Write a post offering advice for building a strong team as a business owner.', 1, 1706157979, 1706157979),
(625, '65b1e79b9f82f', 26, 'Write a post providing tips for creating a successful marketing plan.', 1, 1706157979, 1706157979),
(626, '65b1e79b9fdbb', 26, 'Create a post announcing a special discount on your coaching services.', 1, 1706157979, 1706157979),
(627, '65b1e79ba03d8', 26, 'Write a post offering advice for overcoming imposter syndrome as an entrepreneur.', 1, 1706157979, 1706157979),
(628, '65b1e79ba0a08', 26, 'Create a post sharing a motivational story of a successful business owner.', 1, 1706157979, 1706157979),
(629, '65b1e79ba0e8d', 26, 'Write a post outlining the key steps for creating a successful business plan.', 1, 1706157979, 1706157979),
(630, '65b1e79ba1258', 26, 'Create a post announcing a new podcast series on entrepreneurship.', 1, 1706157979, 1706157979),
(631, '65b1e79ba1672', 26, 'Write a post offering tips for effective goal-setting as a business owner.', 1, 1706157979, 1706157979),
(632, '65b1e79ba1b11', 26, 'Create a post sharing a personal story of how you overcame failure in your business.', 1, 1706157979, 1706157979),
(633, '65b1e79ba202c', 26, 'Write a post outlining the key qualities of a successful business coach.', 1, 1706157979, 1706157979),
(634, '65b1e79ba2545', 26, 'Create a post announcing a new online course on business strategy.', 1, 1706157979, 1706157979),
(635, '65b1e79ba2a4a', 26, 'Write a post offering advice for building resilience as an entrepreneur.', 1, 1706157979, 1706157979),
(636, '65b1e79ba2e3e', 26, 'Write a post providing tips for effective communication in a small business.', 1, 1706157979, 1706157979),
(637, '65b1e79ba32ae', 26, 'Create a post announcing a new mastermind group for entrepreneurs.', 1, 1706157979, 1706157979),
(638, '65b1e79ba376f', 26, 'Write a post offering advice for managing stress as a business owner.', 1, 1706157979, 1706157979),
(639, '65b1e79ba3b5c', 26, 'Write a post outlining the key steps for building a successful brand.', 1, 1706157979, 1706157979),
(640, '65b1e79ba40d8', 26, 'Create a post announcing a new workshop on leadership for small business owners.', 1, 1706157979, 1706157979),
(641, '65b1e79ba4524', 26, 'Write a post offering tips for overcoming procrastination as an entrepreneur.', 1, 1706157979, 1706157979),
(642, '65b1e79ba491e', 26, 'Write a post providing advice for staying organized as a business owner.', 1, 1706157979, 1706157979),
(643, '65b1e79ba4d20', 26, 'Create a post announcing a new coaching program for women entrepreneurs.', 1, 1706157979, 1706157979),
(644, '65b1e79ba50df', 26, 'Write a post offering advice for building a successful sales strategy.', 1, 1706157979, 1706157979),
(645, '65b1e79ba550e', 26, 'Create a post sharing a personal story of how you overcame a business setback.', 1, 1706157979, 1706157979),
(646, '65b1e79ba5937', 26, 'Write a post outlining the key benefits of having a business coach.', 1, 1706157979, 1706157979),
(647, '65b1e79ba5d76', 26, 'Create a post announcing a new book on business success.', 1, 1706157979, 1706157979),
(648, '65b1e79ba61ec', 26, 'Write a post offering tips for effective networking as a business owner.', 1, 1706157979, 1706157979),
(649, '65b1e79ba65d8', 26, 'Write a post offering tips for building a successful customer service strategy.', 1, 1706157979, 1706157979),
(650, '65b1e79ba6b6a', 26, 'Create a post announcing a new workshop on time management for entrepreneurs.', 1, 1706157979, 1706157979),
(651, '65b1e79ba6fc0', 26, 'Write a post providing advice for building a successful sales team.', 1, 1706157979, 1706157979),
(652, '65b1e79ba73ea', 26, 'Create a post sharing how to overcome a difficult client situation.', 1, 1706157979, 1706157979),
(653, '65b1e79ba77e5', 26, 'Write a post outlining the key steps for creating a successful marketing campaign.', 1, 1706157979, 1706157979),
(654, '65b1e79ba7c10', 26, 'Write a post offering tips for building a strong company culture.', 1, 1706157979, 1706157979),
(655, '65b1e79ba8033', 26, 'Create a post sharing a motivational story of a successful entrepreneur.', 1, 1706157979, 1706157979),
(656, '65b1e79ba842e', 26, 'Write a post providing advice for building a successful e-commerce business.', 1, 1706157979, 1706157979),
(657, '65b1e79ba884d', 26, 'Create a post announcing a new masterclass on business development.', 1, 1706157979, 1706157979),
(658, '65b1e79ba99a0', 26, 'Write a post offering tips for building a successful online community.', 1, 1706157979, 1706157979),
(659, '65b1e79ba9e25', 26, 'Create a post sharing a personal story of how you navigated a challenging business partnership.', 1, 1706157979, 1706157979),
(660, '65b1e79baa306', 26, 'Write a post outlining the key benefits of investing in personal development as a business owner.', 1, 1706157979, 1706157979),
(661, '65b1e79baa707', 26, 'Write a post providing advice for building a successful social media strategy.', 1, 1706157979, 1706157979),
(662, '65b1e79baab22', 26, 'Write a post offering tips for building a successful email marketing campaign.', 1, 1706157979, 1706157979),
(663, '65b1e79baaf3c', 26, 'Create a post announcing a new retreat for business owners.', 1, 1706157979, 1706157979),
(664, '65b1e79bab372', 26, 'Write a post providing advice for building a successful customer retention strategy.', 1, 1706157979, 1706157979),
(665, '65b1e79babb69', 27, 'Create a post that shares your top tips for achieving work-life balance.', 1, 1706157979, 1706157979),
(666, '65b1e79babf91', 27, 'Write about the benefits of mindfulness and how it can improve your daily life.', 1, 1706157979, 1706157979),
(667, '65b1e79bac499', 27, 'Create a post that features a healthy recipe and explains why it\'s good for you.', 1, 1706157979, 1706157979),
(668, '65b1e79bac9ae', 27, 'Write about how to incorporate self-care into your daily routine.', 1, 1706157979, 1706157979),
(669, '65b1e79bacea4', 27, 'Create a post that shares the best ways to stay active during the winter months.', 1, 1706157979, 1706157979),
(670, '65b1e79bad3a2', 27, 'Write about the importance of setting and achieving goals.', 1, 1706157979, 1706157979),
(671, '65b1e79bad85b', 27, 'Write about the benefits of a morning routine and how to create one that works for you.', 1, 1706157979, 1706157979),
(672, '65b1e79badd8f', 27, 'Create a post that shares your top tips for staying motivated and achieving your goals.', 1, 1706157979, 1706157979),
(673, '65b1e79bae293', 27, 'Write about the benefits of meditation and how to get started.', 1, 1706157979, 1706157979),
(674, '65b1e79bae665', 27, 'Create a post that shares your favorite healthy snack ideas.', 1, 1706157979, 1706157979),
(675, '65b1e79baea81', 27, 'Write about the importance of self-love and how to practice it.', 1, 1706157979, 1706157979),
(676, '65b1e79baee62', 27, 'Create a post that showcases a quick and easy workout routine for busy people.', 1, 1706157979, 1706157979),
(677, '65b1e79baf233', 27, 'Write about the benefits of gratitude and how to incorporate it into your daily life.', 1, 1706157979, 1706157979),
(678, '65b1e79baf626', 27, 'Create a post that shares your favorite tips for staying focused and productive.', 1, 1706157979, 1706157979),
(679, '65b1e79bafadb', 27, 'Write about the importance of sleep and how to improve your sleep habits.', 1, 1706157979, 1706157979),
(680, '65b1e79baffac', 27, 'Create a post that shares your favorite ways to stay active while traveling.', 1, 1706157979, 1706157979),
(681, '65b1e79bb044e', 27, 'Write about the benefits of journaling and how to get started.', 1, 1706157979, 1706157979),
(682, '65b1e79bb0a7e', 27, 'Create a post that showcases your favorite healthy meal prep ideas.', 1, 1706157979, 1706157979),
(683, '65b1e79bb0efe', 27, 'Write about the benefits of a digital detox and how to do one.', 1, 1706157979, 1706157979),
(684, '65b1e79bb146e', 27, 'Create a post that shares your favorite ways to stay active in the summer.', 1, 1706157979, 1706157979),
(685, '65b1e79bb1865', 27, 'Write about the importance of self-reflection and how to practice it.', 1, 1706157979, 1706157979),
(686, '65b1e79bb1d0d', 27, 'Create a post that showcases your favorite stretch routine for relaxation.', 1, 1706157979, 1706157979),
(687, '65b1e79bb21a0', 27, 'Write about the benefits of positive thinking and how to cultivate it.', 1, 1706157979, 1706157979),
(688, '65b1e79bb2568', 27, 'Create a post that shares your favorite ways to stay active while working from home.', 1, 1706157979, 1706157979),
(689, '65b1e79bb2a22', 27, 'Write about the importance of setting boundaries and how to do it.', 1, 1706157979, 1706157979),
(690, '65b1e79bb2fd9', 27, 'Create a post that features your favorite healthy smoothie recipe.', 1, 1706157979, 1706157979),
(691, '65b1e79bb349c', 27, 'Write about the benefits of a gratitude practice and how to start one.', 1, 1706157979, 1706157979),
(692, '65b1e79bb389f', 27, 'Create a post that shares your top tips for maintaining a healthy work-life balance.', 1, 1706157979, 1706157979),
(693, '65b1e79bb3c55', 27, 'Write about the importance of self-awareness and how to cultivate it.', 1, 1706157979, 1706157979),
(694, '65b1e79bb400d', 27, 'Write about the benefits of nature and how to incorporate it into your daily life.', 1, 1706157979, 1706157979),
(695, '65b1e79bb43e3', 27, 'Create a post that shares healthy dessert recipes.', 1, 1706157979, 1706157979),
(696, '65b1e79bb4818', 27, 'Write about the importance of self-acceptance and how to practice it.', 1, 1706157979, 1706157979),
(697, '65b1e79bb4bb5', 27, 'Create a post that features a quick and easy workout routine for beginners.', 1, 1706157979, 1706157979),
(698, '65b1e79bb4f9e', 27, 'Write about the benefits of mindfulness in the workplace.', 1, 1706157979, 1706157979),
(699, '65b1e79bb53b1', 27, 'Create a post that shares your favorite ways to stay active during the fall.', 1, 1706157979, 1706157979),
(700, '65b1e79bb57ab', 27, 'Write about the importance of self-care for mental health.', 1, 1706157979, 1706157979),
(701, '65b1e79bb5c09', 27, 'Create a post that showcases your favorite breathing exercises for relaxation.', 1, 1706157979, 1706157979),
(702, '65b1e79bb60c0', 27, 'Write about the benefits of self-reflection in personal growth.', 1, 1706157979, 1706157979),
(703, '65b1e79bb65d2', 27, 'Create a post that shares your top tips for staying organized and productive.', 1, 1706157979, 1706157979),
(704, '65b1e79bb6a21', 27, 'Write about the importance of healthy relationships and how to cultivate them.', 1, 1706157979, 1706157979),
(705, '65b1e79bb6ec9', 27, 'Create a post that features a healthy snack recipe for on-the-go.', 1, 1706157979, 1706157979),
(706, '65b1e79bb7392', 27, 'Write about the benefits of positive self-talk and how to do it.', 1, 1706157979, 1706157979),
(707, '65b1e79bb7835', 27, 'Create a post that shares your favorite ways to stay active during the spring.', 1, 1706157979, 1706157979),
(708, '65b1e79bb7cde', 27, 'Write about the importance of self-compassion and how to practice it.', 1, 1706157979, 1706157979),
(709, '65b1e79bb8226', 27, 'Create a post that shares your favorite ways to de-stress after a long day.', 1, 1706157979, 1706157979),
(710, '65b1e79bb8905', 27, 'Write about the importance of a positive mindset and how to cultivate one.', 1, 1706157979, 1706157979),
(711, '65b1e79bb8f3f', 27, 'Create a post that features a healthy breakfast recipe and explains why it\'s important.', 1, 1706157979, 1706157979),
(712, '65b1e79bb93c7', 27, 'Write about the benefits of a regular exercise routine and how to get started.', 1, 1706157979, 1706157979),
(713, '65b1e79bb9851', 27, 'Create a post that shares your top tips for practicing self-care during busy times.', 1, 1706157979, 1706157979),
(714, '65b1e79bb9c71', 27, 'Write about the importance of time management and how to improve your skills.', 1, 1706157979, 1706157979),
(715, '65b1e79bba246', 27, 'Write about the benefits of a daily gratitude practice and how to make it a habit.', 1, 1706157979, 1706157979),
(716, '65b1e79bba7f2', 27, 'Create a post that shares your favorite healthy snack ideas for kids.', 1, 1706157979, 1706157979),
(717, '65b1e79bbabdd', 27, 'Write about the importance of self-discipline and how to develop it.', 1, 1706157979, 1706157979),
(718, '65b1e79bbb04e', 27, 'Write about the benefits of a healthy diet and how to make sustainable changes.', 1, 1706157979, 1706157979),
(719, '65b1e79bbb511', 27, 'Create a post that shares your top tips for staying motivated during a workout.', 1, 1706157979, 1706157979),
(720, '65b1e79bbba54', 27, 'Write about the importance of positive affirmations and how to use them.', 1, 1706157979, 1706157979),
(721, '65b1e79bbbf4f', 27, 'Create a post that showcases your favorite breathing exercises for stress relief.', 1, 1706157979, 1706157979),
(722, '65b1e79bbc39c', 27, 'Write about the benefits of spending time in nature for mental health.', 1, 1706157979, 1706157979),
(723, '65b1e79bbc874', 27, 'Create a post that shares your favorite ways to stay active during the holiday season.', 1, 1706157979, 1706157979),
(724, '65b1e79bbcd88', 27, 'Write about the importance of self-care for overall health and well-being.', 1, 1706157979, 1706157979),
(725, '65b1e79bbd290', 27, 'Create a post that features a healthy dinner recipe that\'s perfect for meal prep.', 1, 1706157979, 1706157979),
(726, '65b1e79bbd6f7', 27, 'Write about the benefits of a consistent self-care routine and how to create one.', 1, 1706157979, 1706157979),
(727, '65b1e79bbdb9c', 28, 'Create a post showcasing {{ listing }}. Make sure to highlight {{ unique features }}.', 1, 1706157979, 1706157979),
(728, '65b1e79bbdf9b', 28, 'Write a post highlighting the benefits of living in {{ neighborhood }}.', 1, 1706157979, 1706157979),
(729, '65b1e79bbe366', 28, 'Create a post with tips for first-time homebuyers.', 1, 1706157979, 1706157979),
(730, '65b1e79bbe739', 28, 'Write a post about the latest real estate trends in {{ local market }}.', 1, 1706157979, 1706157979),
(731, '65b1e79bbeb45', 28, 'Create a caption for a video featuring a virtual tour of a {{ type of listing }}.', 1, 1706157979, 1706157979),
(732, '65b1e79bbef4e', 28, 'Write a post about the importance of staging a home for sale.', 1, 1706157979, 1706157979),
(733, '65b1e79bbf37a', 28, 'Write a post about the benefits of using a real estate agent for buying or selling a home.', 1, 1706157979, 1706157979),
(734, '65b1e79bbf77f', 28, 'Create a post about {{ recent successful sale }}.', 1, 1706157979, 1706157979),
(735, '65b1e79bbfb90', 28, 'Write a post with tips for home sellers on how to prepare their homes for sale.', 1, 1706157979, 1706157979),
(736, '65b1e79bbff5d', 28, 'Write a post with tips for home sellers on how to prepare their homes for sale.', 1, 1706157979, 1706157979),
(737, '65b1e79bc0372', 28, 'Create a post featuring the best places to live in {{ area }}.', 1, 1706157979, 1706157979),
(738, '65b1e79bc077c', 28, 'Write a post about the importance of curb appeal for selling a home.', 1, 1706157979, 1706157979),
(739, '65b1e79bc0baf', 28, 'Create a caption for a post featuring the following testimonial from a satisfied client:', 1, 1706157979, 1706157979),
(740, '65b1e79bc0fe0', 28, 'Write a post about the latest mortgage rates in {{ area }} and how they can affect homebuyers.', 1, 1706157979, 1706157979),
(741, '65b1e79bc13fd', 28, 'Create a post showcasing the amenities of a luxury home or apartment complex.', 1, 1706157979, 1706157979),
(742, '65b1e79bc17fd', 28, 'Write a post about the differences between buying a new construction home versus a pre-owned one.', 1, 1706157979, 1706157979),
(743, '65b1e79bc1bec', 28, 'Create a post featuring the best schools in {{ area }}.', 1, 1706157979, 1706157979),
(744, '65b1e79bc2075', 28, 'Write a post about how to negotiate a real estate deal.', 1, 1706157979, 1706157979),
(745, '65b1e79bc252a', 28, 'Create a post showcasing {{ unique property or architectural style }}.', 1, 1706157979, 1706157979),
(746, '65b1e79bc2989', 28, 'Write a post about the home buying or selling process in {{ local market }}.', 1, 1706157979, 1706157979),
(747, '65b1e79bc2dcd', 28, 'Write a post about how to choose the right real estate agent for your needs.', 1, 1706157979, 1706157979),
(748, '65b1e79bc31af', 28, 'Create a post featuring the top home renovation trends for increasing property value.', 1, 1706157979, 1706157979),
(749, '65b1e79bc3584', 28, 'Write a post about the pros and cons of renting versus buying a home.', 1, 1706157979, 1706157979),
(750, '65b1e79bc3953', 28, 'Write a post about the top mistakes to avoid when buying or selling a home.', 1, 1706157979, 1706157979),
(751, '65b1e79bc3d25', 28, 'Create a post showcasing a home with the following backstory:', 1, 1706157979, 1706157979),
(752, '65b1e79bc40ef', 28, 'Create a post featuring a comparison between properties in the city versus the suburbs.', 1, 1706157979, 1706157979),
(753, '65b1e79bc44bb', 28, 'Write a post about the importance of home inspections for homebuyers.', 1, 1706157979, 1706157979),
(754, '65b1e79bc486d', 28, 'Create a post featuring the best outdoor spaces in {{ area }} for homebuyers who love to entertain.', 1, 1706157979, 1706157979),
(755, '65b1e79bc4c34', 28, 'Write a post about how to effectively market a luxury property.', 1, 1706157979, 1706157979),
(756, '65b1e79bc5005', 28, 'Create a post featuring the best eco-friendly homes in {{ area }}.', 1, 1706157979, 1706157979),
(757, '65b1e79bc53c5', 28, 'Write a post about the importance of location when buying or selling a home.', 1, 1706157979, 1706157979),
(758, '65b1e79bc5770', 28, 'Create a caption for a post showcasing a home renovation before and after transformation.', 1, 1706157979, 1706157979),
(759, '65b1e79bc5b57', 28, 'Write a post about the benefits of using a real estate agent who specializes in {{ particular niche market }}.', 1, 1706157979, 1706157979),
(760, '65b1e79bc5f36', 28, 'Create a post featuring the best pet-friendly homes in {{ area }}.', 1, 1706157979, 1706157979),
(761, '65b1e79bc6318', 28, 'Write a post about how to successfully negotiate multiple offers on a home.', 1, 1706157979, 1706157979),
(762, '65b1e79bc6706', 28, 'Write a post about the benefits of pre-approval for a mortgage.', 1, 1706157979, 1706157979),
(763, '65b1e79bc6ae7', 28, 'Create a post featuring the best neighbourhoods for young families in {{ area }}.', 1, 1706157979, 1706157979),
(764, '65b1e79bc6eb9', 28, 'Write a post about how to handle a bidding war when buying a home.', 1, 1706157979, 1706157979),
(765, '65b1e79bc727b', 28, 'Create a caption for a post showcasing a property with a stunning view.', 1, 1706157979, 1706157979),
(766, '65b1e79bc763b', 28, 'Write a post about the benefits of staging a home with virtual staging.', 1, 1706157979, 1706157979),
(767, '65b1e79bc7a03', 28, 'Share a post about the hottest real estate trends in {{ area }}.', 1, 1706157979, 1706157979),
(768, '65b1e79bc7dc7', 28, 'Write a post about why investing in real estate is a smart financial decision.', 1, 1706157979, 1706157979),
(769, '65b1e79bc817f', 28, 'Create a social media post that highlights the benefits of living in {{ area }}.', 1, 1706157979, 1706157979),
(770, '65b1e79bc8541', 28, 'Create a social media post about the most important factors to consider when selling a property.', 1, 1706157979, 1706157979),
(771, '65b1e79bc8909', 28, 'Create a social media post about the most important factors to consider when investing in real estate.', 1, 1706157979, 1706157979),
(772, '65b1e79bc8cf5', 28, 'Create a social media post about the top real estate trends to watch in the coming year.', 1, 1706157979, 1706157979),
(773, '65b1e79bc90b2', 28, 'Create a social media post about the benefits of using social media to market your property.', 1, 1706157979, 1706157979),
(774, '65b1e79bc9472', 28, 'Create a social media post about how to stage a property for virtual tours.', 1, 1706157979, 1706157979),
(775, '65b1e79bc9829', 28, 'Create a social media post about the most common real estate myths and misconceptions.', 1, 1706157979, 1706157979),
(776, '65b1e79bc9c25', 28, 'Create a social media post about the most important factors to consider when choosing a mortgage.', 1, 1706157979, 1706157979),
(777, '65b1e79bca024', 28, 'Create a social media post about the top home design trends for the year.', 1, 1706157979, 1706157979),
(778, '65b1e79bca448', 29, 'Write a social media post thanking a volunteer who has made a difference for your non-profit organization.', 1, 1706157979, 1706157979),
(779, '65b1e79bca82b', 29, 'Write a caption for a social media post that features the following quote from someone who has been positively impacted by your non-profit organization\'s work:', 1, 1706157979, 1706157979),
(780, '65b1e79bcac20', 29, 'Create a post that promotes an upcoming fundraising event for {{ cause }}.', 1, 1706157979, 1706157979),
(781, '65b1e79bcbfef', 29, 'Write a post that shares tips on how people can get involved and support non-profits.', 1, 1706157979, 1706157979),
(782, '65b1e79bcc3fb', 29, 'Create a post that showcases {{ achievement }}.', 1, 1706157979, 1706157979),
(783, '65b1e79bcc7ef', 29, 'Write a post that highlights the importance of {{ program }}.', 1, 1706157979, 1706157979),
(784, '65b1e79bccbef', 29, 'Create a caption for a photo that showcases the team behind your non-profit and their passion for the cause.', 1, 1706157979, 1706157979),
(785, '65b1e79bcd023', 29, 'Create a post that asks for donations or support for {{ specific campaign }}.', 1, 1706157979, 1706157979),
(786, '65b1e79bcd40e', 29, 'Create a post that showcases the impact volunteers have on the success of non-profit organizations.', 1, 1706157979, 1706157979),
(787, '65b1e79bcd808', 29, 'Write a caption for a video montage of your non-profit\'s work in action.', 1, 1706157979, 1706157979),
(788, '65b1e79bcdbbe', 29, 'Create a post that highlights the importance of community involvement and support for your non-profit.', 1, 1706157979, 1706157979),
(789, '65b1e79bce041', 29, 'Write a post that showcases the impact of corporate sponsors or partners in supporting nonprofits.', 1, 1706157979, 1706157979),
(790, '65b1e79bce467', 29, 'Create a post that promotes an upcoming volunteer opportunity for {{ cause }}.', 1, 1706157979, 1706157979),
(791, '65b1e79bce89b', 29, 'Create a post that celebrates the work of your non-profit\'s staff and volunteers.', 1, 1706157979, 1706157979),
(792, '65b1e79bcec94', 29, 'Write a post that shares tips on how people can make a difference in their own communities.', 1, 1706157979, 1706157979),
(793, '65b1e79bcf08f', 29, 'Create a post that highlights the role of advocacy in your non-profit\'s mission.', 1, 1706157979, 1706157979),
(794, '65b1e79bcf4b2', 29, 'Write a post that showcases the impact of volunteering on {{ demographic }}.', 1, 1706157979, 1706157979),
(795, '65b1e79bcf870', 29, 'Create a post that provides answers to a list of 3 frequently asked questions about NGOs.', 1, 1706157979, 1706157979),
(796, '65b1e79bcfc69', 29, 'Create a post that promotes a new fundraising campaign for {{ cause }}.', 1, 1706157979, 1706157979),
(797, '65b1e79bd0082', 29, 'Create a post that highlights the importance of helping your community.', 1, 1706157979, 1706157979),
(798, '65b1e79bd049b', 29, 'Write a post that highlights the impact volunteers have on your organization\'s mission.', 1, 1706157979, 1706157979),
(799, '65b1e79bd08b2', 29, 'Write a post that highlights the importance of transparency and accountability in managing an NGO.', 1, 1706157979, 1706157979),
(800, '65b1e79bd0cc6', 29, 'Create a content idea for a social media post that raises awareness about {{ cause }}.', 1, 1706157979, 1706157979),
(801, '65b1e79bd10db', 29, 'Create a post that features a message of gratitude to donors, volunteers, and supporters of your non-profit organization.', 1, 1706157979, 1706157979),
(802, '65b1e79bd20d9', 29, 'Write a post that shares tips on how people can support your non-profit without making a financial donation.', 1, 1706157979, 1706157979),
(803, '65b1e79bd312c', 29, 'Create a post that promotes a collaborative partnership or initiative with {{ partner name }}.', 1, 1706157979, 1706157979),
(804, '65b1e79bd4159', 29, 'Write a post that highlights the importance of empathy and compassion.', 1, 1706157979, 1706157979),
(805, '65b1e79bd457d', 29, 'Create a caption for a post that features a \"throwback\" to an earlier time in your organization\'s history and how far you\'ve come.', 1, 1706157979, 1706157979),
(806, '65b1e79bd499c', 29, 'Create a post that shares a message of hope and inspiration to your followers, and encourages them to get involved with your non-profit\'s mission.', 1, 1706157979, 1706157979),
(807, '65b1e79bd4dc7', 30, 'Create a post showcasing {{ product/service }}.', 1, 1706157979, 1706157979),
(808, '65b1e79bd51ed', 30, 'Write a post that celebrates your business journey and expresses gratitude to your team.', 1, 1706157979, 1706157979),
(809, '65b1e79bd5604', 30, 'Create a post that celebrates {{ team member }} and their expertise in {{ role }}.', 1, 1706157979, 1706157979),
(810, '65b1e79bd5a2d', 30, 'Write a caption for a video that provides a behind-the-scenes look at your business.', 1, 1706157979, 1706157979),
(811, '65b1e79bd5e57', 30, 'Create a post that celebrates {{ accomplishment/milestone }}.', 1, 1706157979, 1706157979),
(812, '65b1e79bd629f', 30, 'Write a post that offers tips or advice related to {{ topic }}.', 1, 1706157979, 1706157979),
(813, '65b1e79bd66c0', 30, 'Create a caption for an image that features the following customer testimonial:', 1, 1706157979, 1706157979),
(814, '65b1e79bd6aea', 30, 'Create a post that showcases the following business values:', 1, 1706157979, 1706157979),
(815, '65b1e79bd6f0c', 30, 'Write a post that promotes {{ upcoming event }}.', 1, 1706157979, 1706157979),
(816, '65b1e79bd735f', 30, 'Write a caption for an image that offers a sneak peek of a {{ product }}.', 1, 1706157979, 1706157979),
(817, '65b1e79bd7788', 30, 'Create a caption for a post that shares a relevant news article or blog post about {{ topic }}.', 1, 1706157979, 1706157979),
(818, '65b1e79bd7b9c', 30, 'Write a post that asks your audience for feedback or suggestions for {{ product/service }}.', 1, 1706157979, 1706157979),
(819, '65b1e79bd7fa9', 30, 'Create a post about the struggles of being an entrepreneur.', 1, 1706157979, 1706157979),
(820, '65b1e79bd83c7', 30, 'Write a social media post around the following business quote:', 1, 1706157979, 1706157979),
(821, '65b1e79bd87c3', 30, 'Create a post that shares the following unique selling proposition:', 1, 1706157979, 1706157979),
(822, '65b1e79bd8cb8', 30, 'Write a post that offers a special promotion that consists of {{ discount }}.', 1, 1706157979, 1706157979),
(823, '65b1e79bd90c7', 30, 'Write a caption for a video that features a day in the life of a {{ profession }}.', 1, 1706157979, 1706157979),
(824, '65b1e79bd94ed', 30, 'Write a social media post that addresses potential obstacles or doubts {{ ideal customer persona }} may have about using {{ product/service }}.', 1, 1706157979, 1706157979),
(825, '65b1e79bd9947', 30, 'Create a post that shares an inspirational message about {{ topic }}.', 1, 1706157979, 1706157979),
(826, '65b1e79bd9d54', 30, 'Write a post that promotes a new blog post about {{ topic }}.', 1, 1706157979, 1706157979),
(827, '65b1e79bda0d7', 30, 'Create a post that showcases your company\'s commitment to {{ values }}.', 1, 1706157979, 1706157979),
(828, '65b1e79bda4d6', 30, 'Create a post that shares a relevant book recommendation for {{ goal }}.', 1, 1706157979, 1706157979),
(829, '65b1e79bda8a9', 30, 'Write a post that asks your audience to share their own success stories.', 1, 1706157979, 1706157979),
(830, '65b1e79bdac63', 30, 'Write a post that shares a relevant trend from {{ industry }}.', 1, 1706157979, 1706157979),
(831, '65b1e79bdb021', 30, 'Write a post that shares how to overcome professional challenges in {{ field }}.', 1, 1706157979, 1706157979),
(832, '65b1e79bdb3de', 30, 'Create a post that shares a lesson you\'ve learned as an entrepreneur.', 1, 1706157979, 1706157979),
(833, '65b1e79bdb7ac', 31, 'Create a post that highlights 3 marketing mistakes small businesses make.', 1, 1706157979, 1706157979),
(834, '65b1e79bdbb80', 31, 'Write a caption for a photo that showcases your team at the office.', 1, 1706157979, 1706157979),
(835, '65b1e79bdbf7d', 31, 'Create a post that announces {{ new service }} your agency is offering for {{ need }}.', 1, 1706157979, 1706157979),
(836, '65b1e79bdc3b0', 31, 'Write a post that highlights the importance of customer feedback in shaping effective marketing strategies.', 1, 1706157979, 1706157979),
(837, '65b1e79bdc7b6', 31, 'Share a post that talks about the role of storytelling in effective marketing.', 1, 1706157979, 1706157979),
(838, '65b1e79bdcbb2', 31, 'Write a post that shares the benefits of using social media analytics to inform marketing strategies.', 1, 1706157979, 1706157979),
(839, '65b1e79bdcfb7', 31, 'Share a post that highlights the importance of mobile optimization in website design.', 1, 1706157979, 1706157979),
(840, '65b1e79bdd3b8', 31, 'Create a post that showcases your agency\'s {{ service }}.', 1, 1706157979, 1706157979),
(841, '65b1e79bdd7bc', 31, 'Write a post that shares tips for creating effective video marketing content.', 1, 1706157979, 1706157979),
(842, '65b1e79bddbf1', 31, 'Write a post that promotes {{ upcoming event }}.', 1, 1706157979, 1706157979),
(843, '65b1e79bddfe3', 31, 'Create a post that shares 10 tips for success in marketing.', 1, 1706157979, 1706157979),
(844, '65b1e79bde40a', 31, 'Create a post that promotes your agency\'s referral program.', 1, 1706157979, 1706157979),
(845, '65b1e79bde807', 31, 'Create a post that showcases the impact of influencer marketing on business growth.', 1, 1706157979, 1706157979),
(846, '65b1e79bdebdf', 31, 'Write a caption for a post that announces a live Q&A session with one of your agency\'s team members about {{ topic }}.', 1, 1706157979, 1706157979),
(847, '65b1e79bdefb3', 31, 'Create a post that showcases the benefits of email segmentation in successful email marketing.', 1, 1706157979, 1706157979),
(848, '65b1e79bdf375', 31, 'Create a post that shares a fun fact about {{ topic }}.', 1, 1706157979, 1706157979),
(849, '65b1e79bdf741', 31, 'Create a post that shows appreciation for your customers.', 1, 1706157979, 1706157979),
(850, '65b1e79bdfb04', 31, 'Write a post that shares tips for managing your social media accounts as a {{ profession }}.', 1, 1706157979, 1706157979),
(851, '65b1e79bdfecf', 31, 'Create a post that shares tips for effective email marketing.', 1, 1706157979, 1706157979),
(852, '65b1e79be028f', 31, 'Create a post that shares tips for successful social media advertising.', 1, 1706157979, 1706157979),
(853, '65b1e79be0658', 31, 'Create a post that talks about marketing do\'s and don\'ts.', 1, 1706157979, 1706157979),
(854, '65b1e79be0a16', 31, 'Write a social media post about marketing myths.', 1, 1706157979, 1706157979),
(855, '65b1e79be0de1', 31, 'Write a post that shares tips for successful SEO.', 1, 1706157979, 1706157979),
(856, '65b1e79be11a4', 31, 'Write a post that shares marketing tools for {{ goal }}.', 1, 1706157979, 1706157979),
(857, '65b1e79be1575', 31, 'Create a post that shares tips for successful influencer marketing.', 1, 1706157979, 1706157979),
(858, '65b1e79be1931', 31, 'Write a post that shares tips for creating effective landing pages for lead generation.', 1, 1706157979, 1706157979),
(859, '65b1e79be1d14', 31, 'Write a post that shares tips for successful content creation.', 1, 1706157979, 1706157979),
(860, '65b1e79be2108', 31, 'Write a post that shares tips for successful customer engagement.', 1, 1706157979, 1706157979),
(861, '65b1e79be252c', 31, 'Create a post about marketing trends for {{ year }}.', 1, 1706157979, 1706157979),
(862, '65b1e79be2923', 31, 'Write a post that shares tips for successful customer retention.', 1, 1706157979, 1706157979),
(863, '65b1e79be2cf0', 31, 'Create a post that talks about how to overcome marketing challenges.', 1, 1706157979, 1706157979),
(864, '65b1e79be30b8', 31, 'Write a post that shares tips for successful mobile marketing.', 1, 1706157979, 1706157979),
(865, '65b1e79be345a', 31, 'Write a post that shares tips for successful PPC advertising.', 1, 1706157979, 1706157979),
(866, '65b1e79be388c', 31, 'Create a pun about marketing.', 1, 1706157979, 1706157979),
(867, '65b1e79be3e2d', 31, 'Write a post that shares tips for successful lead generation.', 1, 1706157979, 1706157979),
(868, '65b1e79be4356', 31, 'Create a post that promotes a recent industry article your agency published.', 1, 1706157979, 1706157979),
(869, '65b1e79be4738', 32, 'Create a post that promotes your latest book release and includes a CTA to purchase.', 1, 1706157979, 1706157979),
(870, '65b1e79be4b0b', 32, 'Create a post that shares writing tips for aspiring authors.', 1, 1706157979, 1706157979),
(871, '65b1e79be4f05', 32, 'Write a post that asks your audience for book recommendations.', 1, 1706157979, 1706157979),
(872, '65b1e79be5346', 32, 'Create a caption for a post that features a quote from your latest book and encourages followers to share their favorite quote from the book. Here is the quote:', 1, 1706157979, 1706157979),
(873, '65b1e79be573b', 32, 'Write a caption for a photo that offers a sneak peek of your upcoming book cover.', 1, 1706157979, 1706157979),
(874, '65b1e79be5b55', 32, 'Write a post that encourages your audience to share their writing goals for the year.', 1, 1706157979, 1706157979),
(875, '65b1e79be5f85', 32, 'Write a post that encourages your audience to share their favorite book covers and why they love them.', 1, 1706157979, 1706157979),
(876, '65b1e79be6407', 32, 'Create a post that shares writing resources or tools.', 1, 1706157979, 1706157979),
(877, '65b1e79be6845', 32, 'Write a post that encourages your followers to share their favorite writing blogs or podcasts.', 1, 1706157979, 1706157979),
(878, '65b1e79be6ceb', 32, 'Create a caption for an image that features a book excerpt or teaser.', 1, 1706157979, 1706157979),
(879, '65b1e79be718c', 32, 'Write a post that shares fun bookish quotes.', 1, 1706157979, 1706157979),
(880, '65b1e79be75d0', 32, 'Create a post that asks your audience for their favorite book genres.', 1, 1706157979, 1706157979),
(881, '65b1e79be79cf', 32, 'Write a post that shares writing quotes or mantras.', 1, 1706157979, 1706157979),
(882, '65b1e79be7d99', 32, 'Create a post that features a book giveaway or contest.', 1, 1706157979, 1706157979),
(883, '65b1e79be8176', 32, 'Write a post that shares writing prompts or exercises.', 1, 1706157979, 1706157979),
(884, '65b1e79be859d', 32, 'Create a post that showcases the importance of beta readers and how to find them.', 1, 1706157979, 1706157979),
(885, '65b1e79be8984', 32, 'Write a post that shares your favorite literary characters or books.', 1, 1706157979, 1706157979),
(886, '65b1e79be8d7c', 32, 'Create a post that offers writing advice for new authors.', 1, 1706157979, 1706157979),
(887, '65b1e79be91df', 32, 'Create a post that anounces an upcoming book signing in {{ date and location }}.', 1, 1706157979, 1706157979),
(888, '65b1e79be95dd', 32, 'Write a post that encourages your audience to share their favorite bookstores.', 1, 1706157979, 1706157979),
(889, '65b1e79be99a6', 32, 'Create a post that shares your writing challenges and how you overcome them.', 1, 1706157979, 1706157979),
(890, '65b1e79be9d75', 32, 'Create a post that shares your favorite writing prompts for overcoming writer\'s block.', 1, 1706157979, 1706157979),
(891, '65b1e79bea1af', 32, 'Write a post that encourages your audience to share their favorite writing apps or software.', 1, 1706157979, 1706157979),
(892, '65b1e79bea5b6', 32, 'Create a post that features a review of a writing-related book or resource.', 1, 1706157979, 1706157979),
(893, '65b1e79bea9c2', 32, 'Write a post that shares writing exercises for developing characters.', 1, 1706157979, 1706157979),
(894, '65b1e79beadb3', 32, 'Write a post that encourages your audience to share their favorite writing snacks or drinks.', 1, 1706157979, 1706157979),
(895, '65b1e79beb1a0', 32, 'Create a post that shares your favorite writing-related podcasts or YouTube channels.', 1, 1706157979, 1706157979),
(896, '65b1e79beb578', 32, 'Create a post that shares writing prompts for developing plot lines.', 1, 1706157979, 1706157979),
(897, '65b1e79bebcc7', 32, 'Create a post that highlights the importance of editing and proofreading.', 1, 1706157979, 1706157979),
(898, '65b1e79bec0d0', 32, 'Write a post that shares your favorite writing prompts for generating ideas.', 1, 1706157979, 1706157979),
(899, '65b1e79bec4e0', 32, 'Create a post that features a writing-related pun/funny quote.', 1, 1706157979, 1706157979),
(900, '65b1e79bec8cc', 32, 'Create a post that highlights {{ accomplishment }}.', 1, 1706157979, 1706157979),
(901, '65b1e79becccb', 32, 'Write a post that features a writing-related game or challenge for your followers.', 1, 1706157979, 1706157979),
(902, '65b1e79bed0e6', 32, 'Create a post that shares your favorite writing prompts for developing conflict.', 1, 1706157979, 1706157979),
(903, '65b1e79bed4ef', 32, 'Write a post that encourages your audience to share their favorite writing-related blogs or websites.', 1, 1706157979, 1706157979),
(904, '65b1e79bed94a', 32, 'Write a post that shares your favorite writing prompts for developing dialogue.', 1, 1706157979, 1706157979),
(905, '65b1e79bedd3c', 33, 'Write a post about the benefits of using an accounting firm to manage your finances.', 1, 1706157979, 1706157979),
(906, '65b1e79bee122', 33, 'Write a post explaining tax changes for the current year.', 1, 1706157979, 1706157979),
(907, '65b1e79bee523', 33, 'Create a series of posts on tax planning for small businesses.', 1, 1706157979, 1706157979),
(908, '65b1e79bee8bf', 33, 'Write a post about the importance of keeping financial records.', 1, 1706157979, 1706157979),
(909, '65b1e79beecc2', 33, 'Write a post about the role of technology in accounting.', 1, 1706157979, 1706157979),
(910, '65b1e79bef0c1', 33, 'Create a caption for a video tutorial on using accounting software.', 1, 1706157979, 1706157979),
(911, '65b1e79bef494', 33, 'Write a post about how to prepare for an IRS audit.', 1, 1706157979, 1706157979),
(912, '65b1e79bef8a9', 33, 'Create a quiz on accounting basics for small business owners.', 1, 1706157979, 1706157979),
(913, '65b1e79befc91', 33, 'Write a post about how to minimize tax liability for small businesses.', 1, 1706157979, 1706157979),
(914, '65b1e79bf0098', 33, 'Create a series of posts on bookkeeping best practices.', 1, 1706157979, 1706157979),
(915, '65b1e79bf0493', 33, 'Write a post about the differences between cash and accrual accounting.', 1, 1706157979, 1706157979),
(916, '65b1e79bf089c', 33, 'Write a post about the importance of budgeting.', 1, 1706157979, 1706157979),
(917, '65b1e79bf0c8b', 33, 'Create a social media post on how to create a business budget.', 1, 1706157979, 1706157979),
(918, '65b1e79bf1088', 33, 'Write a post about the benefits of hiring an outsourced accounting team.', 1, 1706157979, 1706157979),
(919, '65b1e79bf13f5', 33, 'Create a series of posts on how to manage cash flow for small businesses.', 1, 1706157979, 1706157979),
(920, '65b1e79bf1806', 33, 'Write a post about the top tax deductions for small businesses.', 1, 1706157979, 1706157979),
(921, '65b1e79bf1bd0', 33, 'Create a video on how to prepare for tax season.', 1, 1706157979, 1706157979),
(922, '65b1e79bf1f92', 33, 'Write a post about the role of the accounting department in a company.', 1, 1706157979, 1706157979),
(923, '65b1e79bf235c', 33, 'Write a post about the tax implications of starting a new business.', 1, 1706157979, 1706157979),
(924, '65b1e79bf2754', 33, 'Create a video on how to reconcile bank statements.', 1, 1706157979, 1706157979),
(925, '65b1e79bf2b86', 33, 'Write a post about the benefits of cloud-based accounting software.', 1, 1706157979, 1706157979),
(926, '65b1e79bf2fe0', 33, 'Create a series of posts on tax compliance for small businesses.', 1, 1706157979, 1706157979),
(927, '65b1e79bf33dc', 33, 'Write a post about how to create a financial plan for retirement.', 1, 1706157979, 1706157979),
(928, '65b1e79bf37c7', 33, 'Write a post about how to avoid common accounting mistakes.', 1, 1706157979, 1706157979),
(929, '65b1e79bf3bec', 33, 'Create a video on how to manage accounts payable and receivable.', 1, 1706157979, 1706157979),
(930, '65b1e79bf4037', 33, 'Write a post about the importance of accurate financial reporting.', 1, 1706157979, 1706157979);
INSERT INTO `sp_ai_prompt_templates` (`id`, `ids`, `pid`, `content`, `status`, `changed`, `created`) VALUES
(931, '65b1e79c00ff6', 33, 'Write a post about the benefits of having a dedicated accounting team.', 1, 1706157980, 1706157980),
(932, '65b1e79c01d9b', 33, 'Create an infographic on tax deductions for home-based businesses.', 1, 1706157980, 1706157980),
(933, '65b1e79c02917', 33, 'Write a post about how to choose the right accounting software for your business.', 1, 1706157980, 1706157980),
(934, '65b1e79c0307a', 33, 'Create a series of posts on tax planning for individuals.', 1, 1706157980, 1706157980),
(935, '65b1e79c034da', 33, 'Write a post about the differences between a CPA and an accountant.', 1, 1706157980, 1706157980),
(936, '65b1e79c03992', 33, 'Write a post about the benefits of using automation in accounting.', 1, 1706157980, 1706157980),
(937, '65b1e79c03e28', 33, 'Write a post about the importance of keeping track of inventory.', 1, 1706157980, 1706157980),
(938, '65b1e79c04258', 33, 'Create a series of posts on how to read financial statements.', 1, 1706157980, 1706157980),
(939, '65b1e79c0465a', 33, 'Write a post about how to create a chart of accounts.', 1, 1706157980, 1706157980),
(940, '65b1e79c04acf', 33, 'Create an infographic on tax credits for small businesses.', 1, 1706157980, 1706157980),
(941, '65b1e79c04ef8', 33, 'Create a series of posts on accounting for nonprofits.', 1, 1706157980, 1706157980),
(942, '65b1e79c0536d', 33, 'Create a series of posts on how to read and interpret financial ratios.', 1, 1706157980, 1706157980),
(943, '65b1e79c057e5', 33, 'Write a post about how to choose the right accounting method for your business.', 1, 1706157980, 1706157980),
(944, '65b1e79c05c56', 33, 'Create an interactive tool for calculating tax liability for different income levels.', 1, 1706157980, 1706157980),
(945, '65b1e79c060e0', 33, 'Write a post about the importance of financial literacy for entrepreneurs.', 1, 1706157980, 1706157980),
(946, '65b1e79c0654a', 33, 'Write a post about how to create a financial plan for a new business.', 1, 1706157980, 1706157980),
(947, '65b1e79c069c9', 33, 'Write a post about the benefits of having a virtual accounting team.', 1, 1706157980, 1706157980),
(948, '65b1e79c06e4c', 33, 'Write a post about how to minimize tax liability for freelancers and self-employed individuals.', 1, 1706157980, 1706157980),
(949, '65b1e79c07299', 33, 'Write a post about the importance of accurate record-keeping for small businesses.', 1, 1706157980, 1706157980),
(950, '65b1e79c0770b', 33, 'Create a series of posts on how to create and manage a budget for a nonprofit organization.', 1, 1706157980, 1706157980),
(951, '65b1e79c07b81', 33, 'Write a post about the benefits of outsourcing bookkeeping and accounting tasks.', 1, 1706157980, 1706157980),
(952, '65b1e79c07ff3', 33, 'Write a post about the differences between single-entry and double-entry bookkeeping.', 1, 1706157980, 1706157980),
(953, '65b1e79c08463', 33, 'Write a post about the tax implications of hiring independent contractors.', 1, 1706157980, 1706157980),
(954, '65b1e79c088bd', 33, 'Create a series of posts on how to calculate and track depreciation for fixed assets.', 1, 1706157980, 1706157980),
(955, '65b1e79c08d61', 33, 'Write a post about how to prepare for a tax audit.', 1, 1706157980, 1706157980),
(956, '65b1e79c09178', 33, 'Write a post about the role of accounting in business valuation.', 1, 1706157980, 1706157980),
(957, '65b1e79c09540', 33, 'Create a video on how to calculate break-even point for a small business.', 1, 1706157980, 1706157980),
(958, '65b1e79c09908', 33, 'Write a post about the benefits of having a financial advisor for retirement planning.', 1, 1706157980, 1706157980),
(959, '65b1e79c09cca', 33, 'Create a series of posts on how to manage accounts payable and receivable for a small business.', 1, 1706157980, 1706157980),
(960, '65b1e79c0a093', 33, 'Write a post about the tax implications of selling a business.', 1, 1706157980, 1706157980),
(961, '65b1e79c0a462', 33, 'Write a post about the differences between tax preparation and tax planning.', 1, 1706157980, 1706157980),
(962, '65b1e79c0a860', 34, 'Write a post inviting your followers to try your new seasonal menu items.', 1, 1706157980, 1706157980),
(963, '65b1e79c0ac5f', 34, 'Create a caption for a photo showcasing your restaurant\'s outdoor dining area.', 1, 1706157980, 1706157980),
(964, '65b1e79c0b043', 34, 'Create a caption for an image featuring a customer review and thanking them for their kind words.', 1, 1706157980, 1706157980),
(965, '65b1e79c0b440', 34, 'Write a post encouraging followers to visit your restaurant for a {{ event }}.', 1, 1706157980, 1706157980),
(966, '65b1e79c0b822', 34, 'Write a post asking followers for their favorite dishes at your restaurant and why.', 1, 1706157980, 1706157980),
(967, '65b1e79c0c851', 34, 'Create a post celebrating the anniversary of a team member.', 1, 1706157980, 1706157980),
(968, '65b1e79c0d83b', 34, 'Create a post highlighting your restaurant\'s efforts to use eco-friendly practices, such as composting or reducing waste.', 1, 1706157980, 1706157980),
(969, '65b1e79c0dc49', 34, 'Write a post showcasing your restaurant\'s private dining options for events and celebrations.', 1, 1706157980, 1706157980),
(970, '65b1e79c0e033', 34, 'Create a post featuring {{ recipe from your menu }} that followers can make at home.', 1, 1706157980, 1706157980),
(971, '65b1e79c0e440', 34, 'Write a post inviting followers to participate in a poll to determine the next featured dish on your menu.', 1, 1706157980, 1706157980),
(972, '65b1e79c0e801', 34, 'Create a post showcasing {{ your restaurant\'s happy hour specials }}.', 1, 1706157980, 1706157980),
(973, '65b1e79c0ec2a', 34, 'Write a post highlighting the history and significance of {{ dish from your menu }}.', 1, 1706157980, 1706157980),
(974, '65b1e79c0f0a0', 34, 'Write a post promoting a charity event or fundraiser hosted by your restaurant.', 1, 1706157980, 1706157980),
(975, '65b1e79c0f4b2', 34, 'Create a post featuring a special menu item created in honor of a holiday or special occasion.', 1, 1706157980, 1706157980),
(976, '65b1e79c0f8c9', 34, 'Write a post encouraging followers to share photos of their favorite dishes at your restaurant using a specific hashtag.', 1, 1706157980, 1706157980),
(977, '65b1e79c0fccc', 34, 'Create a post showcasing your restaurant\'s family-style or shared plates menu options.', 1, 1706157980, 1706157980),
(978, '65b1e79c100c8', 34, 'Write a post featuring a customer who has been a loyal patron of your restaurant for years.', 1, 1706157980, 1706157980),
(979, '65b1e79c10500', 34, 'Create a post promoting your restaurant\'s catering services for events.', 1, 1706157980, 1706157980),
(980, '65b1e79c114d2', 34, 'Write a post showcasing your restaurant\'s cocktail making or cooking classes.', 1, 1706157980, 1706157980),
(981, '65b1e79c118de', 34, 'Write a post highlighting your restaurant\'s vegetarian or vegan menu options.', 1, 1706157980, 1706157980),
(982, '65b1e79c11cd1', 34, 'Write a post promoting a discount or promotion for followers who share a post or tag a friend.', 1, 1706157980, 1706157980),
(983, '65b1e79c12188', 34, 'Create a post promoting your restaurant\'s brunch menu and mimosas.', 1, 1706157980, 1706157980),
(984, '65b1e79c125af', 34, 'Write a post featuring a recipe for a popular cocktail or drink at your restaurant.', 1, 1706157980, 1706157980),
(985, '65b1e79c129e5', 34, 'Create a caption for an image showcasing your restaurant\'s seasonal decor or ambiance.', 1, 1706157980, 1706157980),
(986, '65b1e79c12e05', 34, 'Write a post promoting your restaurant\'s food delivery or pickup options.', 1, 1706157980, 1706157980),
(987, '65b1e79c13243', 34, 'Write a post showcasing your restaurant\'s happy hour drink specials.', 1, 1706157980, 1706157980),
(988, '65b1e79c1367a', 34, 'Create a post promoting a giveaway or contest for followers who engage with your social media account.Write a post featuring cooking/dining tips.', 1, 1706157980, 1706157980),
(989, '65b1e79c13aa3', 34, 'Create a post showcasing your restaurant\'s efforts to reduce food waste or donate food to local charities.', 1, 1706157980, 1706157980),
(990, '65b1e79c13eba', 34, 'Create a post featuring a dish that is gluten-free, dairy-free, or otherwise allergy-friendly.', 1, 1706157980, 1706157980),
(991, '65b1e79c142b7', 34, 'Write a post featuring a dish that is perfect for a romantic date night.', 1, 1706157980, 1706157980),
(992, '65b1e79c1527b', 34, 'Write a post inviting followers to participate in a poll to determine the next cocktail special at your bar.', 1, 1706157980, 1706157980),
(993, '65b1e79c15671', 34, 'Write a post featuring a dish that is perfect for a family dinner or gathering.', 1, 1706157980, 1706157980),
(994, '65b1e79c15a6a', 35, 'Create a post featuring a healthy meal prep recipe that\'s easy to make at home.', 1, 1706157980, 1706157980),
(995, '65b1e79c15eb0', 35, 'Write a motivational message for people who are struggling to get started with their fitness journey.', 1, 1706157980, 1706157980),
(996, '65b1e79c16302', 35, 'Create a post showcasing your favorite workout equipment and why you love it.', 1, 1706157980, 1706157980),
(997, '65b1e79c1676e', 35, 'Write a post about the benefits of stretching before and after a workout.', 1, 1706157980, 1706157980),
(998, '65b1e79c16c00', 35, 'Create a post featuring your favorite exercise for building strength in the legs.', 1, 1706157980, 1706157980),
(999, '65b1e79c17056', 35, 'Write a post about how to stay active when traveling.', 1, 1706157980, 1706157980),
(1000, '65b1e79c17461', 35, 'Create a post featuring your favorite healthy snack for when you\'re on-the-go.', 1, 1706157980, 1706157980),
(1001, '65b1e79c178bd', 35, 'Write a post about how to build muscle mass for beginners.', 1, 1706157980, 1706157980),
(1002, '65b1e79c17cb6', 35, 'Create a post showcasing your favorite healthy smoothie recipe.', 1, 1706157980, 1706157980),
(1003, '65b1e79c180ae', 35, 'Write a motivational message about the importance of self-care.', 1, 1706157980, 1706157980),
(1004, '65b1e79c18488', 35, 'Create a post featuring your favorite fitness-related quote or mantra.', 1, 1706157980, 1706157980),
(1005, '65b1e79c1887d', 35, 'Write a post about how to stay motivated during a long-term fitness journey.', 1, 1706157980, 1706157980),
(1006, '65b1e79c18c88', 35, 'Create a post showcasing your favorite full-body workout routine.', 1, 1706157980, 1706157980),
(1007, '65b1e79c190ce', 35, 'Write a post about the benefits of working out in a group or with a partner.', 1, 1706157980, 1706157980),
(1008, '65b1e79c19488', 35, 'Create a post featuring your favorite yoga pose and its benefits.', 1, 1706157980, 1706157980),
(1009, '65b1e79c19872', 35, 'Write a post about the benefits of meditation for a healthy mind and body.', 1, 1706157980, 1706157980),
(1010, '65b1e79c19cd2', 35, 'Create a post showcasing your favorite exercise for building strength in the arms.', 1, 1706157980, 1706157980),
(1011, '65b1e79c1a0bd', 35, 'Write a post about the benefits of taking rest days during a fitness routine.', 1, 1706157980, 1706157980),
(1012, '65b1e79c1a4da', 35, 'Create a post featuring your favorite healthy breakfast recipe.', 1, 1706157980, 1706157980),
(1013, '65b1e79c1a8e4', 35, 'Write a motivational message about the importance of setting and achieving fitness goals.', 1, 1706157980, 1706157980),
(1014, '65b1e79c1b1df', 35, 'Create a post showcasing your favorite exercise for building core strength.', 1, 1706157980, 1706157980),
(1015, '65b1e79c1b60f', 35, 'Write a post about the benefits of outdoor workouts for mental health.', 1, 1706157980, 1706157980),
(1016, '65b1e79c1ba32', 35, 'Create a post featuring your favorite healthy dessert recipe.', 1, 1706157980, 1706157980),
(1017, '65b1e79c1be0b', 35, 'Write a post about the benefits of using a personal trainer to achieve fitness goals.', 1, 1706157980, 1706157980),
(1018, '65b1e79c1c1de', 35, 'Create a post showcasing your favorite exercise for building strength in the back.', 1, 1706157980, 1706157980),
(1019, '65b1e79c1c5c0', 35, 'Write a post about how to overcome common barriers to starting a fitness routine.', 1, 1706157980, 1706157980),
(1020, '65b1e79c1ca31', 35, 'Create a post featuring your favorite healthy snack recipe for post-workout recovery.', 1, 1706157980, 1706157980),
(1021, '65b1e79c1ce50', 35, 'Write a post about the benefits of incorporating resistance training into a fitness routine.', 1, 1706157980, 1706157980),
(1022, '65b1e79c1d21e', 35, 'Create a post showcasing your favorite exercise for building endurance.', 1, 1706157980, 1706157980),
(1023, '65b1e79c1d662', 35, 'Write a motivational message about the importance of self-discipline in achieving fitness goals.', 1, 1706157980, 1706157980),
(1024, '65b1e79c1daae', 35, 'Create a post featuring your favorite healthy lunch recipe.', 1, 1706157980, 1706157980),
(1025, '65b1e79c1de90', 35, 'Write a post about the benefits of using wearable fitness technology.', 1, 1706157980, 1706157980),
(1026, '65b1e79c1e2f1', 35, 'Create a post showcasing your favorite exercise for building balance and stability.', 1, 1706157980, 1706157980),
(1027, '65b1e79c1e72e', 35, 'Write a post about the importance of hydration for fitness and overall health.', 1, 1706157980, 1706157980),
(1028, '65b1e79c1eb37', 35, 'Create a post featuring your favorite healthy dinner recipe.', 1, 1706157980, 1706157980),
(1029, '65b1e79c1efb5', 35, 'Write a post about the benefits of high-intensity interval training (HIIT) for fat loss.', 1, 1706157980, 1706157980),
(1030, '65b1e79c1f429', 35, 'Create a post showcasing your favorite exercise for building flexibility.', 1, 1706157980, 1706157980),
(1031, '65b1e79c1f886', 35, 'Write a motivational message about the importance of consistency in achieving fitness goals.', 1, 1706157980, 1706157980),
(1032, '65b1e79c1fc89', 35, 'Create a post about how to stay active when working a sedentary job.', 1, 1706157980, 1706157980),
(1033, '65b1e79c200d3', 35, 'Write a post about the benefits of using social media to track and share fitness progress.', 1, 1706157980, 1706157980),
(1034, '65b1e79c2050a', 35, 'Create a post featuring your favorite healthy snack recipe for pre-workout energy.', 1, 1706157980, 1706157980),
(1035, '65b1e79c2091a', 35, 'Write a post about the benefits of incorporating plyometric exercises into a fitness routine.', 1, 1706157980, 1706157980),
(1036, '65b1e79c20d01', 35, 'Create a post showcasing your favorite exercise for building explosiveness.', 1, 1706157980, 1706157980),
(1037, '65b1e79c2110e', 35, 'Write a post about the benefits of a balanced diet for overall health and fitness.', 1, 1706157980, 1706157980),
(1038, '65b1e79c21527', 35, 'Create a post featuring your favorite healthy smoothie bowl recipe.', 1, 1706157980, 1706157980),
(1039, '65b1e79c218f2', 35, 'Write a motivational message about the importance of a positive mindset in achieving fitness goals.', 1, 1706157980, 1706157980),
(1040, '65b1e79c21cf8', 35, 'Create a post showcasing your favorite exercise for building endurance in the legs.', 1, 1706157980, 1706157980),
(1041, '65b1e79c220e0', 35, 'Create a post showcasing your favorite exercise for building upper body strength.', 1, 1706157980, 1706157980),
(1042, '65b1e79c22483', 35, 'Write a post about the benefits of foam rolling for recovery and injury prevention.', 1, 1706157980, 1706157980),
(1043, '65b1e79c22885', 35, 'Create a post featuring your favorite healthy snack recipe for before a workout.', 1, 1706157980, 1706157980),
(1044, '65b1e79c22c73', 35, 'Write a post about the benefits of incorporating balance exercises into a fitness routine.', 1, 1706157980, 1706157980),
(1045, '65b1e79c2308d', 35, 'Create a post showcasing your favorite exercise for building explosive power.', 1, 1706157980, 1706157980),
(1046, '65b1e79c234bc', 35, 'Write a motivational message about the importance of patience and persistence in achieving fitness goals.', 1, 1706157980, 1706157980),
(1047, '65b1e79c238d4', 35, 'Create a post featuring your favorite healthy smoothie recipe for post-workout recovery.', 1, 1706157980, 1706157980),
(1048, '65b1e79c23cba', 35, 'Write a post about the benefits of circuit training for overall fitness.', 1, 1706157980, 1706157980),
(1049, '65b1e79c240bc', 35, 'Create a post showcasing your favorite exercise for building core stability.', 1, 1706157980, 1706157980),
(1050, '65b1e79c244e4', 35, 'Write a post about the importance of setting realistic and achievable fitness goals.', 1, 1706157980, 1706157980),
(1051, '65b1e79c248be', 35, 'Create a post featuring your favorite healthy meal prep recipe for a busy week.', 1, 1706157980, 1706157980),
(1052, '65b1e79c24cbb', 35, 'Write a post about the benefits of using a foam roller for myofascial release.', 1, 1706157980, 1706157980),
(1053, '65b1e79c25100', 35, 'Create a post showcasing your favorite exercise for building strength in the chest.', 1, 1706157980, 1706157980),
(1054, '65b1e79c254e4', 35, 'Write a motivational message about the importance of self-belief in achieving fitness goals.', 1, 1706157980, 1706157980),
(1055, '65b1e79c258dc', 35, 'Create a post featuring your favorite healthy snack recipe for mid-day energy.', 1, 1706157980, 1706157980),
(1056, '65b1e79c25cb7', 35, 'Write a post about the benefits of incorporating resistance bands into a fitness routine.', 1, 1706157980, 1706157980),
(1057, '65b1e79c26086', 35, 'Create a post showcasing your favorite exercise for building lower body strength.', 1, 1706157980, 1706157980),
(1058, '65b1e79c26458', 35, 'Write a post about the importance of proper form and technique in avoiding injury during exercise.', 1, 1706157980, 1706157980),
(1059, '65b1e79c2686c', 35, 'Create a post featuring your favorite healthy smoothie recipe for a pre-workout boost.', 1, 1706157980, 1706157980),
(1060, '65b1e79c26c5a', 35, 'Write a post about the benefits of incorporating yoga into a fitness routine.', 1, 1706157980, 1706157980),
(1061, '65b1e79c27023', 36, 'Write a post about your favorite photography technique.', 1, 1706157980, 1706157980),
(1062, '65b1e79c27428', 36, 'Create a caption for a photo showcasing your latest portrait session.', 1, 1706157980, 1706157980),
(1063, '65b1e79c27878', 36, 'Write a post about creative photography inspiration sources.', 1, 1706157980, 1706157980),
(1064, '65b1e79c27c4c', 36, 'Create a post about the best process for selecting the perfect location for a photoshoot.', 1, 1706157980, 1706157980),
(1065, '65b1e79c28046', 36, 'Create a social media post announcing a photography contest. Offer a free photoshoot as the prize.', 1, 1706157980, 1706157980),
(1066, '65b1e79c28431', 36, 'Create a post about why a piece of equipment is essential for good photography.', 1, 1706157980, 1706157980),
(1067, '65b1e79c287e6', 36, 'Create a caption for a photo that features a before-and-after comparison of a photograph you\'ve edited.', 1, 1706157980, 1706157980),
(1068, '65b1e79c28bec', 36, 'Write a post about the importance of lighting in photography.', 1, 1706157980, 1706157980),
(1069, '65b1e79c29012', 36, 'Create a post about the different types of lenses and when to use them.', 1, 1706157980, 1706157980),
(1070, '65b1e79c293e3', 36, 'Create a post about the challenges and rewards of photographing pets.', 1, 1706157980, 1706157980),
(1071, '65b1e79c297da', 36, 'Write a post about the impact of social media on the photography industry.', 1, 1706157980, 1706157980),
(1072, '65b1e79c29bd0', 36, 'Write a post about your favorite editing software and why you prefer it.', 1, 1706157980, 1706157980),
(1073, '65b1e79c29fa8', 36, 'Create a post about the importance of communication between the photographer and the subject.', 1, 1706157980, 1706157980),
(1074, '65b1e79c2a378', 36, 'Write a post about the benefits of shooting in manual mode.', 1, 1706157980, 1706157980),
(1075, '65b1e79c2a76d', 36, 'Write a post recommending a series of photography books.', 1, 1706157980, 1706157980),
(1076, '65b1e79c2ab66', 36, 'Create a post sharing unique photography location ideas.', 1, 1706157980, 1706157980),
(1077, '65b1e79c2af6d', 36, 'Write a post about the role of photography in storytelling.', 1, 1706157980, 1706157980),
(1078, '65b1e79c2b3c8', 36, 'Create a post about the use of color in photography.', 1, 1706157980, 1706157980),
(1079, '65b1e79c2b7ca', 36, 'Write a post about the art of composition in photography.', 1, 1706157980, 1706157980),
(1080, '65b1e79c2bbcc', 36, 'Write a post about the importance of mentorship in photography.', 1, 1706157980, 1706157980),
(1081, '65b1e79c2c01c', 36, 'Create a post about the benefits of shooting with a prime lens.', 1, 1706157980, 1706157980),
(1082, '65b1e79c2c405', 36, 'Write a post featuring a series of macro photographs.', 1, 1706157980, 1706157980),
(1083, '65b1e79c2c80b', 36, 'Write a post about the importance of experimentation in photography.', 1, 1706157980, 1706157980),
(1084, '65b1e79c2cc05', 36, 'Write a post about the challenges of shooting in low light.', 1, 1706157980, 1706157980),
(1085, '65b1e79c2cff6', 36, 'Create a post about the use of negative space in photography.', 1, 1706157980, 1706157980),
(1086, '65b1e79c2d40c', 36, 'Write a post about the impact of technology on photography.', 1, 1706157980, 1706157980),
(1087, '65b1e79c2d834', 36, 'Create a post about the importance of good composition in photography.', 1, 1706157980, 1706157980),
(1088, '65b1e79c2dc4f', 36, 'Write a post about the use of leading lines in photography.', 1, 1706157980, 1706157980),
(1089, '65b1e79c2e057', 36, 'Write a post about the importance of patience in photography.', 1, 1706157980, 1706157980),
(1090, '65b1e79c2e446', 36, 'Create a post about the benefits of shooting with natural light.', 1, 1706157980, 1706157980),
(1091, '65b1e79c2e855', 36, 'Create a post about the role of photography in capturing memories.', 1, 1706157980, 1706157980),
(1092, '65b1e79c2ec6f', 36, 'Write a post about the challenges of shooting portraits.', 1, 1706157980, 1706157980),
(1093, '65b1e79c2f0a6', 36, 'Write a post about the importance of building relationships with clients.', 1, 1706157980, 1706157980),
(1094, '65b1e79c2f57e', 36, 'Write a post recommending photography podcasts or YouTube channels.', 1, 1706157980, 1706157980),
(1095, '65b1e79c2fa5f', 36, 'Write a post about your favorite photography quote and how it inspires you.', 1, 1706157980, 1706157980),
(1096, '65b1e79c2ff3b', 36, 'Write a post about the importance of understanding color theory in photography.', 1, 1706157980, 1706157980),
(1097, '65b1e79c3033b', 36, 'Write a post about the benefits of shooting in raw format.', 1, 1706157980, 1706157980),
(1098, '65b1e79c30732', 36, 'Write a post about the importance of storytelling in documentary photography.', 1, 1706157980, 1706157980),
(1099, '65b1e79c30b52', 36, 'Write a post about the importance of setting goals as a photographer.', 1, 1706157980, 1706157980),
(1100, '65b1e79c30f42', 36, 'Write a post about the role of photography in social justice and activism.', 1, 1706157980, 1706157980),
(1101, '65b1e79c31332', 36, 'Write a post about the challenges of photographing architecture and buildings.', 1, 1706157980, 1706157980),
(1102, '65b1e79c31714', 36, 'Write a post about the importance of diversity and representation in photography.', 1, 1706157980, 1706157980),
(1103, '65b1e79c31af1', 36, 'Write a post about the impact of film photography on modern photography.', 1, 1706157980, 1706157980),
(1104, '65b1e79c31ed4', 36, 'Write a post about the importance of maintaining a portfolio as a photographer.', 1, 1706157980, 1706157980),
(1105, '65b1e79c322bd', 36, 'Write a post about the benefits of working with a stylist or makeup artist for photoshoots.', 1, 1706157980, 1706157980);

-- --------------------------------------------------------

--
-- Table structure for table `sp_blogs`
--

CREATE TABLE `sp_blogs` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `desc` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `status` int(1) DEFAULT 1,
  `created` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `internal` int(11) DEFAULT 0,
  `show_order` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_blogs`
--

INSERT INTO `sp_blogs` (`id`, `ids`, `title`, `desc`, `content`, `tags`, `img`, `status`, `created`, `changed`, `internal`, `show_order`) VALUES
(1, '6960f04bf16ac', 'WAZIPER Auto Logout [ ERROR FIXED ✅] | WAZIPER QR code Scanner failed to connect', 'Check your phone\'s Internet connection and scan the QR code again.\"', '<p><iframe title=\"YouTube video player\" src=\"https://www.youtube.com/embed/7bVFKLXPgZs?si=JxAzCROBlUxDT6Bj\" width=\"560\" height=\"315\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share\" allowfullscreen=\"allowfullscreen\"></iframe></p>\r\n<p>In this video, we\'ll show you how to fix the WAZIPER auto logout error and troubleshoot the QR code scanner connection issue. Stay tuned for the solution! and Having trouble with WAZIPER auto logout or QR code scanner issues? Watch this video to learn how to fix these errors and get back to using WAZIPER hassle-free! #waziper #2026 If you\'re facing issues with the WAZIPER QR code scanner not connecting, watch this video for a quick fix to the problem. Check your phone\'s internet connection and solve the error with these simple steps! and If you\'re getting a \"WAZIPER QR code Scanner failed to connect\" error, check your phone\'s Internet connection! In this video, we\'ll show you how to fix this issue. Error fixed \"Couldn\'t log in. Check your phone\'s Internet connection and scan the QR code again.\" #2026 WhatsApp Here: <a href=\"https://wa.link/kk1ao6\">https://wa.link/kk1ao6</a> WhatsApp 2 Here: <a href=\"https://api.whatsapp.com/send?phone=917357935653&amp;text=I%20saw%20this%20on%20YouTube...%20https%3A%2F%2Fyoutu.be%2F7bVFKLXPgZs%20I%20Want%20Waziper%20Script%20with%20Installation%20Waziper_Price%3F\">https://api.whatsapp.com/send?phone=917357935653&amp;text=I%20saw%20this%20on%20YouTube...%20https%3A%2F%2Fyoutu.be%2F7bVFKLXPgZs%20I%20Want%20Waziper%20Script%20with%20Installation%20Waziper_Price%3F</a> SUBSCRIBE for more Videos! ➤ <a href=\"http://bit.ly/SUBSCRIBE_NOW_MQTechGuru\">http://bit.ly/SUBSCRIBE_NOW_MQTechGuru</a>​ Releted this video: WAZIPER QR CODE FIXED ✅ | WAZIPER QR CODE ISSUE Solved | HOW TO FIX WAZIPER QR CODE #waziper #2025 : <a href=\"https://youtu.be/ynM6Iec-1TA\">https://youtu.be/ynM6Iec-1TA</a> Please Like, Comment, Share and Subscribe <strong>THANK YOU!</strong></p>', '', 'https://bt.wappbuzz.in/writable/uploads/1767960909_a24e24ab4d3eeb0753d2.png', 1, 1767960651, 1767960986, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `sp_captions`
--

CREATE TABLE `sp_captions` (
  `id` int(11) NOT NULL,
  `ids` varchar(255) NOT NULL,
  `team_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `changed` int(11) NOT NULL,
  `created` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_captions`
--

INSERT INTO `sp_captions` (`id`, `ids`, `team_id`, `title`, `content`, `changed`, `created`) VALUES
(1, '676a112cc5ea0', 69, 'merry wish', '\"Wishing you a very MERRY CHRISTMAS and a HAPPY NEW YEAR. We appreciate your trust in us and look ahead to support your IT needs in the coming year 2025. 🎄🎄', 1735004460, 1735004460),
(2, '676acebcb6a2f', 69, 'merry chr', '\"Wishing you a very MERRY CHRISTMAS and a HAPPY NEW YEAR. We appreciate your trust in us and look ahead to support your IT needs in the coming year 2025. 🎄🎄\r\n\r\n     With best regards \r\n \r\n🎄UNITY SERVICES🎄\r\n', 1735052988, 1735052988),
(3, '676ad61acb57c', 69, 'FINAL MERRY', '🎄🎅\"Wishing you a very MERRY CHRISTMAS and a HAPPY NEW YEAR. We appreciate your trust in us and look ahead to support your IT needs in the coming year 2025. \r\n\r\n     With best regards \r\n \r\n🎄UNITY SERVICES🎅\r\n', 1735054874, 1735054874),
(4, '676f7514105c8', 69, 'new year', 'Thank you! I wish you a very happy new year as well. May the year ahead be filled with joy, success, and everything you hope for.', 1735357716, 1735357716),
(5, '676f752a5743e', 69, 'new years', 'Thank you! I wish you a very happy new year as well. May the year ahead be filled with joy, success, and everything you hope for.', 1735357738, 1735357738),
(6, '69327146c3991', 2, 'MQ TeCh Guru', 'MQ Tech guru caption.', 1764913478, 1764913478);

-- --------------------------------------------------------

--
-- Table structure for table `sp_coinpayments_history`
--

CREATE TABLE `sp_coinpayments_history` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `user` int(11) DEFAULT NULL,
  `plan_id` int(11) DEFAULT NULL,
  `plan_by` int(11) DEFAULT NULL,
  `txn_id` varchar(255) DEFAULT NULL,
  `coin_amount` float DEFAULT NULL,
  `amount` float DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_country`
--

CREATE TABLE `sp_country` (
  `id` int(11) NOT NULL,
  `id_oprate` int(11) NOT NULL,
  `country_name` text NOT NULL,
  `short_code` text NOT NULL,
  `mobile_code` int(11) NOT NULL,
  `country_code` int(11) NOT NULL,
  `flag_url` text NOT NULL,
  `active` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `sp_country`
--

INSERT INTO `sp_country` (`id`, `id_oprate`, `country_name`, `short_code`, `mobile_code`, `country_code`, `flag_url`, `active`) VALUES
(1, 0, 'Russian Federation', 'RU', 7, 0, 'panding', 1),
(2, 2, 'Kazakhstan', 'KZ', 77, 0, 'panding', 1),
(3, 3, 'China', 'CN', 86, 0, 'panding', 1),
(4, 1, 'Ukraine', 'UA', 380, 0, 'panding', 1),
(5, 187, 'USA', 'US', 1, 0, 'panding', 1),
(6, 7, 'Malaysia', 'MY', 60, 0, 'panding', 1),
(7, 6, 'Indonesia', 'ID', 62, 0, 'panding', 1),
(8, 4, 'Philippines', 'PH', 63, 0, 'panding', 1),
(9, 5, 'Myanmar', 'MM', 95, 0, 'panding', 1),
(10, 10, 'Vietnam', 'VN', 84, 0, 'panding', 1),
(11, 32, 'Romania', 'RO', 40, 0, 'panding', 1),
(12, 15, 'Poland', 'PL', 48, 0, 'panding', 1),
(13, 36, 'Canada', 'CA', 1, 0, 'panding', 1),
(14, 22, 'India', 'IN', 91, 0, 'panding', 1),
(15, 147, 'Zambia', 'ZM', 260, 0, 'panding', 1),
(16, 66, 'Pakistan', 'PK', 92, 0, 'panding', 1),
(17, 60, 'Bangladesh', 'BD', 880, 0, 'panding', 1),
(18, 54, 'Mexico', 'MX', 52, 0, 'panding', 1),
(19, 24, 'Cambodia', 'KH', 855, 0, 'panding', 1),
(20, 90, 'Nicaragua', 'NI', 505, 0, 'panding', 1),
(21, 8, 'Kenya', 'KE', 254, 0, 'panding', 1),
(22, 11, 'Kyrgyzstan', 'KG', 996, 0, 'panding', 1),
(23, 13, 'Israel', 'IL', 972, 0, 'panding', 1),
(24, 14, 'Hong Kong', 'HK', 852, 0, 'panding', 1),
(25, 16, 'United KingdomEngland', 'GB', 44, 0, 'panding', 1),
(26, 17, 'Madagascar', 'MG', 261, 0, 'panding', 1),
(27, 150, 'Congo', 'CG', 242, 0, 'panding', 1),
(28, 19, 'Nigeria', 'NG', 234, 0, 'panding', 1),
(29, 20, 'Macao', 'MO', 853, 0, 'panding', 1),
(30, 21, 'Egypt', 'EG', 20, 0, 'panding', 1),
(31, 23, 'Ireland', 'IE', 353, 0, 'panding', 1),
(32, 25, 'Laos', 'LA', 856, 0, 'panding', 1),
(33, 26, 'Haiti', 'HT', 509, 0, 'panding', 1),
(34, 27, 'Côte d\'Ivoire', 'CI', 225, 0, 'panding', 1),
(35, 28, 'Gambia', 'GM', 220, 0, 'panding', 1),
(36, 29, 'Serbia', 'RS', 381, 0, 'panding', 1),
(37, 30, 'Yemen', 'YE', 967, 0, 'panding', 1),
(38, 31, 'South Africa', 'ZA', 27, 0, 'panding', 1),
(39, 33, 'Colombia', 'CO', 57, 0, 'panding', 1),
(40, 34, 'Estonia', 'EE', 372, 0, 'panding', 1),
(41, 35, 'Azerbaijan', 'AZ', 994, 0, 'panding', 1),
(42, 37, 'Morocco', 'MA', 212, 0, 'panding', 1),
(43, 38, 'Ghana', 'GH', 233, 0, 'panding', 1),
(44, 39, 'Argentina', 'AR', 54, 0, 'panding', 1),
(45, 40, 'Uzbekistan', 'UZ', 998, 0, 'panding', 1),
(46, 41, 'Cameroon', 'CM', 237, 0, 'panding', 1),
(47, 42, 'Chad', 'TD', 235, 0, 'panding', 1),
(48, 43, 'Germany', 'DE', 49, 0, 'panding', 1),
(49, 44, 'Lithuania', 'LT', 370, 0, 'panding', 1),
(50, 45, 'Croatia', 'HR', 385, 0, 'panding', 1),
(51, 46, 'Sweden', 'SE', 46, 0, 'panding', 1),
(52, 47, 'Iraq', 'IQ', 964, 0, 'panding', 1),
(53, 48, 'Netherlands', 'NL', 31, 0, 'panding', 1),
(54, 49, 'Latvia', 'LV', 371, 0, 'panding', 1),
(55, 50, 'Austria', 'AT', 43, 0, 'panding', 1),
(56, 51, 'Belarus', 'BY', 375, 0, 'panding', 1),
(57, 52, 'Thailand', 'TH', 66, 0, 'panding', 1),
(58, 53, 'Saudi Arabia', 'SA', 966, 0, 'panding', 1),
(59, 55, 'Taiwan Province of China', 'TW', 886, 0, 'panding', 1),
(60, 56, 'Spain', 'ES', 34, 0, 'panding', 1),
(61, 57, 'Iran', 'IR', 98, 0, 'panding', 1),
(62, 58, 'Algeria', 'DZ', 213, 0, 'panding', 1),
(63, 59, 'Slovenia', 'SI', 386, 0, 'panding', 1),
(64, 61, 'Senegal', 'SN', 221, 0, 'panding', 1),
(65, 62, 'Turkey', 'TR', 90, 0, 'panding', 1),
(66, 63, 'Czechia', 'CZ', 420, 0, 'panding', 1),
(67, 64, 'Sri Lanka', 'LK', 94, 0, 'panding', 1),
(68, 65, 'Peru', 'PE', 51, 0, 'panding', 1),
(69, 67, 'New Zealand', 'NZ', 64, 0, 'panding', 1),
(70, 68, 'Guinea', 'GN', 224, 0, 'panding', 1),
(71, 69, 'Mali', 'ML', 223, 0, 'panding', 1),
(72, 70, 'Venezuela', 'VE', 58, 0, 'panding', 1),
(73, 71, 'Ethiopia', 'ET', 251, 0, 'panding', 1),
(74, 72, 'Mongolia', 'MN', 976, 0, 'panding', 1),
(75, 73, 'Brazil', 'BR', 55, 0, 'panding', 1),
(76, 74, 'Afghanistan', 'AF', 93, 0, 'panding', 1),
(77, 75, 'Uganda', 'UG', 256, 0, 'panding', 1),
(78, 76, 'Angola', 'AO', 244, 0, 'panding', 1),
(79, 77, 'Cyprus', 'CY', 357, 0, 'panding', 1),
(80, 78, 'France', 'FR', 33, 0, 'panding', 1),
(81, 79, 'Papua New Guinea', 'PG', 675, 0, 'panding', 1),
(82, 80, 'Mozambique', 'MZ', 258, 0, 'panding', 1),
(83, 81, 'Nepal', 'NP', 977, 0, 'panding', 1),
(84, 82, 'Belgium', 'BE', 32, 0, 'panding', 1),
(85, 83, 'Bulgaria', 'BG', 359, 0, 'panding', 1),
(86, 84, 'Hungary', 'HU', 36, 0, 'panding', 1),
(87, 85, 'Moldova', 'MD', 373, 0, 'panding', 1),
(88, 86, 'Italy', 'IT', 39, 0, 'panding', 1),
(89, 87, 'Paraguay', 'PY', 595, 0, 'panding', 1),
(90, 88, 'Honduras', 'HN', 504, 0, 'panding', 1),
(91, 89, 'Tunisia', 'TN', 216, 0, 'panding', 1),
(92, 149, 'Somalia', 'SO', 252, 0, 'panding', 1),
(93, 168, 'TimorLeste', 'TL', 670, 0, 'panding', 1),
(94, 92, 'Bolivia', 'BO', 591, 0, 'panding', 1),
(95, 93, 'Costa Rica', 'CR', 506, 0, 'panding', 1),
(96, 94, 'Guatemala', 'GT', 502, 0, 'panding', 1),
(97, 95, 'United Arab Emirates', 'AE', 966, 0, 'panding', 1),
(98, 96, 'Zimbabwe', 'ZW', 263, 0, 'panding', 1),
(99, 97, 'Puerto Rico', 'PR', 1787, 0, 'panding', 1),
(100, 98, 'Sudan', 'SD', 249, 0, 'panding', 1),
(101, 99, 'Togo', 'TG', 228, 0, 'panding', 1),
(102, 18, 'Democratic Republic of the Congo', 'CD', 243, 0, 'panding', 1),
(103, 155, 'Albania', 'AL', 355, 0, 'panding', 1),
(104, 179, 'American Samoa', 'AS', 1684, 0, 'panding', 1),
(105, 169, 'Antigua and Barbuda', 'AG', 1268, 0, 'panding', 1),
(106, 148, 'Armenia', 'AM', 374, 0, 'panding', 1),
(107, 175, 'Australia', 'AU', 61, 0, 'panding', 1),
(108, 122, 'Bahamas', 'BS', 1242, 0, 'panding', 1),
(109, 145, 'Bahrain', 'BH', 973, 0, 'panding', 1),
(110, 118, 'Barbados', 'BB', 1246, 0, 'panding', 1),
(111, 124, 'Belize', 'BZ', 501, 0, 'panding', 1),
(112, 120, 'Benin', 'BJ', 229, 0, 'panding', 1),
(113, 158, 'Bhutan', 'BT', 974, 0, 'panding', 1),
(114, 108, 'Bosnia and Herzegovina', 'BA', 387, 0, 'panding', 1),
(115, 123, 'Botswana', 'BW', 267, 0, 'panding', 1),
(116, 152, 'Burkina Faso', 'BF', 226, 0, 'panding', 1),
(117, 119, 'Burundi', 'BI', 257, 0, 'panding', 1),
(118, 186, 'Cabo Verde', 'CV', 238, 0, 'panding', 1),
(119, 125, 'Central African Republic', 'CF', 236, 0, 'panding', 1),
(120, 151, 'Chile', 'CL', 56, 0, 'panding', 1),
(121, 133, 'Comoros', 'KM', 269, 0, 'panding', 1),
(122, 113, 'Cuba', 'CU', 53, 0, 'panding', 1),
(123, 206, 'Denmark', 'DK', 45, 0, 'panding', 1),
(124, 109, 'Dominican Republic', 'DO', 1849, 0, 'panding', 1),
(125, 105, 'Ecuador', 'EC', 593, 0, 'panding', 1),
(126, 101, 'El Salvador', 'SV', 503, 0, 'panding', 1),
(127, 167, 'Equatorial Guinea', 'GQ', 240, 0, 'panding', 1),
(128, 214, 'Faroe Islands', 'FO', 298, 0, 'panding', 1),
(129, 163, 'Finland', 'FI', 358, 0, 'panding', 1),
(130, 162, 'French Guiana', 'GF', 594, 0, 'panding', 1),
(131, 154, 'Gabon', 'GA', 241, 0, 'panding', 1),
(132, 128, 'Georgia', 'GE', 995, 0, 'panding', 1),
(133, 129, 'Greece', 'GR', 30, 0, 'panding', 1),
(134, 127, 'Grenada', 'GD', 1473, 0, 'panding', 1),
(135, 160, 'Guadeloupe', 'GP', 590, 0, 'panding', 1),
(136, 227, 'GuineaBissau', 'GW', 245, 0, 'panding', 1),
(137, 131, 'Guyana', 'GY', 592, 0, 'panding', 1),
(138, 103, 'Jamaica', 'JM', 1876, 0, 'panding', 1),
(139, 116, 'Jordan', 'JO', 962, 0, 'panding', 1),
(140, 100, 'Kuwait', 'KW', 965, 0, 'panding', 1),
(141, 153, 'Lebanon', 'LB', 961, 0, 'panding', 1),
(142, 136, 'Lesotho', 'LS', 266, 0, 'panding', 1),
(143, 135, 'Liberia', 'LR', 231, 0, 'panding', 1),
(144, 165, 'Luxembourg', 'LU', 352, 0, 'panding', 1),
(145, 137, 'Malawi', 'MW', 265, 0, 'panding', 1),
(146, 159, 'Maldives', 'MV', 960, 0, 'panding', 1),
(147, 244, 'Martinique', 'MQ', 596, 0, 'panding', 1),
(148, 114, 'Mauritania', 'MR', 222, 0, 'panding', 1),
(149, 157, 'Mauritius', 'MU', 230, 0, 'panding', 1),
(150, 138, 'Namibia', 'NA', 264, 0, 'panding', 1),
(151, 185, 'New Caledonia', 'NC', 687, 0, 'panding', 1),
(152, 139, 'Niger', 'NE', 227, 0, 'panding', 1),
(153, 174, 'Norway', 'NO', 47, 0, 'panding', 1),
(154, 107, 'Oman', 'OM', 968, 0, 'panding', 1),
(155, 117, 'Portugal', 'PT', 351, 0, 'panding', 1),
(156, 111, 'Qatar', 'QA', 974, 0, 'panding', 1),
(157, 140, 'Rwanda', 'RW', 250, 0, 'panding', 1),
(158, 196, 'Singapore', 'SG', 65, 0, 'panding', 1),
(159, 141, 'Slovakia', 'SK', 421, 0, 'panding', 1),
(160, 272, 'Solomon Islands', 'SB', 677, 0, 'panding', 1),
(161, 142, 'Suriname', 'SR', 597, 0, 'panding', 1),
(162, 173, 'Switzerland', 'CH', 41, 0, 'panding', 1),
(163, 143, 'Tajikistan', 'TJ', 992, 0, 'panding', 1),
(164, 104, 'Trinidad and Tobago', 'TT', 1868, 0, 'panding', 1),
(165, 161, 'Turkmenistan', 'TM', 993, 0, 'panding', 1),
(166, 282, 'Turks and Caicos Islands', 'TC', 1649, 0, 'panding', 1),
(167, 156, 'Uruguay', 'UY', 598, 0, 'panding', 1),
(168, 296, 'Korea Republic of', 'KR', 82, 0, 'panding', 1),
(169, 102, 'Libya', 'LY', 218, 0, 'panding', 1),
(170, 183, 'North Macedonia', 'MK', 389, 0, 'panding', 1),
(171, 134, 'Saint Kitts and Nevis', 'KN', 1869, 0, 'panding', 1),
(172, 164, 'Saint Lucia', 'LC', 1758, 0, 'panding', 1),
(173, 166, 'Saint Vincent and the Grenadines', 'VC', 1784, 0, 'panding', 1),
(174, 110, 'Syria', 'SY', 963, 0, 'panding', 1),
(175, 9, 'Tanzania', 'TZ', 255, 0, 'panding', 1),
(176, 106, 'Swaziland', 'SZ', 41, 0, 'panding', 1),
(177, 112, 'Panama', 'PA', 507, 0, 'panding', 1),
(178, 115, 'Sierra Leone', 'SL', 232, 0, 'panding', 1),
(179, 319, 'Runion', 'RE', 262, 0, 'panding', 1),
(180, 177, 'Republic of South Sudan', 'SS', 211, 0, 'panding', 1),
(181, 132, 'Iceland', 'IS', 354, 0, 'panding', 1);

-- --------------------------------------------------------

--
-- Table structure for table `sp_coupons`
--

CREATE TABLE `sp_coupons` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `code` varchar(32) DEFAULT NULL,
  `by` int(11) DEFAULT 1,
  `price` float DEFAULT NULL,
  `expiration_date` int(11) DEFAULT NULL,
  `plans` text DEFAULT NULL,
  `status` int(11) DEFAULT 1,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_faqs`
--

CREATE TABLE `sp_faqs` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `status` int(1) DEFAULT 1,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_faqs`
--

INSERT INTO `sp_faqs` (`id`, `ids`, `title`, `slug`, `content`, `status`, `changed`, `created`) VALUES
(2, '6960eade5c72a', 'What is WAPPBUZZ?', NULL, 'WAPPBUZZ is a WhatsApp automation system that allows you to send messages automatically using APIs.', 1, 1767959549, 1767959262),
(3, '6960eaf33f5c8', 'Is WAPPBUZZ an official WhatsApp API?', NULL, 'No, WAPPBUZZ works on WhatsApp Web automation. It is not the official Meta WhatsApp Business API.', 1, 1767959563, 1767959283),
(4, '6960eb07e4a83', 'Do I need WhatsApp Business to use WAPPBUZZ?', NULL, 'No, you can use either normal WhatsApp or WhatsApp Business.', 1, 1767959578, 1767959303),
(5, '6960eb263105e', 'Can I connect multiple WhatsApp numbers?', NULL, 'Yes, you can create multiple instances and connect multiple WhatsApp numbers.', 1, 1767959334, 1767959334),
(6, '6960eb3527e48', 'Can I send images, videos, and documents?', NULL, 'Yes, WAPPBUZZ supports sending media files along with text messages.', 1, 1767959601, 1767959349),
(7, '6960eb4d33940', 'Does WAPPBUZZ support auto-reply and chatbot?', NULL, 'Yes, it supports auto-reply rules and basic chatbot features.', 1, 1767959613, 1767959373),
(8, '6960eb8ec1720', 'Is bulk messaging safe?', NULL, 'It is safe if you send messages with limits and avoid spam. Heavy spamming may block your number. for more info You can check MQ TECH GURU youtube channel. https://www.youtube.com/@MQTechGuru ', 1, 1767959976, 1767959438),
(9, '6960ebe716e37', 'Can I install WAPPBUZZ on my own server?', NULL, 'Yes, WAPPBUZZ can be installed on your own VPS or hosting server (self-hosted).', 1, 1767959527, 1767959527);

-- --------------------------------------------------------

--
-- Table structure for table `sp_files`
--

CREATE TABLE `sp_files` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` mediumtext DEFAULT NULL,
  `is_folder` int(1) NOT NULL DEFAULT 0,
  `pid` int(11) DEFAULT 0,
  `team_id` int(11) DEFAULT NULL,
  `name` mediumtext DEFAULT NULL,
  `file` mediumtext DEFAULT NULL,
  `type` mediumtext DEFAULT NULL,
  `extension` mediumtext DEFAULT NULL,
  `detect` text DEFAULT NULL,
  `size` float DEFAULT NULL,
  `is_image` int(11) DEFAULT NULL,
  `width` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `note` mediumtext DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_files`
--

INSERT INTO `sp_files` (`id`, `ids`, `is_folder`, `pid`, `team_id`, `name`, `file`, `type`, `extension`, `detect`, `size`, `is_image`, `width`, `height`, `note`, `created`) VALUES
(144, '69328d5bc581f', 0, 0, 6, '2001.png', 'uploads/1764920667_50d9dc7cdaa4b8763240.png', 'image/png', 'png', 'image', 944865, 1, 1429, 2000, NULL, 1764920667),
(99, '670a6182cdbf4', 0, 0, 25, 'Dark Brown Modern Navratri Festival Special Offer Instagram Story.png', 'uploads/1728733570_4f68ef2a106a941e421f.png', 'image/png', 'png', 'image', 1818080, 1, 1080, 1920, NULL, 1728733570),
(106, '67120d42d5f3a', 0, 0, 64, 'logo.png', 'uploads/1729236290_0d18beabb3099aa0bb10.png', 'image/png', 'png', 'image', 11744, 1, 400, 165, NULL, 1729236290),
(107, '67120d715f4ab', 0, 0, 64, 'Orange_Modern_Technology_and_Software_Company_Logo-removebg-preview.png', 'uploads/1729236337_4010978912ad4a4d7cb1.png', 'image/png', 'png', 'image', 35663, 1, 500, 500, NULL, 1729236337),
(108, '676931a8c9f78', 1, 0, 1, 'Icons', NULL, NULL, NULL, 'folder', NULL, NULL, NULL, NULL, NULL, 1734947240),
(140, '692f34130efa7', 0, 108, 1, 'MQ TECH GURU (512 x 512 px).png', 'uploads/1764701203_ae6f00a4951ee7867494.png', 'image/png', 'png', 'image', 131240, 1, 512, 512, NULL, 1764701203),
(141, '693030c6943c6', 0, 0, 2, 'social-media-6734382_1280.png', 'uploads/1764765894_cc08eccb3d42c7353aab.png', 'image/png', 'png', 'image', 231068, 1, 1187, 1280, NULL, 1764765894),
(119, '676a16e585d71', 0, 0, 69, 'MONITOR.jpg', 'uploads/1735005925_5d97c5b46a391d1c5a48.jpg', 'image/jpeg', 'jpg', 'image', 162556, 1, 1080, 608, NULL, 1735005925),
(139, '676fd7feedb21', 0, 0, 69, 'sun rais.jpg', 'uploads/1735383038_259346452cba54044dc6.jpg', 'image/jpeg', 'jpg', 'image', 41086, 1, 814, 360, NULL, 1735383038),
(116, '676978ada76e1', 0, 0, 69, 'WhatsApp Image 2024-12-23 at 20.19.59_922381f1.jpg', 'uploads/1734965421_e8aae28804098950cd10.jpg', 'image/jpeg', 'jpg', 'image', 75310, 1, 750, 370, NULL, 1734965421),
(117, '676979e981caa', 0, 0, 69, 'WhatsApp Image 2024-12-23 at 20.24.43_ce416545.jpg', 'uploads/1734965737_49eadbeeda33a698fe7f.jpg', 'image/jpeg', 'jpg', 'image', 30816, 1, 540, 360, NULL, 1734965737),
(133, '676d6f969074a', 0, 0, 69, 'UNITY SERVICES (4).png', 'uploads/1735225238_475d4aa6774ed0266aa8.png', 'image/png', 'png', 'image', 398992, 1, 750, 370, NULL, 1735225238),
(121, '676a17d69648c', 0, 0, 69, 'cctv.jpg', 'uploads/1735006166_2be6de0795e50a14aa01.jpg', 'image/jpeg', 'jpg', 'image', 65301, 1, 1280, 560, NULL, 1735006166),
(122, '676a195949d05', 0, 0, 69, 'slider2.jpg', 'uploads/1735006553_7e5cad7633ebf26e219d.jpg', 'image/jpeg', 'jpg', 'image', 114511, 1, 827, 440, NULL, 1735006553),
(123, '676a1aebf30c4', 0, 0, 69, 'Inverter-Buying-Guide.jpg', 'uploads/1735006955_aaa47cb87e8ab2c556b5.jpg', 'image/jpeg', 'jpg', 'image', 101497, 1, 1200, 628, NULL, 1735006955),
(134, '676d7074db54d', 0, 0, 69, 'list-google-office.jpg', 'uploads/1735225460_5e7cc1882cd9ac8f5866.jpg', 'image/jpeg', 'jpg', 'image', 31008, 1, 1024, 468, NULL, 1735225460),
(138, '676fd696a99ff', 0, 0, 69, 'Untitled design (6).png', 'uploads/1735382678_f01c0195aff64c57ed8c.png', 'image/png', 'png', 'image', 111011, 1, 750, 370, NULL, 1735382678),
(137, '676f79a11de84', 0, 0, 69, 'Untitled design (4).png', 'uploads/1735358881_db282c240fea1e0d4711.png', 'image/png', 'png', 'image', 180607, 1, 750, 370, NULL, 1735358881),
(129, '676d6b120145a', 0, 0, 69, 'Untitled design (2).png', 'uploads/1735224082_e6225a76ead682dd6560.png', 'image/png', 'png', 'image', 175437, 1, 750, 370, NULL, 1735224082),
(131, '676d6d4bdc558', 0, 0, 69, 'UNITY SERVICES (2).png', 'uploads/1735224651_abd0613de2807ed523b7.png', 'image/png', 'png', 'image', 39940, 1, 750, 370, NULL, 1735224651),
(145, '6952b06e65298', 0, 0, 10, '520_Banner_14.png', 'uploads/1767026798_bc0efef68da5fc2192f0.png', 'image/png', 'png', 'image', 184303, 1, 590, 300, NULL, 1767026798),
(146, '695f3c2af2be7', 0, 0, 2, 'ZEBRONICS (121700695) - UltraViewer 2025-09-29 12-17-59.mp4', 'uploads/1767849002_ddd0b7dbc9fa9176a1f2.mp4', 'video/mp4', 'mp4', 'video', 3210490, 0, 0, 0, NULL, 1767849002),
(151, '6960ed429fabe', 1, 0, 2, 'Icon', NULL, NULL, NULL, 'folder', NULL, NULL, NULL, NULL, NULL, 1767959874),
(153, '6960f14df381b', 0, 151, 2, 'WAPPBUZZ1.png', 'uploads/1767960909_a24e24ab4d3eeb0753d2.png', 'image/png', 'png', 'image', 62632, 0, 1280, 720, NULL, 1767960909),
(149, '695f3fcc9c0d2', 0, 0, 2, 'WhatsApp Audio 2024-12-29 at 8.55.43 PM.ogg', 'uploads/1767849932_4bdb24de12a18348f371.ogg', 'audio/ogg', 'ogg', 'audio', 320831, 0, 0, 0, NULL, 1767849932),
(150, '695f415c56d41', 0, 0, 2, 'handwriting_20251216_102923_via_10015_io.pdf', 'uploads/1767850332_e8cc9d8be985b7347181.pdf', 'application/pdf', 'pdf', 'pdf', 56258, 0, 0, 0, NULL, 1767850332);

-- --------------------------------------------------------

--
-- Table structure for table `sp_groups`
--

CREATE TABLE `sp_groups` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_language`
--

CREATE TABLE `sp_language` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `slug` varchar(32) DEFAULT NULL,
  `text` text DEFAULT NULL,
  `custom` int(1) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_language`
--

INSERT INTO `sp_language` (`id`, `ids`, `code`, `slug`, `text`, `custom`) VALUES
(19207, '670967a5d34e0', 'en', 'caf8f660be1d00c3e463ee662d32a366', 'Wzdark', 0),
(19208, '670967a5d35ed', 'en', '3eb56bb54318230fa22aae5d5d6cb0a3', 'Wzlight', 0),
(19206, '670967a5d33d0', 'en', '9fcf7988e27e866c3565b63e2a6914b2', 'It can be used to generate high-quality content for bulk message content with captions as well as image. You can free up valuable time to focus on other essential tasks', 0),
(19205, '670967a5d32be', 'en', '9559b576fbbfe437c841088a7b45eba3', 'Open AI', 0),
(19204, '670967a5d31a3', 'en', '94ace2663683c7f24bb159cd84c2fc09', 'Create, upload, moving as well as deleting files, and folders.You can edit and enhance your photo with Image Editor which is integrated with our platform.', 0),
(19203, '670967a5d3090', 'en', '37b7efc97f55139b8490d38e89e5c2cb', 'It allows you to download a list of all the participants in a group chat or a broadcast list. This feature is particularly useful for businesses and organizations.', 0),
(19202, '670967a5d2f7e', 'en', '5ab9ddb188cebf7d613f94007c08b5d2', 'Foster meaningful conversations and build a loyal community by engaging with your audience on the most widely-used messaging platform in the world.', 0),
(19200, '670967a5d2d4a', 'en', '665e3d4ea26b5d59f6bbbab1ee40bfb8', 'Manage contact', 0),
(19201, '670967a5d2e60', 'en', '798ea76481eb1692c03bba999a13c33f', 'It can be added manually by entering phone numbers, or it can be imported from a CSV file. It is organized into groups to make it easier to send targeted messages to specific groups of people.', 0),
(19199, '670967a5d2c3a', 'en', '6f9615a8ac35ab1e2f00b306ff4f8ad3', 'Experience the convenience of utilizing different media formats, like images, audio, and text, to create engaging and impactful messages using our platform.', 0),
(19198, '670967a5d2b28', 'en', '9a67b444c5d118449c6082caf0cab390', 'Multiple message types', 0),
(19196, '670967a5d28f4', 'en', '1b82441578b9dd5ee94345165490fb52', 'Bulk WhatsApp Messages', 0),
(19197, '670967a5d2a05', 'en', '9610b9fe067984b31da0f18418ecb76a', 'Saving time and effort in sending the same message to multiple recipients individually and can be an effective way to communicate with a large group of people in a quick and efficient manner', 0),
(19195, '670967a5d27e4', 'en', 'c33cb35de2959ff20dad3387deb7824f', 'Chatbots can help to improve customer service, reduce costs, maintain consistency, increase engagement and conversion rates, and collect valuable data in messaging systems.', 0),
(19194, '670967a5d26d1', 'en', 'a71f196be323d15807ef55cf9879dca8', 'Include chatbots or other automated response features that can respond to customer messages automatically. It helps businesses provide quick and efficient customer support.', 0),
(19193, '670967a5d25b2', 'en', '07ee91f880795009a50214df300d701a', 'Automated Responses', 0),
(19192, '670967a5d24a3', 'en', 'f652d409d735472f11851da9698eb385', 'Take advantage of this feature to decrease the likelihood of account suspension, enhance message limits, as well as evaluate the efficiency of your messages', 0),
(19191, '670967a5d2393', 'en', '706d38216d0291238c5e47b1109d44ea', 'Rotate Accounts', 0),
(19190, '670967a5d2268', 'en', '69fbebb6f3ee35dc1f7f9c62751dcfdc', 'Send messages in bulk to multiple recipients at once. This can be useful for sending promotions, announcements, or updates to a large group of customers', 0),
(19189, '670967a5d2159', 'en', '92406355e00c58c8b12524873c84adf0', 'All you need for a WhatsApp Marketing tool', 0),
(19186, '670967a5d1e23', 'en', '5799419308504ac51e21078e644562a7', 'Saving Time', 0),
(19187, '670967a5d1f3b', 'en', '4b1f74dfa3e756d5022a13d5c8345258', 'Rotate Between Multi-Accounts', 0),
(19188, '670967a5d204b', 'en', 'fad95fed35baff7f1d93b4af5c64a9f8', 'SpinTax Capability', 0),
(19183, '670967a5d1ac6', 'en', 'a8abecb2d83f9a0006cdcb8e4669ce25', 'File Manager', 0),
(19184, '670967a5d1be7', 'en', '211fd4843acc1214fdce996e7a5fdfc2', 'Variables In The Message', 0),
(19185, '670967a5d1cfd', 'en', '2b69032ea36626a737438ed001ced720', 'Safe and Secure', 0),
(19182, '670967a5d19b7', 'en', '3ae544ee3ae7fb448b0307a1f91e5f3f', 'Export Participants', 0),
(19180, '670967a5d178e', 'en', '970618953b36d2dfc937e99498a6c47c', 'Button Template', 0),
(19181, '670967a5d18a8', 'en', 'b5e7344ea4170e74e704ff378417202c', 'List Message Template', 0),
(19179, '670967a5d1676', 'en', '40875e98d5606064278e60dee735136c', 'Bulk Messaging', 0),
(19178, '670967a5d155b', 'en', '375b34c38087f76cd8822043843d9c41', 'Unlock the full potential of the world\'s most popular messaging platform with our premium features, including bulk messaging, chatbot support, autoresponders, and much more!', 0),
(19177, '670967a5d144b', 'en', '4365a12b68b44070a11db1f59661a7cc', '#1 Bulk WhatsApp Marketing Tool & More', 0),
(19176, '670967a5d131d', 'en', '02d33f34b04bfa5634af0d524381eaa7', 'Helping you execute a comprehensive Whatsapp marketing plan, and manage your brands with our features to optimize performance on the WhatsApp platform', 0),
(19175, '670967a5d120d', 'en', 'c650e95d82f8111b82e8af09fd7392f8', 'Reaching millions and connecting instantly with your audience with experience the power of our WhatsApp Marketing platform', 0),
(19174, '670967a5d10fe', 'en', 'db98eff2ecaec4b863dcfa871894744c', 'Stacklight', 0),
(19172, '670967a5d0ed4', 'en', '5320722a805b8641157aa327a1bdf171', 'Fast, Efficient and Productive', 0),
(19173, '670967a5d0fef', 'en', 'ce9039a6db6e27c931ae75f5c0bf0849', 'Stackgo', 0),
(19171, '670967a5d0dc3', 'en', 'ee133306bb6c11638195017754599066', 'There is a solution that supports you make the most out of <br> your social media marketing campaigns and manage them with finesse.<br>Our platform can help simplify your work as well as improve your efficiency', 0),
(19169, '670967a5d0ba0', 'en', '281da33d7ab58c4125ea8fc92bf965f8', '+91 123 456 7890', 0),
(19170, '670967a5d0cb3', 'en', 'c91cc1f61600d3035c189c60f30fee2f', 'letstalk@example.com', 0),
(19167, '670967a5d0974', 'en', '93cd073b76a25f1a2016c82ac74016d1', 'Login & Signup with Facebook, Google, Twitter', 0),
(19168, '670967a5d0a83', 'en', '9c6bea81acbb783ec5e96ed1e224dbff', 'Fairground St. North Bergen, NJ', 0),
(19166, '670967a5d0865', 'en', '0a81414a79e9f53830aea176c499804f', 'File type: Photo, Video, PDF', 0),
(19164, '670967a5d0630', 'en', '1ab67f5e7ec1634687355a5eb6bda98c', 'Image Editor support', 0),
(19165, '670967a5d0746', 'en', '091c195b07f09674b5208c967a0f019a', 'Cloud import: Google Drive, Dropbox, One Drive', 0),
(19090, '670967a5cafa0', 'en', 'a2affc90760bca4736b33f79ee954dcd', '- Nev W.D95.', 0),
(19089, '670967a5cae85', 'en', '72175b7d12b99c58e6e963c1048bab05', 'Very well organized tool with stunning high quality design. Thank you so much!', 0),
(19088, '670967a5cad52', 'en', 'b9f331929adaa36ab1da1ef96db366fb', 'CEO & Founder, General Motors', 0),
(19087, '670967a5cac4c', 'en', 'd4c25034f4412ffa82b3388b8eddd773', '- Ara A.', 0),
(19086, '670967a5cab46', 'en', '36c04515577b0e9fd08dde32c0b4ca97', 'Easy scheduling, simple time saving and lots of features rich', 0),
(19085, '670967a5caa3d', 'en', 'ebf8d62feb8188b20a6f1b656ac537b1', 'Our customers love us!', 0),
(19084, '670967a5ca91b', 'en', 'd913a8dce67e7616c9f6633f7d0457d8', 'Our Happy Clients', 0),
(19083, '670967a5ca80d', 'en', 'c1f52fba179ff982b10e3881670b61ef', 'Buy Now', 0),
(19082, '670967a5ca6eb', 'en', 'fc2b9c465fcf3af8429152be64288754', '/ month', 0),
(19081, '670967a5ca5a8', 'en', 'df430c1374f6394e4da8223343b7d006', 'Most popular', 0),
(19080, '670967a5ca497', 'en', 'ee0d8fda371736eacf8ceefb5f54ec9f', 'Choose your plan', 0),
(19079, '670967a5ca384', 'en', '3795eec1e5ceb372d5a306a1079187d2', 'Max. file size: %sMB', 0),
(19078, '670967a5ca272', 'en', 'fdc71911b8f3fb9c7be5304416e52a90', 'Max. storage size: %sMB', 0),
(19077, '670967a5ca14a', 'en', 'c3d8baf1b9da3d6922aea0057717a0b7', 'Enter email', 0),
(19076, '670967a5ca020', 'en', '4da3ef41638d305c5b3990cd9c6217c7', 'Enter username', 0),
(19075, '670967a5c9f12', 'en', 'd9776f0775997b2e698c6975420b5c5d', 'Sign up', 0),
(19074, '670967a5c9df1', 'en', '83218ac34c1834c26781fe4bde918ee4', 'Welcome', 0),
(19073, '670967a5c9ce2', 'en', '7bc8b59e7896148c69baca0cc96a101b', 'Stackdark', 0),
(19072, '670967a5c9bce', 'en', '15cade843fae2cc59c730b5405c3f8ba', 'Incorrect or invalid activation code', 0),
(19071, '670967a5c9ab5', 'en', '997c5ccdc91b4acbbb6838d3a65323d3', 'Activation unsuccessful', 0),
(19070, '670967a5c9999', 'en', 'd0adce40bd8e821a11126aac2f65d139', 'Thank you for choosing us. Sign in and get started.', 0),
(19069, '670967a5c988a', 'en', 'cae480da29efbbe99296c99f17395440', 'Activation successful', 0),
(19068, '670967a5c977b', 'en', '1442ecba6ac5cec2f358204a6b00924a', 'Recent Post', 0),
(19067, '670967a5c9662', 'en', 'dd74e57951ff2d037b3f73f1fc2ee99d', 'No data not found', 0),
(19066, '670967a5c9541', 'en', 'c9b8bdd10fe20ae3b93cc16da8665127', 'To continue first verify it\'s you', 0),
(19065, '670967a5c9433', 'en', '9ec54ec336b65da6179cf750de33ecd7', 'Forgot Password', 0),
(19064, '670967a5c9323', 'en', '43340e6cc4e88197d57f8d6d5ea50a46', 'Read more', 0),
(19063, '670967a5c9205', 'en', '26281e11ede049523f09994700358bdc', 'The latest articles from our content team will help you update news and reports instantly.', 0),
(19062, '670967a5c90e8', 'en', 'cd2b2a58f695700cfae13b7b01a83ee7', 'Blog and stories', 0),
(19061, '670967a5c8fcf', 'en', 'bea8f626f1f03ba2034fd1b8b95be6dd', 'Getting more information about our platform that will help you get all benefits from us. These all questions are asked for the first time', 0),
(19060, '670967a5c8ebf', 'en', '5405d8a903c83e89cb649f1b518ef1be', 'Frequently Asked Questions', 0),
(19059, '670967a5c8da5', 'en', 'c4d10af08527a66f7861fde758bb1b17', 'Managing all of your accounts in groups saves you time', 0),
(19058, '670967a5c8c8b', 'en', '13ad99942684b6edc150dbd6f6a0a469', 'Fully integrated with image uploading and editing currently available', 0),
(19057, '670967a5c8b67', 'en', 'bb78ef11ae67d8357867c8040799f3a5', 'Easily add watermark to your images with intuitive interface', 0),
(19056, '670967a5c8a45', 'en', 'd6a008fe8c5c68e4341f9d4efa34a2f7', 'Social Media definitely has the power to reach millions of people all around the globe. We all looking for a way to have a bigger impact on social media and specially in less time.', 0),
(19055, '670967a5c8934', 'en', '3c456e07a816c7b1d80a5cd77b4285be', 'Extra core features', 0),
(19054, '670967a5c8823', 'en', '02fad6481966dfc75c9d2edac262c66e', 'Easily visualize all your scheduled posts, allowing you to review and fine-tune them before they go live. With a clear overview of your content plan, you can ensure consistency, creativity, and strategic alignment in every post.', 0),
(19053, '670967a5c8712', 'en', '2f1343bd9afb384bfe579ec7a805b9e4', 'Content Calendar', 0),
(19052, '670967a5c85f8', 'en', '41c377c92eb19995eecbadf436c6b590', 'Unlock the potential of your content with our advanced analytics and reporting tools. Delve into comprehensive data-driven insights that reveal the true impact of your campaigns. Discover what resonates with your audience, and optimize your content to expand your reach, nurture engagement, and ultimately drive sales.', 0),
(19051, '670967a5c84e7', 'en', '7fd7d9811d8b7b5d54476eed03e4b342', 'Measure and report', 0),
(19050, '670967a5c83d8', 'en', 'b70772150725ab03aa5b68084f51dec0', 'Manage your social media profiles like a professional with our advanced scheduling tools. Harness the power of distinctive platform features and strategies that will drive tangible outcomes. Now fueled by OpenAI for an enhanced experience!', 0),
(19049, '670967a5c82c6', 'en', '3ce5df68f4ae5c0d5d1e01be60d851b2', 'Visually Plan and Publish', 0),
(19048, '670967a5c81a8', 'en', 'd978aad878871ba304c7d57f6ecfe60b', 'Increase Your Online Business With Our Platform', 0),
(19047, '670967a5c809a', 'en', '7cea126639c940a885912d1650b58765', 'Bright Features', 0),
(19046, '670967a5c7f8a', 'en', '70009e3de8d63940511934c681f25af8', 'Get Started Free', 0),
(19045, '670967a5c7e64', 'en', 'b9fa8f7340647184b6ff4682275924b4', 'Take advantage of our free trial offer today, with no commitments or credit card required.', 0),
(19044, '670967a5c7d49', 'en', '191b476862fc32fc11776ab0b4655577', 'You can use our service straight from the web on all browsers. You don\'t need to download or install anything to enjoy our service', 0),
(19043, '670967a5c7c3a', 'en', '201a270789d732347b0b37cca26a3344', 'No Downloads', 0),
(19042, '670967a5c7b28', 'en', 'bc1245b2f0faffe8a704227745168e52', 'Bulk post scheduling makes daily posting effortless, you will know exactly how many and when posts will publish on your social media', 0),
(19041, '670967a5c7a0d', 'en', 'e451b50c078ec4e3a9ffd2b207b3a22f', 'Bulk Post', 0),
(19040, '670967a5c78f0', 'en', '1bc20a6b055d810db90d16f4be720ae3', 'You can see all your posts how it work and increase does. It will help you control your audiences and getting more target', 0),
(19039, '670967a5c77de', 'en', 'c9c583b621c1d898011cbb35a1165b74', 'Analytics Performance', 0),
(19038, '670967a5c76b1', 'en', 'f24a116be7893bed04cd0293825d3854', 'Select your date, time or whenever you want to publish on each your social accounts. A few clicks to complete and enjoy', 0),
(19037, '670967a5c759f', 'en', '454fdece7fe31da2e2981ee2c749aa46', 'Schedule Posts', 0),
(19036, '670967a5c748d', 'en', '411d4ef7988d1a4d0621c435f61aa0d5', 'All-in-one social media posting and scheduling tool', 0),
(19035, '670967a5c736f', 'en', 'c9813e6ea9072065e6f6ac19334214d1', 'Best Features', 0),
(19034, '670967a5c7247', 'en', '6ed4fa5895cbbbd4160046e83da795ee', 'Auto reposting', 0),
(19033, '670967a5c7135', 'en', 'c5bb3459d36b7752574b8d3d03500167', 'Group Manager', 0),
(19032, '670967a5c7024', 'en', '6e32e70e12af23c3885d7d031688fc4b', 'Support Media, Links & Text', 0),
(19031, '670967a5c6f01', 'en', 'a208e11159efe46646d2ae8039edf31b', 'Optimize Results', 0),
(19030, '670967a5c6df0', 'en', '929b311110fa64905f451e2df4484f6d', 'Preview Post', 0),
(19029, '670967a5c6cdf', 'en', '67929a59f2f08a70120f544ac56b0e70', 'Account Manager', 0),
(19028, '670967a5c6bcc', 'en', 'a8bd602f8161563eed6174a6699c7d5a', 'Multiple Accounts', 0),
(19027, '670967a5c6aa9', 'en', 'ee20bb60493f049175fc10c35acd2272', 'Watermark', 0),
(19026, '670967a5c698d', 'en', '271de35f9485f73c072a5a8fd2b59146', 'Image & Video Library', 0),
(19025, '670967a5c6865', 'en', 'f360819564d80c992c55dca59d577bd9', 'Save & Edit drafts', 0),
(19024, '670967a5c6739', 'en', '0c44cee2038a3602c1b84313cfbc3226', 'Save & Get Captions', 0),
(19023, '670967a5c6623', 'en', '136ecab02af4609dff99e67d365e8f5d', 'Integrate Scheduling Easily', 0),
(19022, '670967a5c650a', 'en', '0bf77e6998af756e49dcdae932dd65e6', 'Spintax', 0),
(19021, '670967a5c63e2', 'en', 'f5395c9793af8a11b406ca7c1ac70da9', 'Learn More', 0),
(19020, '670967a5c62a8', 'en', 'ba9af674d7308bf51761a4107d281d7f', 'Start trial now', 0),
(19019, '670967a5c6176', 'en', 'c0dc16afdf63867e1e729397474a630c', '#1 Marketing Platform For Social Network', 0),
(19018, '670967a5c6042', 'en', 'f7406bee204ddae9fe8de0e10108f8e8', 'Cookies related to marketing, e.g. newsletters, social media, etc', 0),
(19017, '670967a5c5f04', 'en', '7cb15e416d62919b1b40298324fbe30b', 'Marketing', 0),
(19016, '670967a5c5dcc', 'en', '99eb632a74373f6dc66501744fb12ac0', 'Cookies related to site visits, browser types, etc.', 0),
(19015, '670967a5c5c96', 'en', 'a768caa988605a2846599cf7e2d0c26a', 'Analytics', 0),
(19014, '670967a5c5b54', 'en', '767ab7b895af860a29f709f6ae17f4e8', 'These are cookies that are related to your site preferences, e.g. remembering your username, site colours, etc.', 0),
(19013, '670967a5c5a1b', 'en', '95a3793b9497a04308b0cb249e3cde62', 'Site Preferences', 0),
(19012, '670967a5c58d9', 'en', '1697b29e7be48a14f115a99f01570661', 'These are cookies that are essential for the website to work correctly.', 0),
(19011, '670967a5c5789', 'en', '5bd00e474b7ae27b8fa2e5cb77bb66f8', 'Necessary', 0),
(19010, '670967a5c5647', 'en', 'bb824554180e1f3145ada03ab32482de', 'Select cookies to accept', 0),
(19009, '670967a5c5505', 'en', 'ab066b3292d8ab61ef3b5c77169cdd19', 'More information', 0),
(19008, '670967a5c53b7', 'en', '7f528898e51b988dd770518511aff6dd', 'Customize cookies', 0),
(19007, '670967a5c5287', 'en', '43e99e83e1af8b98aaf4200599d6b6a1', 'Accept cookies', 0),
(19006, '670967a5c5153', 'en', 'c823b2e4d166d2f55b3516daac49dd25', 'We use cookies to ensure that we give you the best experience on our website. By clicking Accept or continuing to use our site, you consent to our use of cookies and our privacy policy. For more information, please read our privacy policy.', 0),
(19005, '670967a5c501d', 'en', '514cf7ff46d4ee73104d1ac4d92fd043', 'Cookies & Privacy', 0),
(19004, '670967a5c4efe', 'en', '0f6d0610f267e1ef5741f59b70162560', '© Copyright 2023. All Rights Reserved', 0),
(19003, '670967a5c4deb', 'en', 'f04d057fc0be6dfefc658320f5ebc875', 'Our channels', 0),
(19002, '670967a5c4cd8', 'en', '3b6c2b4caaf4f14f8d7feeddc4ac3f4d', 'Terms of Service', 0),
(19001, '670967a5c4bb3', 'en', 'f0fb2ced8aa0654a5f2ba7902d8883df', 'Quick Links', 0),
(19000, '670967a5c4aa3', 'en', '3a0c89d4f36e3f5ba1932526861f2fce', 'Helping you execute a comprehensive marketing plan, manage your brands by scheduling your posts to optimize performance on many social media platforms', 0),
(18999, '670967a5c4994', 'en', '3bbbad631029e3575da7a151bba4f37c', 'Log In', 0),
(18998, '670967a5c487d', 'en', 'd6b9ea32b921a9f56de32062ba4b94f3', 'Blogs', 0),
(18997, '670967a5c475e', 'en', 'ea7b1a57baf599d80888459ebf638b0f', 'Or login with', 0),
(18996, '670967a5c464b', 'en', '8458bad978f4fd6d6c7f8ec2ec0824b4', 'Forgot password?', 0),
(18995, '670967a5c4539', 'en', '878530871f0db73f004f5bd6591eeb76', 'Remember me', 0),
(18994, '670967a5c4416', 'en', 'c3098f14ba40a16bbf124c8f663fd5e7', 'Enter your Password', 0),
(18993, '670967a5c42e9', 'en', 'da988c0aa9f7d7c6748197581d52c13c', 'Enter your username or email', 0),
(18992, '670967a5c41ca', 'en', 'f655584d4e317626540a25c8a75cbd8b', 'Sign In To Your Account', 0),
(18990, '670967a5c3f67', 'en', '1ac4312c7f68a464862cfde0f86d2e74', '/month', 0),
(18991, '670967a5c40a8', 'en', '69a5af00de2c5efab02c93a5676e70a4', 'No support', 0),
(18989, '670967a5c3e27', 'en', '2cc1943d4c0b46bfcf503a75c44f988b', 'Popular', 0),
(18988, '670967a5c3cd0', 'en', 'e4e8a6172e340b2277786a7a5ecfec9c', 'Max file size', 0),
(18987, '670967a5c3b77', 'en', '1dcec2e42de4e80e05436f27df03adf2', 'Max storage size', 0),
(18986, '670967a5c3a4b', 'en', 'e37ba8b76fc5030ca2e096ccab5a1b12', 'Cloud import', 0),
(18985, '670967a5c391c', 'en', 'f9c3de2a5d1f1808c4a4b47a24b5e529', 'Features comparison', 0),
(18984, '670967a5c37ea', 'en', 'c4903c05b2ffab5f5889945dc7cb50c7', 'We offer competitive rates and pricing plans to help you find one that fits the needs and budget of your business.', 0),
(18983, '670967a5c36bd', 'en', 'e22ac25b066b201473de7aa700ef5d92', 'Pricing', 0),
(18982, '670967a5c3591', 'en', 'fce767202e978d246b5f0e32df3a8263', '%sMB', 0),
(18981, '670967a5c3459', 'en', 'f630065408022c49a34ec50008d83201', '%d Social Accounts', 0),
(18980, '670967a5c332b', 'en', 'a2589be9c58a4a1ab3e4b74b6277ecab', '%d accounts on each platform', 0),
(18979, '670967a5c31fc', 'en', '0c05ef65a0331ec895b582844ee44e22', 'Add up to %d social accounts', 0),
(18978, '670967a5c30cd', 'en', '9ef3de65c89b5c5d9a8e09b679d17956', 'Cloud import: ', 0),
(18977, '670967a5c2f95', 'en', '6d1aca006f702e5d9c7f42267736612b', 'The information below provides details about our privacy policy and we ask that you take the time to read it.', 0),
(18976, '670967a5c2e60', 'en', '9fc7db4a01a6f11eba471c6b7d5f627c', 'Get Start Now', 0),
(18975, '670967a5c2d31', 'en', 'f51d0fded8cf7acce5c8dfcea3adc371', 'Social Media Marketer', 0),
(18974, '670967a5c2bfb', 'en', 'ff17c3cff9869508d113659491835de1', 'Tudor Serea', 0),
(18973, '670967a5c2acb', 'en', '63a8164e73c56483dced9c995263c744', 'For anyone involved in creating and scheduling content on social media, this is a tool should not be missed.', 0),
(18972, '670967a5c299a', 'en', 'dd01002d93eab4d3e2c8decad40530f5', 'Effortless Content Generation', 0),
(18971, '670967a5c285d', 'en', '5fe01f00e39ca37d785b977c510fdd0c', 'Influencer', 0),
(18970, '670967a5c2735', 'en', '88c210629e5abcdcd60e7788ba3dfb45', 'Anete Lusina', 0),
(18969, '670967a5c260c', 'en', '3ebfb20ffe713f7476351456d1b9cbe6', 'Scheduling posts is an absolute breeze, effortlessly construct a post from a draft and schedule within seconds.', 0),
(18968, '670967a5c24d3', 'en', '85d331bb7d75eac9e30c10b2c87c3cb9', 'Visual calendar excellent', 0),
(18967, '670967a5c23a4', 'en', '8b69d2c8faf9005f38680709b1ceea35', 'Marketing Manager', 0),
(18966, '670967a5c225b', 'en', '0be65f0ab0fc94874e816fc76e085f6b', 'Scarlett D.', 0),
(18965, '670967a5c2130', 'en', 'db3d3ce0416a74bab93c685ad7975a2c', 'This platform is a wonderful tool as well as the service team is serious, professional and quickly.', 0),
(18964, '670967a5c1ffb', 'en', '375833a0776ac4d1c50fc8711c700a40', 'Good Services', 0),
(18963, '670967a5c1ed3', 'en', 'b84b9a8af6ff4cc07659d45cb2396388', 'SEO leader', 0),
(18962, '670967a5c1daa', 'en', 'd28b6bcf5dc560b9dd561ac70a171f28', 'Nev W.D95.', 0),
(18961, '670967a5c1c61', 'en', '4e8ec0734a0d07224b03866b2074f82f', 'This tool has made sharing our story and building our brand on social media so much easier.', 0),
(18960, '670967a5c1b35', 'en', '1334b1c6696044b362a939232342f964', 'Managing accounts easily', 0),
(18959, '670967a5c1a0c', 'en', '1616ba1f471a78cf0f2f7fc7951573bc', 'Product Designer', 0),
(18958, '670967a5c18da', 'en', 'e9c9fe6027165cc04f3f87268d357a8a', 'Ara A.', 0),
(18957, '670967a5c17b1', 'en', 'b071db91e5637786507d5bbfd37f748f', 'I\'m Very well organized tool with stunning high quality design. Amazing platform! Thank you so much!', 0),
(18956, '670967a5c1689', 'en', 'a867717d017b1507a707c87382b3c5a1', 'High quality design', 0),
(18955, '670967a5c1560', 'en', '58704222d488df613bce878f3a550742', 'Agency owner', 0),
(18953, '670967a5c1300', 'en', '6cf42c9b583192c0dfa70d4efc80a1e5', 'Innovative tool to enhance our content planning and creation processes for both our agency and clients.', 0),
(18954, '670967a5c142f', 'en', '748ffa4334e166713b965a0eeb4df760', 'David Nicolas', 0),
(18952, '670967a5c11d6', 'en', '33eef303d37ad8435518cd8391a3e67e', 'Exactly what I\'m looking for', 0),
(18951, '670967a5c10a3', 'en', '078e60b94b0d380dcdee0ec04e3b30f5', 'Our clients praise us for our great results, personable service and expert knowledge. Here are what just a few of them had to say.', 0),
(18950, '670967a5c0f6f', 'en', '1a8a71da99fb79e29304c4007c4344db', 'What our clients say', 0),
(18949, '670967a5c0e46', 'en', '27c5526c8757f9fca78049bac344a750', 'Enter confirm new password', 0),
(18948, '670967a5c0d0c', 'en', '9da5eb7c9dee339887bb5ef071ee9f47', 'Enter new password', 0),
(18947, '670967a5c0be5', 'en', '7bb9ad54ddb8de09bc1237e88b9df03d', 'Nearly there, just enter your new password.', 0),
(18946, '670967a5c0abd', 'en', 'db8e6b7258a91f0c2fcb48bc2f7131f0', 'Reset Your Password', 0),
(18945, '670967a5c0986', 'en', 'd67850bd126f070221dcfd5fa6317043', 'Sign Up', 0),
(18943, '670967a5c072c', 'en', '95d3fa6b9e69c588a333f4e78139a7cd', 'Enter your email', 0),
(18944, '670967a5c0855', 'en', 'a5f61298da21626d0f490ebd06ecd811', 'Don\'t have an account?', 0),
(18942, '670967a5c0601', 'en', '75dfc57f3805ffbd3291863b7a571953', 'Enter the email you registered to receive the activation email', 0),
(18941, '670967a5c04d4', 'en', '62be3f669d055ce44037d2a093f58595', 'Resend activation email', 0),
(18940, '670967a5c03aa', 'en', '1fcf49bc86614ff502b9ced185d17751', 'Go to Homepage', 0),
(18939, '670967a5c0282', 'en', '49eb46b1c384d3c46f404b548e804cf4', 'We think you just went to a page none-existing', 0),
(18938, '670967a5c014b', 'en', '36ccbbdbe43bc3038fe268a875ee25e0', 'Oops - Page not found!', 0),
(18936, '670967a5bfef8', 'en', '99dea78007133396a7b8ed70578ac6ae', 'Login', 0),
(18937, '670967a5c0020', 'en', '21bdc5689c12595ae14298354d5550d5', 'Already have an account?', 0),
(18935, '670967a5bfdc3', 'en', 'c43633d0b74dc644aff1ab3475cb41a9', 'Accept Terms & Conditions', 0),
(18931, '670967a5bf8fe', 'en', '80919be0413cba91ea1c240ca12ee13a', 'Signup', 0),
(18932, '670967a5bfa37', 'en', '294d17aae3165aaf965ba1c4970742b6', 'Let\'s get your account set up', 0),
(18933, '670967a5bfb61', 'en', '887f7db126221fe60d18c895d41dc8f6', 'Confirm Password', 0),
(18934, '670967a5bfc94', 'en', '44c68bed631ff6e62aecc4a4d32176e6', 'Select timezone', 0),
(18930, '670967a5bf7d3', 'en', '137350ad6ca2f902d1a6767398d34f4b', 'Manage your brands or viral business on social networks such as Facebook, Instagram, Twitter, and more.', 0),
(18929, '670967a5bf691', 'en', '76263a73755b75256f8fe003ed345b34', 'Fast, Efficient And Productive', 0),
(18928, '670967a5bf555', 'en', 'a83195ae7ba6504b1d241ed8931ba550', 'The following information is important as it provides an overview of our terms of services, which we recommend you review.', 0),
(18927, '670967a5bf429', 'en', '1d8cd2bfc6943dcf70236f7d351572a0', 'Terms & Conditions', 0),
(18926, '670967a5bf2fe', 'en', 'd1bcf746b412a77200967b9aa1d585c0', 'Stackmin', 0),
(18925, '670967a5bf1c4', 'en', '391fd96f850b19b139249a0f8ab2b79c', 'Whatsapp profiles', 0),
(18924, '670967a5bf09a', 'en', 'e84e8b9e66395bd583b6b6a9c2092344', 'Unsuccess', 0),
(18923, '670967a5bef6f', 'en', '710ec4ba78e6c0c25274243e62a452ff', 'Cannot connect to WhatsApp server. Please make sure the WhatsApp server running.', 0),
(18921, '670967a5bed08', 'en', 'c82e262b5e6b3d276f45dda845ece440', 'Re-connect with Whatsapp', 0),
(18922, '670967a5bee42', 'en', 'a3444ba2d5b2db40761635af56588433', 'Add Whatsapp profile', 0),
(18920, '670967a5bebda', 'en', '8f97a79a9a26f9ffc4df7b50e526ff36', 'If you don\'t see your profiles above, you might try to reconnect, re-accept all permissions, and ensure that you\'re logged in to the correct profile.', 0),
(18919, '670967a5beaad', 'en', '545a131bee12a6b67495831f8c41069e', 'Relogin', 0),
(18918, '670967a5be975', 'en', 'f1861ca59dcde83e1343d9fd2fc84d31', 'Limit number of accounts', 0),
(18917, '670967a5be84c', 'en', 'fae6456c5f106aaa7faf86167f8a9ade', 'Scan the QR Code on your Whatsapp app', 0),
(18916, '670967a5be722', 'en', '48ca5b42e8f175c97e2ec0f215d361ad', 'Instance ID:', 0),
(18915, '670967a5be5ea', 'en', '97c8b829f149178c211a9d479cb7ccfd', 'Add Whatsapp profiles', 0),
(18914, '670967a5be4c2', 'en', 'c7cc2890891d51b5ad371265b8e6b0af', 'You can only add up to %s Whatsapp profiles', 0),
(18913, '670967a5be399', 'en', '963ed9f668255428b92c68650d9b0386', 'Re-login required', 0),
(18912, '670967a5be25c', 'en', '498f79c4c5bbde77f1bceb6c86fd0f6d', 'Show', 0),
(18911, '670967a5be133', 'en', '62a5e490880a92eef74f167d9dc6dca0', 'Hide', 0),
(18910, '670967a5be00a', 'en', 'a34e73b6d1a2f6ac8006053940084f27', 'WhatsApp Server URL', 0),
(18909, '670967a5bdee1', 'en', 'dab6028c325f5841654fc314eb8dc3af', 'WhatsApp API Configuration', 0),
(18908, '670967a5bddae', 'en', '71acacaf0f456ea07cc1f065e48a32c9', 'Information WhatsApp account', 0),
(18907, '670967a5bdc85', 'en', '42ca94a8a3ae0b7af1cd7991c84c5aa6', 'WA Poll template', 0),
(18906, '670967a5bdb5b', 'en', '82364d25960ff10fa56278ed616fd715', 'Create interactive poll messages', 0),
(18905, '670967a5bda29', 'en', '1060848ff55c713880ed04a3ad07446e', 'Poll %s: Please enter display text', 0),
(18904, '670967a5bd8fe', 'en', '2b0268f82c4a8879ef2a10ebc505ab34', 'The type poll item incorrect', 0),
(18903, '670967a5bd7d3', 'en', '0316d2177410e2438c43a73584a0745d', 'Only up to 3 poll items allowed', 0),
(18902, '670967a5bd699', 'en', '297f704396d35441f421a8b1bcaecfa6', 'Add at least one poll item', 0),
(18901, '670967a5bd571', 'en', '737099f7ca367097f337889bec0b3000', 'Poll template name', 0),
(18900, '670967a5bd449', 'en', '19848e4df9fd1556a33c287bc7439f32', 'Send poll message', 0),
(18899, '670967a5bd31f', 'en', '29d26ee147c55b187b98bc20377196d5', '%d poll', 0),
(18898, '670967a5bd1ec', 'en', '95b3470284dedc88156adcaf81aa5311', 'Add new poll', 0),
(18897, '670967a5bd0af', 'en', '6193484c5eebeef0ff893c07567db608', 'quickReplyButton: Enter a message to quick reply for the poll', 0),
(18896, '670967a5bcf80', 'en', '581088c840354e89c79b0d7be48c00e9', 'UrlButton: Enter URL for the poll', 0),
(18895, '670967a5bce4d', 'en', 'c14efb20d9d06953c259ca435da56264', 'CallButton: Enter Phone number for the poll', 0),
(18894, '670967a5bcd1e', 'en', '60d285bab2b0d9e6707c6bc1f7257bae', 'Call Action Poll', 0),
(18893, '670967a5bcbf5', 'en', '6fdbebf7eac43980764d96ffa2fab39a', 'Link Poll', 0),
(18892, '670967a5bcab2', 'en', 'e1984ca688e5f69d8d640a2eae157159', 'Text Poll', 0),
(18891, '670967a5bc98a', 'en', '35082ccbcb8c04ba4127d2a4af81c81a', 'List poll', 0),
(18890, '670967a5bc860', 'en', 'c1f7d6c5683ed86c0b6a9e086e3292f5', 'Poll template', 0),
(18889, '670967a5bc734', 'en', '3f5c67ea4ed19bc1b477a9260a02fa74', 'Add poll template', 0),
(18888, '670967a5bc5fe', 'en', '22db4b7e6b07c07abbcb7c9a0a7e139f', 'Poll templates', 0),
(18887, '670967a5bc4d6', 'en', '87dde47c3c24ba7cc629ea2dacab3806', 'Poll', 0),
(18886, '670967a5bc3ae', 'en', '7df96b18c230f90ada0a9e2307226338', 'Templates', 0),
(18885, '670967a5bc27b', 'en', '142026bc6a367e50e221beaed8536cce', 'Create list of items/options', 0),
(18884, '670967a5bc153', 'en', 'ee768ed3c28d3a71ca5aca6f9e068262', 'Section %s: Invalid input data', 0),
(18883, '670967a5bc02a', 'en', '5d95e5fcfb30c7a22c5247aaa1760811', 'Section %s: Add at least one option', 0),
(18882, '670967a5bbeee', 'en', '400124f44dc9ff247bc1491822c06b35', 'Section %s: Section name is required', 0),
(18881, '670967a5bbdc4', 'en', '20b7e219b956a58faed3dce1208913d5', 'Add at least one section', 0),
(18880, '670967a5bbc96', 'en', 'f275e56679117efa90e743b3a7115b9d', 'Menu button is required', 0),
(18879, '670967a5bbb5a', 'en', 'b88c84948866561cab07c5b4f5974aca', 'Menu footer is required', 0),
(18878, '670967a5bba31', 'en', 'fee5bdc6d75bb32ea7d41fcdc5b4f8f4', 'Menu description is required', 0),
(18877, '670967a5bb908', 'en', '094643219d952812d85ae7412bde31db', 'Menu title is required', 0),
(18876, '670967a5bb7df', 'en', '974f271d4641f8dcd92963c1ae57588b', 'Template name is required', 0),
(18875, '670967a5bb6a7', 'en', '71591f035a592301fc55894ef21d4c3f', 'Send list messages', 0),
(18874, '670967a5bb57e', 'en', 'cd34260beb920dfeba2be7ff649be0ca', '%d sections', 0),
(18873, '670967a5bb454', 'en', 'f94c3cfdb4aa65d1768fe7e0ea627c78', 'Option item', 0),
(18872, '670967a5bb300', 'en', '4c64225aa89fd0fc6a8132cbfe366289', 'Add new section', 0),
(18871, '670967a5bb1d6', 'en', 'a961ed55be27be35dd3ee288d69b14d2', 'Add new option', 0),
(18870, '670967a5bb0a5', 'en', '627af1b94305fbe239ad108ddd6eeb36', 'Option description', 0),
(18869, '670967a5baf6d', 'en', '31de06b9c229104d038e1530faa46bdd', 'Option name', 0),
(18868, '670967a5bae42', 'en', '95246319560aaef5815acecbac6ce0cc', 'List option', 0),
(18866, '670967a5babe2', 'en', 'd2c24d59e0baff4d0155fbdf62590867', 'Section', 0),
(18867, '670967a5bad14', 'en', 'c3642037e309db278bbbfe0590114c02', 'Section name', 0),
(18865, '670967a5baa95', 'en', '84374026b3a118c5fa24bdba580c7a1d', 'Menu button', 0),
(18864, '670967a5ba964', 'en', '844384465f36210c353e9442b2fe60be', 'Menu footer', 0),
(18863, '670967a5ba837', 'en', 'fbdeba859c1b07e3e422beddfd22c6e8', 'Menu description', 0),
(18862, '670967a5ba703', 'en', 'befa9a640d6cde27a2b15fdd92d5fd27', 'Menu title', 0),
(18861, '670967a5ba5d2', 'en', '641c80987e92a1e9fb2ba69be843ff04', 'List message template', 0),
(18860, '670967a5ba499', 'en', 'ff95a82a30a7940d38b86086c2c2b62b', 'Enter menu description', 0),
(18859, '670967a5ba376', 'en', '1e9d7d345fdac648eb87d809a3e517ca', 'Add list message template', 0),
(18858, '670967a5ba252', 'en', 'c1be0243b04c912149b28a73e8d76533', 'List message templates', 0),
(18857, '670967a5ba140', 'en', 'e7a8ee9983f05546504edda7b3926a17', 'List messages', 0),
(18856, '670967a5ba015', 'en', '77ef292794f91ad74b0d0f1e4b0643ff', 'Access Token', 0),
(18854, '670967a5b9de6', 'en', 'b51d42234aca8f8b5c17aa34294b1767', 'Re-login', 0),
(18855, '670967a5b9ef9', 'en', '626e8008b253bc4fbef9dca0a3f63903', 'Instance ID', 0),
(18853, '670967a5b9cca', 'en', '91a02c067491810fda98f815dc76315f', 'Export participant list', 0),
(18852, '670967a5b9ba8', 'en', 'b30b67d046e28f3f1df5339fed64cc8d', '3. Click Download button of group you want export on list', 0),
(18851, '670967a5b9a91', 'en', '7b4f03157d7c5965d2282cafcbda0564', '2. Select account you want export participants', 0),
(18850, '670967a5b9971', 'en', 'd94790104779e024f1dade90e0ae907e', '1. Send a message to group you want export participants', 0),
(18849, '670967a5b9832', 'en', '24c9a580ff22cda9435023d893e53155', 'How to use?', 0),
(18848, '670967a5b96fa', 'en', '2f98e4fe333e51f2743f7db5ba106c1e', 'Group ID: ', 0),
(18846, '670967a5b9496', 'en', 'bbaff12800505b22a853e8b7f4eb6a22', 'Contact', 0),
(18847, '670967a5b95c9', 'en', 'e2e66b433df02b3354f3ba58f9332ce1', '%s participants', 0),
(18845, '670967a5b9357', 'en', '51eba9b08d31cb9d4e70978ad71266da', 'Create, edit your contacts', 0),
(18844, '670967a5b9224', 'en', 'ca9bdf4772fbd57247f9557f8b708a18', 'Cannot found files csv to upload', 0),
(18842, '670967a5b8faa', 'en', '054c93063db5b62b23b48ef801f27aa0', 'Phone numbers', 0),
(18843, '670967a5b90ef', 'en', 'e5e29f89ea55d0bccfa5514089f1cdca', 'Contact group is not exist', 0),
(18841, '670967a5b8e73', 'en', 'f7be48ffe20464bb6207713a125a92ea', 'This group contact name already exists', 0),
(18840, '670967a5b8d3b', 'en', 'fbd39fe0ecd01afaf01ea1957ef4a57c', 'No.', 0),
(18839, '670967a5b8be4', 'en', '5a11167af35083c42853288b09072cd8', 'Validate exapmle:', 0),
(18838, '670967a5b8a75', 'en', '3a38ae21768e30d02c4b0b358dd2386b', 'Example template', 0),
(18837, '670967a5b8939', 'en', 'cb9e72dd4009c8af7d45242a7faeb02a', 'Via Form', 0),
(18836, '670967a5b87e8', 'en', 'bcb3fb8c93639022a1a0a816c1c9f9b6', 'Upload CSV', 0),
(18835, '670967a5b86a9', 'en', '23e01755c66e490d404ff7a0e759f58d', 'Add multiple phone numbers', 0),
(18834, '670967a5b858f', 'en', '26300a3c4a8348196381030f528c00d0', 'Group contact name', 0),
(18833, '670967a5b8403', 'en', '8b9d6dc89c292e3e5790e31722fb0f16', 'Communicate with users', 0),
(18832, '670967a5b8272', 'en', '01334d8198388b5c183845e9ddff423b', 'Relogin is required', 0),
(18831, '670967a5b80d1', 'en', '0aa4bfb7fb597eaf987a44517af1854d', 'Please add at least a chatbot item to can start', 0),
(18830, '670967a5b7f4c', 'en', '4a3d57a20f8e9282d6ce4185c45e1279', 'You can only add a maximum of %s chatbot items.', 0),
(18829, '670967a5b7dc2', 'en', '4f788b805b64cfa7e581dc6bbc26dd85', 'Bot name', 0),
(18828, '670967a5b7c16', 'en', '82b6df7f3100984b2f4244808d35d487', 'Item list', 0),
(18827, '670967a5b7a7a', 'en', 'ff19c966036b4a0c7350b2fc7e2861c2', 'Add item', 0),
(18825, '670967a5b7722', 'en', '9dea4016dbcc290b773ab2fae678aaa8', 'Items', 0),
(18826, '670967a5b78c3', 'en', '372e5d0cd52ef2d18cec9361f2d2dc75', 'Please add at least a chatbot item and enable it to can start', 0),
(18824, '670967a5b75c9', 'en', '10b5e330f83c46a34a5cdae76eebab46', '%d keywords', 0),
(18823, '670967a5b7497', 'en', 'c23e2b09ebe6bf4cb5e2a9abe85c0be2', 'Stopped', 0),
(18822, '670967a5b732a', 'en', 'd593b485dd5b7490d38cf7f3cdf2d069', 'Click to run', 0),
(18821, '670967a5b717a', 'en', '5bda814c4aedb126839228f1a3d92f09', 'Running', 0),
(18820, '670967a5b6fca', 'en', '88de0814c3c421d11590f79214798203', 'Click to stop', 0),
(18819, '670967a5b6e8a', 'en', '867343577fa1f33caa632a19543bd252', 'Keywords', 0),
(18818, '670967a5b6d24', 'en', 'c973ca9903bf6e6942c945f02775669f', 'Send to', 0),
(18817, '670967a5b6be3', 'en', 'da9e1752afd5ad22a06073f4c94b0ac3', 'Chatbot item', 0),
(18816, '670967a5b6a96', 'en', 'b0ec7d11e77c3c14d782240ac2e4bddc', 'Message contains whole keyword', 0),
(18815, '670967a5b6933', 'en', 'add11bc32c3633700184345ca3cc9e5f', 'Message contains the keyword', 0),
(18814, '670967a5b67dd', 'en', 'c2895114f964a57526e5e23b6c376fd6', 'Call Responder', 0),
(18813, '670967a5b669d', 'en', '66f6181bcb4cff4cd38fbc804a036db6', 'template', 0),
(18812, '670967a5b6543', 'en', '832ae173f232c4953d23ecbeff5d3c1e', 'Create interactive button messages', 0),
(18811, '670967a5b6403', 'en', 'a3797be2ffa193f311c5d3fc331b0337', 'Button %s: Please enter display text', 0),
(18810, '670967a5b62c0', 'en', '9ce42b97a0db84dda4c7736a4b99bc88', 'The option name is required', 0),
(18809, '670967a5b616a', 'en', 'c7746981253e5af9f819d2f0b0d9aa47', 'The type button item incorrect', 0),
(18808, '670967a5b601e', 'en', '221a278401df869024e4373b2196d898', 'Only up to 3 button items allowed', 0),
(18807, '670967a5b5ed5', 'en', '77542b22786a4cd5ef57523c418d7d51', 'Add at least one button item', 0),
(18806, '670967a5b5d8c', 'en', '7264db6dea64d1348b713ae365d0aa3e', 'Main description is required', 0),
(18805, '670967a5b5c56', 'en', 'c58bf52e5345763b5923a3157af4f713', 'Button template name', 0),
(18804, '670967a5b5b1d', 'en', 'd9b7d83bdaf719adfb81f5686da2bf3d', '%d buttons', 0),
(18803, '670967a5b59e2', 'en', 'd0ca0a44910489f19bd724f2742b3f46', 'Add new button', 0),
(18802, '670967a5b5897', 'en', '19329443b67293112677ee7337b72ac0', '[Bulk messaging] - Add custom variables: %name%, %param1%, %param2%,...', 0),
(18801, '670967a5b5741', 'en', '233c370e018bd114558829a8dbe0efc2', 'quickReplyButton: Enter a message to quick reply for the button', 0),
(18800, '670967a5b55f7', 'en', '35bdcbe16964f0371c98cfb74ef489ff', 'UrlButton: Enter URL for the button', 0),
(18799, '670967a5b549e', 'en', '17b5686895507f8ca7d66f02ede7391d', 'CallButton: Enter Phone number for the button', 0),
(18798, '670967a5b5359', 'en', '4743c4f2fd4d2619003bf593c5d252f8', 'Random message by Spintax. Ex: {Hi|Hello|Hola}', 0),
(18797, '670967a5b5226', 'en', '2bb90769f04b36e26186ab7d719e2086', 'Ex: +1 (234) 5678-901', 0),
(18796, '670967a5b50e8', 'en', '7178be1ed6d93b6ca426fe70547bf9cf', 'Enter your url', 0),
(18795, '670967a5b4fb3', 'en', '97e7c9a7d06eac006a28bf05467fcc8b', 'Link', 0),
(18794, '670967a5b4e7c', 'en', '86299932dc76cc639488ea524b9d6fb5', 'Display text', 0),
(18793, '670967a5b4d3a', 'en', 'b2a01110ce4414b95f2a71c52985f083', 'Call Action Button', 0),
(18792, '670967a5b4bee', 'en', '10663ddffb986bb1bb211ff1de5d522b', 'Link Button', 0),
(18791, '670967a5b4a8c', 'en', 'fe136c1adfdca65b8def653c40caa925', 'Text Button', 0),
(18790, '670967a5b492e', 'en', '87b7760f14fbff78d8819291f36ab9a0', 'Button', 0),
(18789, '670967a5b47f2', 'en', '2f26639970bd388fcc118cd15322fdde', 'List button', 0),
(18788, '670967a5b46b1', 'en', '98e47a66401c7f05932e443759453be7', 'Enter footer content', 0),
(18787, '670967a5b4545', 'en', 'ded40f2a77c30efc6062db0cbd857746', 'Footer', 0),
(18786, '670967a5b4402', 'en', 'fe09f2c5c683915aab3a64c0fb90821f', 'Main description', 0),
(18784, '670967a5b414b', 'en', '5fd5bc6e854bdf7a363f645ab537671a', 'Enter template name', 0),
(18785, '670967a5b42b4', 'en', '98813b79182bd3f7d746845b8b4df349', 'Main image', 0),
(18783, '670967a5b3fed', 'en', '39c5b29a0c560c1e85847ddbbfeabbb3', 'Button template', 0),
(18782, '670967a5b3eac', 'en', 'ee9cfd79a7896b61600ab86dcf2495ea', 'Add button template', 0),
(18781, '670967a5b3d6a', 'en', '6b4056223d3d87610c66341e098775b7', 'Button templates', 0),
(18780, '670967a5b3c2e', 'en', '5b3ec15499a125805b5bbf8e4afcec8c', 'Buttons', 0),
(18779, '670967a5b3add', 'en', '66611b33a5510fc478303588f0b7c35a', 'Send to multiple recipients', 0),
(18778, '670967a5b398d', 'en', '84b0e23b8fa0dd7010351440021c918f', 'You need to log in again to access your selected WhatsApp accounts.', 0),
(18777, '670967a5b3836', 'en', '435fa9f1cb13b8f3b35678726d2abf14', 'Max interval', 0),
(18776, '670967a5b36f1', 'en', '6032879665036e8f346c2773303541e7', 'Min interval', 0),
(18775, '670967a5b359d', 'en', 'e95145a8eccaf03118f9368fc1328fe9', 'You can only run a maximum of %s campaigns at the same time.', 0),
(18774, '670967a5b345f', 'en', 'd95f035d84144fc77b18f8af94a4ca3e', 'The bulk campaign was not found', 0),
(18773, '670967a5b331e', 'en', '558cb20d7c1f89b99935f33c75997650', 'Please select a contact group', 0),
(18772, '670967a5b31c8', 'en', '21d6948b2c5a65af07235c1add9c33eb', 'Please select at least a profile', 0),
(18771, '670967a5b3080', 'en', 'd0f7377251002e1c6dbf04f69dd21b38', 'Max interval must be greater than or equal to min interval', 0),
(18770, '670967a5b2f22', 'en', 'dfeadef5ea9ba4ce503166100acc3977', 'The campaign has been completed.', 0),
(18769, '670967a5b2d94', 'en', '2d13df6f8b5e4c5af9f87e0dc39df69d', 'Pending', 0),
(18768, '670967a5b2c41', 'en', 'f8766575c88abe5a05ba67d83d7cd282', 'Next action: %s', 0),
(18767, '670967a5b2ad2', 'en', '2dbd74b3570e79551c9f21c9bfeaea27', '%s contacts', 0),
(18766, '670967a5b29bd', 'en', '7ec6786cfbbba275781b7c85bb48acdf', 'New campaign', 0),
(18765, '670967a5b287b', 'en', 'c9c93ba953f46753afe9b4efe1feb29e', 'Successed', 0),
(18762, '670967a5b24a7', 'en', 'e66f76165d2d0ec24c138f0f3fedc2c5', 'Min delay', 0),
(18763, '670967a5b25ea', 'en', 'cd862a5e00ce5b8734c4b0fd1a262328', 'Max delay', 0),
(18764, '670967a5b2739', 'en', '1f8261d17452a959e013666c5df45e07', 'Phone number', 0),
(18761, '670967a5b235c', 'en', '8728ddcf2beef397dc6198b241e24abd', 'Contact name', 0),
(18760, '670967a5b2242', 'en', '6cb127406d03c649d4013dfe2228ccfd', 'End time', 0),
(18759, '670967a5b2134', 'en', '664b13315c97047b2ba2a1ac2375e0ce', 'Start time', 0),
(18758, '670967a5b2025', 'en', 'ee6cf749e281e65fc9d88ca568079e2c', 'Campaign Report', 0),
(18757, '670967a5b1f03', 'en', '25f7347236b51a5eae4ba01a7862cb55', 'Schedule', 0),
(18756, '670967a5b1df5', 'en', '5ea3761672ae89673eed2c63806d6eac', 'Set empty to campaign run anytime', 0),
(18755, '670967a5b1ce6', 'en', 'f85692adedff4c80660beb5df70081bc', 'The schedule allows you to set up a unique schedule by time for your campaign to run', 0),
(18754, '670967a5b1bd7', 'en', 'f6f711f64ca980462b4d0baf18a74464', 'Select time', 0),
(18753, '670967a5b1ac0', 'en', '35537fbc25d87ffe59e4f35fefcd34b7', 'Even', 0),
(18752, '670967a5b19ac', 'en', '37b6bd7fe61d651735cec3d3b0356c66', 'Odd', 0),
(18751, '670967a5b189b', 'en', '0b18b8ad701fa5711d6b1b85f032e06d', 'Nighttime', 0),
(18750, '670967a5b178b', 'en', '9355012c662523f875599eb7fd2ac576', 'Daytime', 0),
(18749, '670967a5b1673', 'en', 'c45ff10450824439397dd171c7e8cb81', 'Schedule time', 0),
(18748, '670967a5b155d', 'en', 'f6c46e700b60ebbe220dd23d6b31e543', 'Select max second', 0),
(18747, '670967a5b144b', 'en', '990770224e3b6f80047f25b90cc4b3e4', 'Random message interval by maximum (second)', 0),
(18746, '670967a5b1332', 'en', '3e9fb2ea87c5a9c3c287f0cd14de1782', 'Select min second', 0),
(18745, '670967a5b1223', 'en', '94708c105487527857d244c4e13174d7', 'Random message interval by minimum (second)', 0),
(18744, '670967a5b1108', 'en', '00d9a10351c5eb873ded844bf739a1b7', 'Time post', 0),
(18743, '670967a5b0ff7', 'en', '35892339f3c4bfd0f2b77e8dbbe634cf', 'Add custom variables: %name%, %param1%, %param2%,...', 0),
(18742, '670967a5b0ed0', 'en', 'cd48ce2f7e970f11f7bc7a443aefe003', 'Select contact group', 0),
(18741, '670967a5b0dc2', 'en', '788d116524d3f6745205efca83682baf', 'Contact group', 0),
(18740, '670967a5b0cb4', 'en', '1480bb2234d2b89fbef06179dc12d86c', 'Select WhatsApp accounts', 0),
(18739, '670967a5b0b8e', 'en', 'a6554d9ef1b5223169530b247d6eb9cb', 'Update campaign', 0),
(18738, '670967a5b0a7d', 'en', '724340f8aabeb9a0011a519d13d5f2b2', 'Send a pre-written message', 0),
(18737, '670967a5b095a', 'en', 'c72677f30690200c8a40c67b25c0bd8e', 'You can only set autoresponder delays greater than %s minutes', 0),
(18736, '670967a5b0841', 'en', '6e3571ce45566706c0df5d5729c1ffea', 'Invalid input data', 0),
(18735, '670967a5b0726', 'en', '5b10e385890851b78a2f43eef1e4e51b', 'Please select a list message option', 0),
(18734, '670967a5b0615', 'en', 'f6eecae515ed53aee4b67fa7c303653b', 'Please select a button message option', 0),
(18732, '670967a5b03f0', 'en', '504efb23ef3e120d59075eac787f5045', 'Profile does not exist', 0),
(18733, '670967a5b0504', 'en', '6b89e0e0b10ff08441be8381b3254a7a', 'Please enter a caption or add a media', 0),
(18731, '670967a5b02d7', 'en', '8f497c1a3d15af9e0c215019f26b887d', 'Delay', 0),
(18730, '670967a5b01ca', 'en', 'c91fdf4a7f1195622984f69774a57396', 'Apply for all accounts', 0),
(18728, '670967a5affa2', 'en', '4b1b4dc8cf38b3c64b1d657da8f5ac8c', 'Report', 0),
(18729, '670967a5b00be', 'en', 'beb00f8b227e44de68be333769ebf3da', 'Select WhatsApp account', 0),
(18727, '670967a5afe95', 'en', 'ee668afb3022f7a04020a4355995df08', 'User does not exist', 0),
(18726, '670967a5afd86', 'en', 'c3dfc69dd827ff9be0727d47b3794866', 'Cannot connect WhatsApp server', 0),
(18725, '670967a5afc79', 'en', '78e7612e07435844c96c78741de7d9fa', 'WA Contact', 0),
(18724, '670967a5afb61', 'en', '308e28ab5780fa1d29cfe81923d0a9b5', 'WA Button template', 0),
(18723, '670967a5afa53', 'en', '086735f3f8516c762f30daf63d8207a4', 'WA List message template', 0),
(18722, '670967a5af945', 'en', '966d87e00fb17e608f02067d94767c2d', 'WA Export participants', 0),
(18721, '670967a5af834', 'en', '3a52434688c1acf5ce78b86c04e7f26c', 'WA Rest api', 0),
(18720, '670967a5af70f', 'en', '0bac1026cf20f085210e58e8c5c702df', 'WA Bulk messaging', 0),
(18719, '670967a5af5fe', 'en', 'd8ab79548b8e12fe2f35aa651ff2344a', 'WA Chatbot', 0),
(18718, '670967a5af4ed', 'en', 'fba087e4662a3de3080b76f739050f0c', 'WA Autoresponder', 0),
(18717, '670967a5af3ca', 'en', 'dcf83e54fa4d35fc1be8dd80e7be031d', 'WA Profiles', 0),
(18716, '670967a5af2bc', 'en', '590ae880566343de5fde5a2b8bee8210', 'Reset limit WhatsApp message', 0),
(18715, '670967a5af1ac', 'en', '6002cd33d29dcad13d32fabdc48ac90c', 'You have exceeded the maximum number of messages you can send per month.', 0),
(18714, '670967a5af092', 'en', '46cfed8e1e5558dc43e8a0ab4f04817d', 'All activities will stop automatically.', 0),
(18713, '670967a5aef73', 'en', '8524de963f07201e5c086830d370797f', 'Loading...', 0),
(18712, '670967a5aee5f', 'en', 'f6b71b1dad018065f04c8d8579b4232c', 'Include the total number of messages sent by Bulk messaging, Autoresponser, Chatbot', 0),
(18711, '670967a5aed4e', 'en', '38a40f50271576925ecd5a6b1941612a', 'Total number of messages/month', 0),
(18710, '670967a5aec21', 'en', '8238a2e7d615cb2b02cc2a8536dc684b', 'The maximum number of numbers that can be added to the contact group', 0),
(18709, '670967a5aeb12', 'en', 'bfd1afcf8805fe30225abfdd596df5a3', 'The maximum number of contact groups', 0),
(18708, '670967a5ae9f9', 'en', '67a435d8d1174243fd5740810a3ec83b', 'The maximum number of bulk messaging campaign can run at the same time', 0),
(18707, '670967a5ae8e7', 'en', '368ed8e0f5c6e839e076cc78b228f9fe', 'Schedule by times', 0),
(18706, '670967a5ae7ce', 'en', '7f2f910f2cc8359e7b65eebe9bae76c2', 'Item limit for chatbots on each account', 0),
(18705, '670967a5ae6ac', 'en', 'ac567cc3b88ae7067d9c6cac656a30ac', 'Minimum number of minutes to choose autoresponder delay', 0),
(18704, '670967a5ae596', 'en', '12a7877beeae35d4a2b1957f65628c1f', 'Send media message', 0),
(18703, '670967a5ae46d', 'en', '2048dc2e0318a6487107dcb5e7b4ebc3', 'Send list message', 0),
(18702, '670967a5ae35d', 'en', 'e93d1477193ed952a69031808f5e7b6a', 'Send button message', 0),
(18701, '670967a5ae24d', 'en', '6e554a6c35c9b142ea806751d85818fa', 'Message Type', 0),
(18700, '670967a5ae13a', 'en', '9aa698f602b1e5694855cee73a683488', 'Contacts', 0),
(18699, '670967a5ae022', 'en', 'bfeff4811cdec440af1a3a73d59bf972', 'Export participants', 0),
(18698, '670967a5adf09', 'en', '60b4e96f874a81a7bc9fd8e1cfbac2f2', 'Chatbot', 0),
(18697, '670967a5adde9', 'en', '872bc575218e7dd2c749633da28c24ab', 'Autoresponder', 0),
(18696, '670967a5adcb9', 'en', 'bd786d4d0a1e34f36ba92b2587d38b2b', 'Send via API', 0),
(18695, '670967a5adba0', 'en', '9adb4e5c6804a2a51cfadb6f26b3740e', 'Campaign name', 0),
(18694, '670967a5ada85', 'en', 'd7c8c85bf79bbe1b7188497c32c3b0ca', 'Failed', 0),
(18693, '670967a5ad95d', 'en', '7f8c0283f16925caed8e632086b81b9c', 'Sent', 0),
(18692, '670967a5ad824', 'en', '15291d8ff40c4701d9645b2d463c4ba7', 'Bulk messaging', 0),
(18691, '670967a5ad6f4', 'en', '41de6d6cfb8953c021bbe4ba0701c8a1', 'Messages', 0),
(18690, '670967a5ad5c4', 'en', '697d731398ccfba7497160b591df2c83', 'The complete messages that have been successfully', 0),
(18689, '670967a5ad47d', 'en', '80779a2142232806caafe1ba508e4515', 'Total message sent', 0),
(18688, '670967a5ad346', 'en', '08e947ee4573e6d740a28a55078a892a', 'Limit messages by month', 0),
(18687, '670967a5ad1fd', 'en', '77c854383ab04ace430d242c9a7bc11a', 'Message by month', 0),
(18686, '670967a5ad0b1', 'en', '116b0c0da7969cab920ba281236d922b', 'WhatsApp report', 0),
(18685, '670967a5acf78', 'en', '83e5eadd6332cd47b0d3a0966a0fbffe', 'Media file', 0),
(18684, '670967a5ace35', 'en', 'f7db455c1f8c044c06d6df622a291c21', 'This account does not belong to any team', 0),
(18683, '670967a5acce5', 'en', '4649093d4d10aa95a212636f146c47fd', 'This account does not exist', 0),
(18682, '670967a5acba4', 'en', '47f8d7224c7db26024c80d3794e358f6', 'Please select a plan', 0),
(18681, '670967a5aca55', 'en', 'c031b1ac59b11061818f51af8b291e50', 'Your password and confirmation password do not match', 0),
(18680, '670967a5ac8ea', 'en', 'e2162885d59741bd35e43e69ce82037c', 'This username already exists', 0),
(18679, '670967a5ac7ba', 'en', '51ec703ad6d0c70405759287c2f6f409', 'This email already exists', 0),
(18678, '670967a5ac681', 'en', '1793f215a9796edd986bdaf1271b33bc', 'Preview as user', 0),
(18677, '670967a5ac53c', 'en', 'bad8e21abb5ba56fd3e85ce8bb4da67c', '03/05/2021 1:28 AM', 0),
(18676, '670967a5ac409', 'en', '46e625ccf9147f4048a5a28f4a3892c0', '31-01-2022', 0),
(18675, '670967a5ac2ca', 'en', '820dbd2b8f606aff866c0bbfb6b737c1', 'Changed', 0),
(18674, '670967a5ac18d', 'en', '209802fb858e2c83205027dbbb5d9e6c', 'Package', 0),
(18673, '670967a5ac038', 'en', '4059b0251f66a18cb56f544728796875', 'Info', 0),
(18672, '670967a5abf01', 'en', '9f8e9d6823435a1dd2cb18f184c21821', 'Export users', 0),
(18671, '670967a5abdcf', 'en', '8b36e9207c24c76e6719268e49201d94', 'Google', 0),
(18670, '670967a5abc93', 'en', '8dddc604d2c7ecd03f89d3c458335f3f', 'New register', 0),
(18669, '670967a5abb60', 'en', '2557491405dd96ce43f55a3133cfd1fe', 'Last 30 days', 0),
(18668, '670967a5aba2d', 'en', 'a1413ed049a4bed0e649c409b4462b49', 'Login type', 0),
(18667, '670967a5ab8e4', 'en', '1d809e8ddb843eb661678104527b37ec', 'Recently registered', 0),
(18666, '670967a5ab7a9', 'en', 'c35890fced542f7e539ca68fa7f17d2f', 'This year', 0),
(18665, '670967a5ab672', 'en', '70a6facb9d63f6ba070900c4c13df22e', 'This week', 0),
(18664, '670967a5ab532', 'en', 'f9aae5fda8d810a29f12d1e61b4ab25f', 'Users', 0),
(18663, '670967a5ab3f8', 'en', '5cbb4a6c74b160bdd49ede71ba78718e', 'Register history', 0),
(18662, '670967a5ab2b1', 'en', 'ef9d9a66fa63b2dbd89801ef97a4b22c', 'Number of banned users', 0);
INSERT INTO `sp_language` (`id`, `ids`, `code`, `slug`, `text`, `custom`) VALUES
(18661, '670967a5ab159', 'en', '493dbec7c424e581a983acf3420ea7cd', 'Banned user', 0),
(18660, '670967a5ab00b', 'en', '486ce1d3f7f8834d9221ad6b84177a2b', 'Number of inactive users', 0),
(18659, '670967a5aae9b', 'en', '2cc7ee7e390eac945e7baaae2d10a9a2', 'Inactive user', 0),
(18658, '670967a5aad62', 'en', '0bcef9c45bd8a48eda1b26eb0c61c869', '%', 0),
(18657, '670967a5aac30', 'en', 'adaaee4b22041c27198d410c68d952c9', 'Percent', 0),
(18656, '670967a5aaaf3', 'en', '2a5e64419d8ac3898a8e54b0c0468b76', 'Number of active users', 0),
(18655, '670967a5aa9b3', 'en', '305ff8d96466521d9c84d21041d62971', 'Active user', 0),
(18654, '670967a5aa87d', 'en', 'a5cd3ed116608dac017f14c046ea56bf', 'Roles', 0),
(18653, '670967a5aa747', 'en', 'a725ecc54ce14749117fafa6d8ddf46c', '%s permissions', 0),
(18652, '670967a5aa604', 'en', '5d720aee27e4d9612eafaf0c6a9061c9', 'User report', 0),
(18651, '670967a5aa4ca', 'en', 'f4040f71a7d553f2519487070892b115', 'User roles', 0),
(18650, '670967a5aa38f', 'en', 'f923f903857a5387d3db70494e074632', 'List users', 0),
(18649, '670967a5aa250', 'en', '02298c1dbd7fb5978e504dc9e4626205', 'Set 0 is unlimited', 0),
(18648, '670967a5aa108', 'en', '6ecb1ef5c36a98a241406100bf07ca5a', 'dd/mm/yyyy', 0),
(18647, '670967a5a9fc8', 'en', '41d4cd2187081b16c3937161112a77ba', 'Select plan', 0),
(18646, '670967a5a9e89', 'en', '6adf97f83acf6453d4a6a4b1070f3754', 'None', 0),
(18645, '670967a5a9d45', 'en', 'f3609ac4a71c03b88a3f000f80e01d65', 'Group role', 0),
(18644, '670967a5a9bf0', 'en', '8c1279db4db86553e4b9682f78cf500e', 'Expiration date', 0),
(18643, '670967a5a9aa4', 'en', 'a6f2b2df29609876b609c318bdbdf9a1', 'Banned', 0),
(18642, '670967a5a9968', 'en', 'e3afed0047b08059d0fada10f400c1e5', 'Admin', 0),
(18641, '670967a5a981e', 'en', 'bbbabdbe1b262f75d99d62880b953be1', 'Role', 0),
(18640, '670967a5a96e2', 'en', '2164e4bc26e989a6d1a7b4db6ff67da9', 'Role name', 0),
(18639, '670967a5a9595', 'en', '4ca2c509994c2776d0880357b4e8e5be', 'Subscriptions', 0),
(18638, '670967a5a9461', 'en', 'd37c2bf1bd3143847fca087b354f920e', 'Customer ID', 0),
(18637, '670967a5a932a', 'en', '9bf79c7f10eadd0b612b8c354ad19bdc', 'Subscription ID', 0),
(18636, '670967a5a91eb', 'en', 'bf2e46a30059973d25f67373b2983a79', 'Social pages', 0),
(18635, '670967a5a90b3', 'en', '86709a608bd914b28221164e6680ebf7', 'Pinterest', 0),
(18634, '670967a5a8f79', 'en', '2491bc9c7d8731e1ae33124093bc7026', 'Twitter', 0),
(18633, '670967a5a8e2c', 'en', '11e08ae7ce6a1c0d968832fff730ec39', 'Tiktok', 0),
(18632, '670967a5a8ceb', 'en', '970cfba66b8380fb97b742e4571356c6', 'Youtube', 0),
(18631, '670967a5a8b98', 'en', '55f015a0c5605702f913536afe70cfb0', 'Instagram', 0),
(18630, '670967a5a8a2e', 'en', 'd85544fce402c7a2a96a48078edaf203', 'Facebook', 0),
(18629, '670967a5a88e1', 'en', '0f2d5a209d1b447c2408eb16c6d8bac5', 'Social network settings', 0),
(18628, '670967a5a8793', 'en', '59188a4ba49678f63938344f7debf53a', 'Shortlink', 0),
(18627, '670967a5a866d', 'en', 'aee9784c03b80d38d3271cde2b252b8d', 'Unknown error', 0),
(18626, '670967a5a855b', 'en', 'a382432e4949a0efb584f5667f371e42', 'Click this link to create Bitly app:', 0),
(18625, '670967a5a8447', 'en', '1b4739e491387ef5d8a546854308e5fe', 'Client secret', 0),
(18624, '670967a5a832b', 'en', 'eae4c6c8dce6a00ff9af3ac60e98e0d6', 'Client id', 0),
(18623, '670967a5a81f8', 'en', '42ae25231906c83927831e0ef7c317ac', 'Disconnect', 0),
(18622, '670967a5a80ca', 'en', '889f6c28879818b3e6ac46c31ee848fb', 'Disconnect your Bit.ly account', 0),
(18621, '670967a5a7fac', 'en', '49ab28040dfa07f53544970c6d147e1e', 'Connect', 0),
(18620, '670967a5a7e85', 'en', 'b588c5ddfbfe3417125f9e28ac59cae1', 'Connect your social media with your Bit.ly account', 0),
(18619, '670967a5a7d68', 'en', '9f5c0d1c45be3f8cfaa9353a0b627fa5', 'Bitly', 0),
(18618, '670967a5a7c45', 'en', '2fc806aa379d27db4deecfd01793fa06', 'URL Shortener', 0),
(18617, '670967a5a7b0a', 'en', '3beea20215279207bdb9ee601afbbe42', 'Frontend template you selected is not exist', 0),
(18616, '670967a5a79e8', 'en', '64d2cc43035360eddf790efbef5ddb30', 'Open menu', 0),
(18615, '670967a5a78bd', 'en', 'a1af5f0718bfae275ce162362d0e43c5', 'Datetime', 0),
(18614, '670967a5a7774', 'en', '42fb2496ad0f063554e545e29986f5a9', 'Date and Time Formats', 0),
(18613, '670967a5a7636', 'en', '9446596f724fadcb1af92ed0b5e687b5', 'Website logo black', 0),
(18612, '670967a5a7520', 'en', 'dba83be09b321d0727317fa899e95257', 'Website logo light', 0),
(18611, '670967a5a7405', 'en', '56e229a9dc573da173ea045806fc806e', 'Website logo color', 0),
(18610, '670967a5a72d9', 'en', 'bd54f6e055abdd064f322cc5d56bb052', 'Website logo mark', 0),
(18608, '670967a5a7095', 'en', '9345b40520c58723bc8fadd985130eba', 'Website keyword', 0),
(18609, '670967a5a71af', 'en', '6e267fa5f7cb01057142356033e8805f', 'Website favicon', 0),
(18607, '670967a5a6f82', 'en', '8e517fe6f026cc2a6993b1f8b95174c2', 'Website description', 0),
(18605, '670967a5a6d50', 'en', 'b8cd1b001bba1827a8abc8d9ee18752c', 'Website info', 0),
(18606, '670967a5a6e60', 'en', '5ffade01fdaefb1ab262934f65ba66c1', 'Website title', 0),
(18604, '670967a5a6c2d', 'en', '0db377921f4ce762c62526131097968f', 'General', 0),
(18603, '670967a5a6b01', 'en', 'cce99c598cfdb9773ab041d54c3d973a', 'Profile', 0),
(18602, '670967a5a69ea', 'en', '06b867fd81c559719687d121a4d456bf', 'New password and confirm password does not match', 0),
(18601, '670967a5a68d7', 'en', '5dae60ebb8d3b1fc0a2e32ac719f30cb', 'Old password does not match', 0),
(18600, '670967a5a6735', 'en', 'e5ed8c8ed8256d194bf02d918fcdc4dc', 'New password cannot be the same as your old password', 0),
(18598, '670967a5a6517', 'en', '44749712dbec183e983dcd78a7736c41', 'Date', 0),
(18599, '670967a5a6626', 'en', '801ab24683a4a8c433c6eb40c48bcd9d', 'Download', 0),
(18597, '670967a5a6407', 'en', 'fce9a6a1bd2a2050eb86d33103f46fd3', 'Invoices', 0),
(18596, '670967a5a62eb', 'en', '5d24e361d3da6824ecda5af6b7d1dce2', 'Upgrade your plan', 0),
(18595, '670967a5a61dc', 'en', '67cebfb85c019055659c9e591a0737f0', 'Cancel automatic payments', 0),
(18594, '670967a5a60cd', 'en', '4eda9aa153b6d0ac4ce5e7c98e9bd0e6', 'Are you sure want cancel your subscription?', 0),
(18593, '670967a5a5fa2', 'en', 'a7a1f673fc8bee25d035ed3bc061ad19', 'No plan found', 0),
(18592, '670967a5a5e6e', 'en', '8793da1848462d21abf5e5b1c9d55e30', 'Your account may have expired, but our service is still here for you.', 0),
(18591, '670967a5a5d52', 'en', '21f9f9af7aa49d0417223d9cec3be3e2', 'Plan Details', 0),
(18590, '670967a5a5c22', 'en', '32036005d1f6ed59803ba3e13c80993e', 'Avatar', 0),
(18589, '670967a5a5b05', 'en', 'dd7bf230fde8d4836917806aff6a6b27', 'Address', 0),
(18588, '670967a5a59ef', 'en', '640f715f1698a4027857d334c50860b6', 'Tax number/ID', 0),
(18587, '670967a5a58dc', 'en', 'b6f4a2ec6356bbd56d49f2096bf9d3d3', 'Owner', 0),
(18586, '670967a5a57b4', 'en', 'd9c2d86a66aa5a45326c3757f3a272cc', 'Current password', 0),
(18585, '670967a5a56a3', 'en', 'f403ac95a07ddae169d88c4833ace3ce', 'Thank you for your order!', 0),
(18584, '670967a5a558f', 'en', '7ae482f677dd1f904dc2f0929c219052', 'Date: ', 0),
(18583, '670967a5a5478', 'en', '41683156a02a5458061f1ceff3a7b7e4', 'Transaction ID: ', 0),
(18582, '670967a5a534d', 'en', 'dc67ef20ee7ca7f193abe3a757bea98c', 'Payment method: ', 0),
(18581, '670967a5a521d', 'en', 'd5cfd0f69cd548e5d3b9edde5ff1b48f', 'Payment info', 0),
(18580, '670967a5a50ec', 'en', 'e44246fe77fb0211ddb17d26f81dd52b', 'Address: ', 0),
(18579, '670967a5a4f80', 'en', 'c639760479f3642487efb608ad7263f8', 'Tax number: ', 0),
(18578, '670967a5a4e30', 'en', 'dda8497ceb669f611d671eb2b204306f', 'Fullname: ', 0),
(18577, '670967a5a4c9c', 'en', '531f75b36ab7c3c1d0bf547359f028d5', 'Billing info', 0),
(18576, '670967a5a4b30', 'en', '104d9898c04874d0fbac36e125fa1369', 'Discount', 0),
(18575, '670967a5a49cd', 'en', '3601146c4e948c32b6424d2c0a7f0118', 'Price', 0),
(18574, '670967a5a4892', 'en', '7d74f3b92b19da5e606d737d339a9679', 'Item', 0),
(18573, '670967a5a4745', 'en', 'bbc97736d6f6e2201e44a20c8a5bf601', 'Here is a summary of your recent order. If you have any questions or concerns about your order, please contact us.', 0),
(18572, '670967a5a45f0', 'en', 'ba160acb58001c904c57507da3689265', 'ORDER #', 0),
(18571, '670967a5a4491', 'en', '466eadd40b3c10580e3ab4e8061161ce', 'Invoice', 0),
(18570, '670967a5a431f', 'en', '73af21eae6fbc93d2e522265592a675a', 'View plan', 0),
(18569, '670967a5a41d3', 'en', 'd83afb2dfa70b95d6d10445bbadfe04f', 'No plan', 0),
(18568, '670967a5a4072', 'en', 'ff4cff2ee8654c497934bfd04ef2c007', 'Back to admin', 0),
(18566, '670967a5a3dde', 'en', '780c462e85ba4399a5d42e88f69a15ca', 'Billing', 0),
(18567, '670967a5a3f2e', 'en', 'f4f70727dc34561dfde1a3c529b6205c', 'Settings', 0),
(18565, '670967a5a3c8a', 'en', '0b39c5aca15b84b1ad53a94d6b3feb78', 'Change password', 0),
(18564, '670967a5a3b38', 'en', '08bd40c7543007ad06e4fce31618f6ec', 'Account', 0),
(18563, '670967a5a39da', 'en', 'bb38096ab39160dc20d44f3ea6b44507', 'Plugins', 0),
(18562, '670967a5a3760', 'en', '502ecd5fb5e98b24cfcd3b417ec83316', 'This product does not exist. Kindly contact us for further assistance', 0),
(18561, '670967a5a3543', 'en', 'd2e43cbe7328d082c658443a317b839f', 'There was a problem during installation', 0),
(18560, '670967a5a33dc', 'en', '43be5a4f812f6fcc16a23b35ca14c148', 'Please enable PHP ZIP Extension on your server to can install', 0),
(18559, '670967a5a32a6', 'en', 'aba8f82a608b23c62e64a818277a1ba3', 'There seems to be a problem with your request. Please ensure that your server has enabled sufficient permissions to allow for the installation', 0),
(18558, '670967a5a316d', 'en', '608cf8320470cd2f7580aa6b04a7ce10', 'This modules or themes is already installed', 0),
(18557, '670967a5a3029', 'en', 'a546d2492ee52572224fe7fec154de60', 'The license is invalid. Kindly contact us for further assistance', 0),
(18556, '670967a5a2ed5', 'en', '6bc39f323553744f088fee9796846e60', 'Make sure your server does not block the permissions to install', 0),
(18555, '670967a5a2d91', 'en', '817676a1a16e3f0e5e51bdd08195d40b', 'Cannot use for reinstall main script', 0),
(18554, '670967a5a2c25', 'en', '35f84f3bf51e137eb333c28ea52887a8', 'Just can install plugins or themes', 0),
(18552, '670967a5a2997', 'en', '7c46f1ad1d928b4ac4b2541f19d30efe', 'Enter purchase code', 0),
(18553, '670967a5a2ae4', 'en', '3b0649c72650c313a357338dcdfb64ec', 'Note', 0),
(18551, '670967a5a2864', 'en', 'ae1681a8416d24803212fe86b18685c1', 'Purchase code', 0),
(18550, '670967a5a2749', 'en', '6956cc1de059bbd65d8454842d240841', 'Plans', 0),
(18548, '670967a5a24b1', 'en', 'd08ccf52b4cdd08e41cfb99ec42e0b29', 'Permissions', 0),
(18549, '670967a5a2623', 'en', '92aa93546664cea38b386e0a5a561e30', 'Set -1 is unlimited', 0),
(18547, '670967a5a2379', 'en', '2544805b7176118176513c441b7b64a2', 'Plan info', 0),
(18546, '670967a5a2235', 'en', '7f1f5704865feae4a903aa65afe2bb3c', 'Save and update subscribers', 0),
(18545, '670967a5a20f4', 'en', '7b1d92d0b605bb1ea643accd09804009', 'Number accounts', 0),
(18544, '670967a5a1fd8', 'en', '4a809ff0bda39d15e53e37cefd9dfb56', 'Entire social network', 0),
(18543, '670967a5a1ec6', 'en', '5213245f990f781b2df3b7ae92a39300', 'Each social network', 0),
(18542, '670967a5a1db4', 'en', '3d3f5d2578bd370002e9ca9e8be60eb5', 'The number of accounts is calculated by', 0),
(18541, '670967a5a1c86', 'en', '52f5e0bc3859bc5f5e25130b6c7e8881', 'Position', 0),
(18540, '670967a5a1b65', 'en', '2ebd69a77e20dfa7b449a27cb4238b19', 'Trial day', 0),
(18539, '670967a5a1a51', 'en', 'be973957f3b826e4cb99dd686dda5ccc', 'Price annually', 0),
(18538, '670967a5a1928', 'en', '474d0324f4a5866c86779e939f9c9303', 'Price monthly', 0),
(18537, '670967a5a1815', 'en', '0a2b642119d8ebe0eec3630c6ce63761', 'Plan description', 0),
(18536, '670967a5a16fd', 'en', 'a5a4f81e3b584d845e2c3378d10b5403', 'Plan name', 0),
(18535, '670967a5a15e0', 'en', '15422d54ec0d47000dc86a9820a5237e', 'Featured', 0),
(18534, '670967a5a14b3', 'en', 'daef64964ee3b9b904f5d467586e217f', 'Payments', 0),
(18533, '670967a5a1393', 'en', 'a7a7b26872b3e2d00de7bb7b1452b5a8', 'Memberships', 0),
(18532, '670967a5a1264', 'en', '0eceeb45861f9585dd7a97a3e36f85c6', 'Created', 0),
(18531, '670967a5a10c5', 'en', '53e5aa2c97fef1555d2511de8218c544', 'By', 0),
(18530, '670967a5a0f8d', 'en', 'b2f40690858b404ed10e62bdf422c704', 'Amount', 0),
(18528, '670967a5a0d14', 'en', 'a1fa27779242b4902f7ae3bdd5c6d508', 'Type', 0),
(18529, '670967a5a0e54', 'en', '88427ec035734b45aae9f7d8859a5008', 'Transaction ID', 0),
(18527, '670967a5a0bda', 'en', '0b6cbdf7ad2928078f1600a3e8979485', 'Plan', 0),
(18526, '670967a5a0a9e', 'en', '8f9bfe9d1345237cb3b2b205864da075', 'User', 0),
(18525, '670967a5a095a', 'en', 'fa2ead697d9998cbc65c81384e6533d5', 'Privacy Policy', 0),
(18524, '670967a5a0819', 'en', '985a4b720f9b50ee8ed90a41488d2bb7', 'Terms of Use', 0),
(18523, '670967a5a06d6', 'en', '9d282b2b887e9528cc04a9d72354e12e', 'Embed code', 0),
(18522, '670967a5a0581', 'en', 'ffb40036ab0583218561de7c28c6bd9b', 'GDPR Cookie Consent', 0),
(18521, '670967a5a043c', 'en', 'b60074e5eaca77bd43539173de484a38', 'This feature may cause the website to stop functioning. Therefore, make sure that SSL has been installed on this domain.', 0),
(18520, '670967a5a02f2', 'en', 'ffb492aeee71c81c73a82a23712e06ca', 'Redirect HTTP to HTTPS automatically', 0),
(18519, '670967a5a018c', 'en', '8d5e7e72f12067991186cdf3cb7d5d9d', 'Premium', 0),
(18518, '670967a5a0006', 'en', '0c6ad70beb3a7e76c3fc7adab7c46acc', 'Good', 0),
(18517, '670967a59fea3', 'en', 'b1897515d548a960afe49ecf66a29021', 'Average', 0),
(18516, '670967a59fd38', 'en', '53b04187314d13956f5288866dd93f41', 'Economic', 0),
(18515, '670967a59fbaf', 'en', '0192b7c41aeeaf6a039c1bd1117d9830', 'Nostalgic', 0),
(18513, '670967a59f868', 'en', '9e8b160226c9fe22a910c782ce5076e2', 'Professional', 0),
(18514, '670967a59fa02', 'en', 'acd381e68b92357896c0856efebb3666', 'Smart', 0),
(18512, '670967a59f6cf', 'en', '28d5d53226be8aa8da42d9cbdd312e62', 'Casual', 0),
(18511, '670967a59f537', 'en', '292b2a47cb8a54678be1574cbd38b405', 'Conversational', 0),
(18510, '670967a59f3f2', 'en', '21635eeb03ed55ffbecab778bc03dcc7', 'Assertive', 0),
(18509, '670967a59f2bc', 'en', '3d1d09f527bf9f369ff58b4d858cbbad', 'Respectful', 0),
(18508, '670967a59f17c', 'en', '2ad31677fd0acbbd52c890c633dd5808', 'Motivating', 0),
(18507, '670967a59f045', 'en', 'd3eccf1f42894b31bc0f2e6a2fd0c0b3', 'Optimistic', 0),
(18506, '670967a59ef0b', 'en', '5ac37abb27822d9e97e825d6f026afbf', 'Serious', 0),
(18504, '670967a59ec81', 'en', '275b5990f721a6b871e9e94999ae7ca2', 'Informal', 0),
(18505, '670967a59edbc', 'en', '3ee7a1dfb832baf6c0b1bb3ea4a5e6b9', 'Humorous', 0),
(18502, '670967a59e9f4', 'en', 'f5c0d5ed7af24d3aa55b4666cc4596a7', 'Funny', 0),
(18503, '670967a59eb42', 'en', '557c6481538b93bfe0a10a1cbc11aa07', 'Formal', 0),
(18501, '670967a59e8a4', 'en', '5391f9a882a54c787b206138ed6d28b0', 'Informational', 0),
(18500, '670967a59e726', 'en', '03fdbf12e03a4cd1409b84abe2b631df', 'Friendly', 0),
(18499, '670967a59e5d3', 'en', '8b0c0f27b0034472e15fb4a4a5d6feb5', 'Enthusiastic', 0),
(18498, '670967a59e4c1', 'en', 'ba4e76953081000d7b6f49749dd15794', 'Witty', 0),
(18497, '670967a59e39f', 'en', '79a00d459791fcf1e9307a1195fc8938', 'Polite', 0),
(18496, '670967a59e269', 'en', '40e84c746b734612d78aa872e34c1534', 'OpenAI just support size 256x256, 512x512, 1024x1024', 0),
(18495, '670967a59e15a', 'en', '16ec21834e1af2fc51d0fcf2ff183182', 'Suggestion is required', 0),
(18494, '670967a59e04b', 'en', '693e6e08de0f9ebd58c3a89f1f8a0a64', 'OpenAI connection timeout', 0),
(18493, '670967a59df37', 'en', 'a282ec5ea96ccdf83ca8aebb89ab7abf', 'You\'ve used the reaching of the limit of %s OpenAI tokens', 0),
(18492, '670967a59de11', 'en', '4d3972fe97082bc735d8109f0df30499', 'Please configure Open API Key to use this feature.', 0),
(18491, '670967a59dcf0', 'en', '4dda4931304a29c8e4d14679f6580884', 'OpenAI Generate Image', 0),
(18490, '670967a59dbcc', 'en', '1c55d0da43dfd288a328815688485d65', 'OpenAI Generate Content', 0),
(18489, '670967a59daa1', 'en', '3a690182224f87a946d931942f2b5afe', 'AI Image', 0),
(18487, '670967a59d883', 'en', '69395514475bf56538ca9a1a1a48ac61', 'Generate Image', 0),
(18488, '670967a59d992', 'en', 'afa004c717d8b1358f5f300e8558f29e', 'Limit tokens', 0),
(18486, '670967a59d771', 'en', '90c4d1e4d8761516d78cac3fd5544cb6', 'Generate Content', 0),
(18485, '670967a59d65a', 'en', '98f770b0af18ca763421bac22b4b6805', 'Features', 0),
(18484, '670967a59d534', 'en', '3568bcb864a18a0102a239ffab874585', 'Maximum Length', 0),
(18483, '670967a59d411', 'en', '0f78b20318b5aef4dca6dbae5051960a', 'Suggestion', 0),
(18482, '670967a59d2e1', 'en', '61c9fedb37349bde3a34ec3320426857', 'Dall-E-3', 0),
(18481, '670967a59d1c9', 'en', '990eeb3b0a28f4fecb097cd33913ad48', 'Dall-E-2', 0),
(18480, '670967a59d0b6', 'en', '31ec649e1f4372cd5868caee902d691c', 'Get OpenAI access token at here:', 0),
(18479, '670967a59cfa4', 'en', '2b1d805f8438f5296453b5de260a930e', 'Maximum Ouput Length', 0),
(18478, '670967a59ce8a', 'en', '972d103e987d0136ec2b5dd65ed58921', 'Maximum Input Length', 0),
(18477, '670967a59cd78', 'en', '4dbe60250a57162ac5205a71f8c6ef81', 'Default Creativity', 0),
(18476, '670967a59cc64', 'en', '19c0753e9d4dd73ea059a943ea279372', 'Default Tone Of Voice', 0),
(18475, '670967a59cb24', 'en', '0a5b168f2a7967a8455954588f43949d', 'Default Dall-E Model', 0),
(18474, '670967a59c9e0', 'en', '2626a8c7d46840bd46e490db916e0417', 'Default Openai Model', 0),
(18473, '670967a59c899', 'en', 'a207cf4af484ed122e872dc428587439', 'Open AI API keys', 0),
(18472, '670967a59c783', 'en', '0523b13262b12c215d8009938f5c14f1', 'OpenAI', 0),
(18471, '670967a59c662', 'en', '7a262cb0d3d917313c8ba12f996fe83c', 'Important:', 0),
(18470, '670967a59c550', 'en', 'd380bc4996db846896ea499b9bd495dd', 'Get Beamer product id at here:', 0),
(18469, '670967a59c43d', 'en', '51c0a469b84b0541539b936dda1d4221', 'Display again (minute)', 0),
(18468, '670967a59c300', 'en', '0fb9ca28c692803b0d4aec9c579fe563', 'Poupup ID', 0),
(18467, '670967a59c1ed', 'en', 'e7cf0c042bb35c701919d18e70bebd26', 'Beamer product id', 0),
(18466, '670967a59c0d9', 'en', 'be8d1f91bb457a932b1a4af0fcbd2373', 'Set field HTML SELECTOR is beamer-notification at here:', 0),
(18465, '670967a59bfc1', 'en', '278c491bdd8a53618c149c4ac790da34', 'Template', 0),
(18464, '670967a59be99', 'en', '9e0c686234b0b77db6bf103d2585860c', 'Cannot found email template', 0),
(18463, '670967a59bd83', 'en', '56c34c6410dd45c5cec44149ad0ce037', 'Privacy policy', 0),
(18462, '670967a59bc6c', 'en', 'e4045598261988d9988c594243a9434d', 'Terms of service', 0),
(18461, '670967a59bb48', 'en', 'f379cc42ad476900e178e1c4191d4af2', 'Thank you for using our service', 0),
(18459, '670967a59b8fe', 'en', 'd7f2615c71a1567cc13cf3a7f7de0aea', 'Encryption', 0),
(18460, '670967a59ba1c', 'en', '06df33001c1d7187fdd81ea1f5b277aa', 'Actions', 0),
(18458, '670967a59b7cc', 'en', '60aaf44d4b562252c04db7f98497e9aa', 'Port', 0),
(18457, '670967a59b6a4', 'en', '9aa1b03934893d7134a660af4204f2a9', 'Server', 0),
(18456, '670967a59b569', 'en', '90ed58883831551ef960da4f7cde1240', 'Sender name', 0),
(18455, '670967a59b424', 'en', '31df4171f2ebec0b6f84d0cc0b91722a', 'Sender email', 0),
(18454, '670967a59b2a8', 'en', '97c6cd2205e0c00a18bc7eec87dfed63', 'Sender information', 0),
(18453, '670967a59b173', 'en', 'c2239a92bde29f0a9f9173193cc2fe00', 'SMTP', 0),
(18452, '670967a59b03e', 'en', '4dfbb099eafd3c82e033bf92946d3ce6', 'Mail', 0),
(18451, '670967a59aefe', 'en', '96a074a2fe00ee5a5e18b61cc4b5c8b8', 'Mail Protocol', 0),
(18450, '670967a59adca', 'en', 'c7892ebbb139886662c6f2fc8c450710', 'Subject', 0),
(18449, '670967a59ac8d', 'en', '3fdf18d831cf07de07a47df91553df5a', 'Activation Email', 0),
(18448, '670967a59ab45', 'en', '5bd95453a87805acf9a711d9e43e4a2b', 'Paypent success email', 0),
(18447, '670967a59aa0f', 'en', '5c11b08b55e3f9e369b188c39f56c189', 'Renewal reminders email', 0),
(18446, '670967a59a8d9', 'en', 'b0361b6542e852f928829a523c6fa93e', 'Forgot password email', 0),
(18445, '670967a59a798', 'en', 'cd398a41e889e7c964b7e15396b51dd0', 'Welcome email', 0),
(18444, '670967a59a65f', 'en', '0d69222bafbd366586a556f38faa8a3d', 'Activation email', 0),
(18443, '670967a59a525', 'en', 'ec211f7c20af43e742bf2570c3cb84f9', 'Add', 0),
(18442, '670967a59a3d3', 'en', '58796f93f68f4a82447faac8751ed9bc', 'TSL', 0),
(18441, '670967a59a297', 'en', 'ea52c36203c5f99c3ce2442d531b1a22', 'SSL', 0),
(18439, '670967a599fc9', 'en', '336fff487168a9f8f056c92c41a7c813', 'SMTP Encryption', 0),
(18440, '670967a59a119', 'en', 'b50339a10e1de285ac99d4c3990b8693', 'NONE', 0),
(18438, '670967a599e8a', 'en', '63ede2e53d7a100acb8f97a618bb70c8', 'SMTP Port', 0),
(18437, '670967a599d49', 'en', '13dfab74d4f99be29bd6c7142135b34e', 'SMTP Password', 0),
(18436, '670967a599be5', 'en', 'bf4f9ce507b4480bcd90f2b0bd97cc98', 'SMTP Username', 0),
(18435, '670967a599a8c', 'en', '2e97c522fea3ff212e662a50235bfdf5', 'SMTP Server', 0),
(18434, '670967a598f68', 'en', '116ae1a67a243cee65b13a7bd11b6d01', 'Add new SMTP server', 0),
(18433, '670967a598e13', 'en', 'be82728a68d9cfb729739e166919ea30', 'Email Configuration', 0),
(18432, '670967a598a72', 'en', '4becb5e7db4c3e6323921fd8b0094ab9', 'Manage user roles', 0),
(18431, '670967a59824e', 'en', '73be97858912ef87f7a91b8a1451e9f9', 'Configure mail server', 0),
(18430, '670967a598109', 'en', 'd6941718cee1e83f3f01dabbc00f1212', 'Report your users', 0),
(18429, '670967a597fd3', 'en', '5bfc97892e5157a10fae07328873eddd', 'Email contents', 0),
(18428, '670967a597e9d', 'en', '98151e30f15858fd6acf3ab518671484', 'List all your users', 0),
(18427, '670967a597d63', 'en', '13a44cb3c08c1c40a3c5b62152538ee8', 'Email template', 0),
(18426, '670967a597c1f', 'en', 'b952116ada894e2d6b6e5e34906e9b65', 'Mail template', 0),
(18425, '670967a597ae3', 'en', 'f2ae9c893f4ae34ca5fa51e56e3afe88', 'Configure your website', 0),
(18424, '670967a5979a2', 'en', 'bf20dad9ee408d0d2876fb2e8c00f53f', 'Language package is invalid', 0),
(18423, '670967a59787b', 'en', '4f60870033105ab53eb86cab1d1fb3c5', 'Upload csv file failed.', 0),
(18422, '670967a597761', 'en', '6c47c0f5ba55c5e7382e97a2d5c5b01f', 'Language item does not exist', 0),
(18421, '670967a597643', 'en', 'fe8aa518ed5b1eea463f25f1275ca0f8', 'This language already exists', 0),
(18420, '670967a5974f2', 'en', '193e8eb4baecfd1e987563739f5e7767', 'Icon is required', 0),
(18419, '670967a5973a5', 'en', '8982e78bc1bf80b6c5e4ff785af304aa', 'Text direction is required', 0),
(18418, '670967a597250', 'en', 'f5c6a8948ffb0b785129ec80525b8ca2', 'Code is required', 0),
(18416, '670967a596f9d', 'en', 'ff0f4960555ff95b5cdacd4468cea37f', 'Name is required', 0),
(18417, '670967a5970f4', 'en', '898832632b77a785a9a95445ff3c5857', 'Status is required', 0),
(18415, '670967a596e6f', 'en', '9dffbf69ffba8bc38bc4e01abf4b1675', 'Text', 0),
(18414, '670967a596d32', 'en', 'b5a15486ab3b0c1d231de03a783f79d4', 'Cannot found language you want delete', 0),
(18413, '670967a596c17', 'en', 'e325fb2bd63497b77c1c46ee6a4001a0', 'Import successfully', 0),
(18412, '670967a596afb', 'en', '9eadfdcdacef4352a2cd75c29dbb6fd0', 'Cannot found files json to upload', 0),
(18411, '670967a5969db', 'en', '72d6d7a1885885bb55a565fd1070581a', 'Import', 0),
(18410, '670967a5968a6', 'en', '0095a9fa74d1713e43e370a7d7846224', 'Export', 0),
(18409, '670967a596754', 'en', 'deccbe4e9083c3b5f7cd2632722765bb', 'Translate', 0),
(18408, '670967a59661b', 'en', '8a756d785da0c58a0fef97fe9c1b654a', 'Automatically translate languages using Google Translate. Do not select if you do want to translate manually', 0),
(18407, '670967a5964dd', 'en', '34bc53ba2816c9934f3ce024bb0f291e', 'Select language you want translate', 0),
(18406, '670967a5963a3', 'en', 'c5836008c1649301e29351a55db8f65c', 'Flag', 0),
(18405, '670967a596266', 'en', '8843240ab3b8386dc4ace34b3b406f3d', 'Select language code', 0),
(18404, '670967a596111', 'en', '49ee3087348e8d44e1feda1917443987', 'Name', 0),
(18403, '670967a595fd6', 'en', 'efe01da942ed68b700b911f5a1b131a7', 'RTL', 0),
(18402, '670967a595e98', 'en', '3e35661f311d49f66eccb1bc2ea4de46', 'LTR', 0),
(18401, '670967a595d4b', 'en', '9480c755c5538ec0fb2678a1ed834506', 'Text direction', 0),
(18400, '670967a595c06', 'en', 'f40f0a146b015acb0b4c5f5e933d8055', 'Translate to', 0),
(18399, '670967a595ac4', 'en', 'dc430df904a27a331f563378b7358d4b', 'Please select an account', 0),
(18398, '670967a595971', 'en', '55b7851b242ddf4806f7273d70b47445', '%s accounts', 0),
(18397, '670967a59582a', 'en', '23ce0644d91939df873875e968ac4cb9', 'Select accounts', 0),
(18396, '670967a5956e1', 'en', 'f230ce7c467ab27a08261c4556e595ef', 'Group manager', 0),
(18395, '670967a595586', 'en', 'c6b18d6f7392500bc6b952018216baff', 'Updated caption', 0),
(18394, '670967a595437', 'en', '1d7fe6d6dfa93b56a491d0e6e72281e2', 'Create new folder successfull', 0),
(18393, '670967a595327', 'en', '9e8e01dde2a46cfe2812ea89bbd9b6a9', 'Folder name is required', 0),
(18392, '670967a595204', 'en', '9450b20024fd4f65a197a18d05963d31', 'Url is required', 0),
(18391, '670967a5950f4', 'en', '620072a08b8751bc8b31f0f636314369', 'Couldn\'t get file type', 0),
(18390, '670967a594fdb', 'en', '94cc5da10ed9467d9dee0964eb7c3679', 'Couldn\'t find the media', 0),
(18389, '670967a594ecb', 'en', '4d68b1bd544431136d4b40316c36515e', 'There was an error uploading the file.', 0),
(18388, '670967a594db1', 'en', '9190ffabfd6590dab2f23dc60ab1ee8f', 'The filetype you are attempting to upload is not allowed', 0),
(18387, '670967a594c96', 'en', '408d314d5281398dcc19911f30e54573', 'File saved successfully', 0),
(18386, '670967a594b86', 'en', 'b78d09ff06a502160dd03ef99978952d', 'Advanced features', 0),
(18385, '670967a594a59', 'en', '339f1fd6617fe2a634679fdabb5983f3', 'Max. file size (MB)', 0),
(18384, '670967a594939', 'en', 'ad554e604fabcafe7e35f4826c907425', 'Max. storage size (MB)', 0),
(18383, '670967a594817', 'en', 'e566fe9aef1502d69ccdbe28e1957535', 'Enable/Disable', 0),
(18381, '670967a5945e0', 'en', 'c03d53b70feba4ea842510abecd6c45e', 'Photo', 0),
(18382, '670967a594708', 'en', 'f62ef472ce6cd891d4dfd0dc0ed926f7', 'Image Editor', 0),
(18380, '670967a5944b4', 'en', '6622c14ce91b6b9683505626a5eebdd2', 'File type', 0),
(18379, '670967a5943a1', 'en', '1fc32ac5c51f03d5fc8d169acb80803e', 'File picker', 0),
(18378, '670967a594280', 'en', '86f03349e5a9b0b36155770fefcb687a', 'File manager', 0),
(18377, '670967a594170', 'en', '0774459738eea15ab53f4485d0e14394', 'Pixabay Video', 0),
(18374, '670967a593e29', 'en', 'ab41fa3934c92bec341f7fed56d5913d', 'Pexels Photo', 0),
(18375, '670967a593f52', 'en', '4f0fa14285e13d6dfee19abf2676d03f', 'Pexels Video', 0),
(18376, '670967a594061', 'en', '22152a569b0d6c788122b28114dbfa8e', 'Pixabay Photo', 0),
(18373, '670967a593d17', 'en', 'dff358ae83e3ef09735ced244fd41554', 'Unsplash', 0),
(18372, '670967a593c05', 'en', '2635a7c5db758c1c41843c360b531da0', 'Search Media Online', 0),
(18371, '670967a593ae4', 'en', 'f0f020a726d25d088a5d3b15037e7d9c', 'Select media', 0),
(18370, '670967a5939c6', 'en', '0295aadb5d5fab97b66bb247c9cfb030', 'Drag media here to post', 0),
(18369, '670967a5938b2', 'en', '2a83723db914aecd9197953b58dd99ba', 'Drop here', 0),
(18368, '670967a593783', 'en', 'd8f84280a333dd718a75e89baa79e899', 'Click this link to create OneDrive app:', 0),
(18367, '670967a593663', 'en', 'ab0a44b7763dbe3966e9c71b7f3cc558', 'Click this link to create Dropbox app:', 0),
(18366, '670967a59354a', 'en', 'f877225314a5a7774ca45e19942608ed', 'Click this link to create Pixabay app:', 0),
(18364, '670967a593325', 'en', '0cb06c0491c266352d84d2a25a773420', 'Click this link to create Unsplash app:', 0),
(18365, '670967a593437', 'en', '0491df2a52ae0aa3ceb2ffe71d2afa6f', 'Click this link to create Pexels app:', 0),
(18363, '670967a593206', 'en', 'f66bfca5e53021633e0da0ebce324afd', 'REDIRECT URI PATTERN: ', 0),
(18362, '670967a5930ef', 'en', '4dc446684297e51ff0f88e7636dd71a5', 'REDIRECT URI: ', 0),
(18361, '670967a592fdb', 'en', '3f25fcca7ac4d5b0859a9cff9fa44316', 'Click this link to create Adobe Express app:', 0),
(18360, '670967a592eb4', 'en', '9dc86d3e6e98165506aca60acb555da8', 'Click this link to create Contabo S3 app:', 0),
(18359, '670967a592d9f', 'en', 'c80153bd578570b01cb56afd5d9112e0', 'Click this link to create Amazon S3 app:', 0),
(18358, '670967a592c83', 'en', '3ad39fa721e4d05a13f8875ed4e24746', 'OneDrive API Key', 0),
(18357, '670967a592b53', 'en', 'f79cd76b16e526d536ec5f9e3a3dbe9d', 'OneDrive', 0),
(18356, '670967a592a2c', 'en', '8115871db1fa2a0ce0d90f83ff9311a3', 'Dropbox API Key', 0),
(18355, '670967a59291c', 'en', 'f92aa92725095d5531f54b4589d99264', 'Dropbox', 0),
(18354, '670967a59280a', 'en', '2a9fc9efe56971027f8c92eff8dc0c39', 'Google Client ID', 0),
(18352, '670967a5925ce', 'en', '656a6828d7ef1bb791e42087c4b5ee6e', 'API key', 0),
(18353, '670967a5926e0', 'en', 'cfa4f36bb6dd35bf435e69bfffa88df5', 'Google API Key', 0),
(18351, '670967a5924b4', 'en', 'e500e94f457ddd88824c88fda548bed2', 'Application ID', 0),
(18350, '670967a59238b', 'en', '38a243786dad309a9dd0903707e37e7c', 'Public URL', 0),
(18349, '670967a59225c', 'en', '1d606ad48cfdb776c19c079d7ecf686c', 'Bucket Name', 0),
(18348, '670967a59214a', 'en', 'dd3e3ce4a46ce581c8a9c659187f78ba', 'Secret Access Key', 0),
(18347, '670967a592034', 'en', '2e3a68ed5a089edce456e8a3453a470d', 'Access Key', 0),
(18346, '670967a591f17', 'en', 'f447ac856e7e72435904956e3b15f433', 'Region', 0),
(18345, '670967a591e05', 'en', 'b1ddf7237c424d8d5ecb66d0dc52ab9b', 'Allow upload file via url', 0),
(18343, '670967a591bdb', 'en', '84fff1928f5d74b84cc40d601b4d5bd5', 'Medias per page', 0),
(18344, '670967a591cee', 'en', 'e0d254ac9dfce5c2dd8700be5c71df04', 'Allow file extensions', 0),
(18340, '670967a5918a0', 'en', 'fd1dd0c603be8170f9eae0be9f2f6afb', 'Direct', 0),
(18341, '670967a5919b2', 'en', '270fcb785810d0206945029bb05f4e97', 'Amazon S3', 0),
(18342, '670967a591ac4', 'en', '0fa017099647ef2a03f1e537a1876402', 'Contabo S3', 0),
(18339, '670967a591781', 'en', '86118091456e01ebf4e3bf925cb45647', 'Stogare server', 0),
(18338, '670967a591671', 'en', 'e0daf39823ec1a1a7878c9718f063d5f', 'Google Drive', 0),
(18336, '670967a591446', 'en', '3d9b9c52ec13731135a4abdf417f4dcf', 'Unsplash (Search & Get Media Online)', 0),
(18337, '670967a591563', 'en', '1d03664130ae45b89e2a4e99c320e894', 'Pexels (Search & Get Media Online)', 0),
(18335, '670967a591323', 'en', '0bd33c15c1ecedfdcf92fbfd97da8312', 'Adobe Express - Image editor', 0),
(18334, '670967a59120a', 'en', 'aed26460d0242a507bd02c734e169a9c', 'Contabo S3 - Simple Storage Service', 0),
(18333, '670967a5910f1', 'en', '33cd085a01349195d85c1abb10487ca1', 'Amazon S3 - Simple Storage Service', 0),
(18332, '670967a590fc7', 'en', '52ef9633d88a7480b3a938ff9eaa2a25', 'Others', 0),
(18331, '670967a590eb8', 'en', 'f28128b38efbc6134dc40751ee21fd29', 'Documents', 0),
(18330, '670967a590da6', 'en', 'bcd1b68617759b1dfcff0403a6b5a8d1', 'PDF', 0),
(18328, '670967a590b6b', 'en', 'ed04f9c371129ff58b711ee13f43b095', 'Audios', 0),
(18329, '670967a590c8f', 'en', 'cc8d68c551c4a9a6d5313e07de4deafd', 'CSV', 0),
(18326, '670967a59093e', 'en', 'fff0d600f8a0b5e19e88bfb821dd1157', 'Images', 0),
(18327, '670967a590a56', 'en', '554cfab3938e21d9270bd6b75931f96f', 'Videos', 0),
(18325, '670967a590806', 'en', '96b0141273eabab320119c467cdcaf17', 'Total', 0),
(18324, '670967a590689', 'en', '019d1ca7d50cc54b995f60d456435e87', 'Used', 0),
(18322, '670967a59040e', 'en', '6311ae17c1ee52b36e68aaf4ad066387', 'Other', 0),
(18323, '670967a59055d', 'en', '4f0b453b6577ef60d9e8e57c30005b7b', 'Media info', 0),
(18321, '670967a5902d6', 'en', '963ab0bbea32f1f9d19afb00d08be14d', 'Zip', 0),
(18320, '670967a590193', 'en', 'b22f0418e8ac915eb66f829d262d14a2', 'Audio', 0),
(18319, '670967a590064', 'en', '0945359809dad1fbf3dea1c95a0da951', 'Document', 0),
(18316, '670967a58fcca', 'en', 'be53a0541a6d36f6ecb879fa2c584b08', 'Image', 0),
(18317, '670967a58fdfb', 'en', '34e2d1989a1dbf75cd631596133ee5ee', 'Video', 0),
(18318, '670967a58ff2a', 'en', 'e4204641574e4827600356b4dcacd276', 'Pdf', 0),
(18315, '670967a58fb90', 'en', '74b3df98d5d1417597328786482b6bad', 'All Media', 0),
(18314, '670967a58fa60', 'en', '5ca219b54399500b176823f866ee1383', 'Media Type', 0),
(18313, '670967a58f92d', 'en', '48abd7fae8de549e4271afaf506bb800', 'Enter keyword', 0),
(18312, '670967a58f7e9', 'en', 'd7778d0c64b6ba21494c97f77a66885a', 'Filter', 0),
(18310, '670967a58f50f', 'en', '6ac603758d7d2683d14abd0463fa11ab', 'Image editor', 0),
(18311, '670967a58f6b2', 'en', 'f21a875edc13513f2c31653491972dad', 'Adobe Express', 0),
(18309, '670967a58f3c4', 'en', 'b06ea2918bd6327aaf7f66a19e778d09', 'Enter file url', 0),
(18308, '670967a58f28c', 'en', '7fb35d0b7aec2daf6ea95252b78d84a0', 'Upload by url', 0),
(18307, '670967a58f153', 'en', 'cc27bdc4fdf6042a63931955907149ee', 'Drop files to upload', 0),
(18306, '670967a58f00a', 'en', '9430d800f68b6db309976b570a9315c5', 'Browser Files', 0),
(18304, '670967a58ede1', 'en', 'a2de334d2b9b7b8a0ef4f5e11a9f31b4', 'Drag & Drop files here', 0),
(18305, '670967a58eef8', 'en', '3a2d5fe857d8f9541136a124c2edec6c', 'Or', 0),
(18303, '670967a58eccb', 'en', '91412465ea9169dfd901dd5e7c96dd99', 'Upload', 0),
(18302, '670967a58ebaa', 'en', '0d0a9cfd8f8c6876dd0a4b27d18c388c', 'New folder', 0),
(18301, '670967a58ea93', 'en', '86c1ed4ed6f23ddfbf0aa971aebff894', 'Deselect All ', 0),
(18300, '670967a58e980', 'en', '4c41e0bd957698b58100a5c687d757d9', 'Select all', 0),
(18299, '670967a58e84d', 'en', '2a20f3775a5fafe9762f448206ba8f82', '%d files', 0),
(18298, '670967a58e73d', 'en', '963d3a5d61965188e17a3a03688235db', '%dMB', 0),
(18297, '670967a58e62a', 'en', 'ee2d3754b6e7f57898d9d8670f78ae71', 'Advanced options', 0),
(18296, '670967a58e513', 'en', '3b563524fdb17b4a86590470d40bef74', 'Media', 0),
(18295, '670967a58e3f2', 'en', 'b0f2b97dc5d2b76b26e040408bb1d8af', 'Folder', 0),
(18294, '670967a58e2d9', 'en', 'e2638644c5de6338d3858279fd7fb8f1', 'Your browser does not support the video tag.', 0),
(18293, '670967a58e1c2', 'en', '483a5da192f46e3cfe8391d3ef234fc4', 'FAQs', 0),
(18292, '670967a58e08b', 'en', '7d5a6969802bb5e1d931b510a8fdb3ba', 'Answers', 0),
(18291, '670967a58df71', 'en', 'a97ea56b0e00b2379736ae60869ff66a', 'Question', 0),
(18290, '670967a58de50', 'en', '0323de4f66a1700e2173e9bcdce02715', 'Logout', 0),
(18289, '670967a58dd00', 'en', '1e1cc9bdeb2f29f5480106aec7e9bc48', 'Now', 0),
(18286, '670967a58d97c', 'en', '988bbeeb80e7e0a6b4651aab5a76b413', 'Millisecond', 0),
(18287, '670967a58daaa', 'en', '1f14b3811ca5de688daa740d8471249e', 'Microsecond', 0),
(18288, '670967a58dbbd', 'en', '45c10605e0a492fbe7a3eac258cd1e81', 'Time Zone', 0),
(18285, '670967a58d859', 'en', 'c22cf8376b1893dcfcef0649fe1a7d87', 'Second', 0),
(18284, '670967a58d73d', 'en', '62902641c38f3a4a8eb3212454360e24', 'Minute', 0),
(18280, '670967a58d2ba', 'en', '3964fd83339fec5014c831822005653a', 'Choose Time', 0),
(18281, '670967a58d3d5', 'en', '46dd4094320d81541aa9812f43f81a11', 'Wk', 0),
(18282, '670967a58d4ec', 'en', 'a76d4ef5f3f6a672bbfab2865563e530', 'Time', 0),
(18283, '670967a58d61f', 'en', 'b55e509c697e4cca0e1d160a7806698f', 'Hour', 0),
(18278, '670967a58d067', 'en', '14230d11143a03f4330c6433d5032a9d', 'Prev', 0),
(18279, '670967a58d196', 'en', 'f92965e2c8a7afb3c1b9a5c09a263636', 'Done', 0),
(18277, '670967a58cf2e', 'en', '10ac3d04253ef7e1ddc73e6091c0cd55', 'Next', 0),
(18276, '670967a58cdf3', 'en', 'e55bb1ae59b6a64858a85a2f48c53036', 'Sa', 0),
(18275, '670967a58ccb3', 'en', 'fa717ba17306cd76900510df8ac8013e', 'Fr', 0),
(18274, '670967a58cb72', 'en', 'eeeb9a8eb45dd351d9ec0eb4acce66ce', 'Th', 0),
(18272, '670967a58c8d0', 'en', '080502c4fa636ac639bf42b6d2ba01d7', 'Tu', 0),
(18273, '670967a58ca2f', 'en', '485c47a81eb6e3998ec05aca48eda184', 'We', 0),
(18271, '670967a58c795', 'en', 'c08df9bb5fb44242a6291b1eee5d09ad', 'Mo', 0),
(18270, '670967a58c65a', 'en', 'f72c915d8f575a5c0999b5f37b6d99b7', 'Su', 0),
(18267, '670967a58c288', 'en', '78ae6f0cd191d25147e252dc54768238', 'Thursday', 0),
(18268, '670967a58c3c8', 'en', 'c33b138a163847cdb6caeeb7c9a126b4', 'Friday', 0),
(18269, '670967a58c514', 'en', '8b7051187b9191cdcdae6ed5a10e5adc', 'Saturday', 0),
(18266, '670967a58c12e', 'en', '796c163589f295373e171842f37265d5', 'Wednesday', 0),
(18265, '670967a58bfe2', 'en', '5792315f09a5d54fb7e3d066672b507f', 'Tuesday', 0),
(18263, '670967a58bd30', 'en', '9d1a0949c39e66a0cd65240bc0ac9177', 'Sunday', 0),
(18264, '670967a58be93', 'en', '6f8522e0610541f1ef215a22ffa66ff6', 'Monday', 0),
(18262, '670967a58bbc5', 'en', '82331503174acbae012b2004f6431fa5', 'December', 0),
(18261, '670967a58ba7d', 'en', '7e823b37564da492ca1629b4732289a8', 'November', 0),
(18259, '670967a58b80a', 'en', 'cc5d90569e1c8313c2b1c2aab1401174', 'September', 0),
(18260, '670967a58b92a', 'en', 'eca60ae8611369fe28a02e2ab8c5d12e', 'October', 0),
(18258, '670967a58b6ec', 'en', '41ba70891fb6f39327d8ccb9b1dafb84', 'August', 0),
(18257, '670967a58b5a5', 'en', '1b539f6f34e8503c97f6d3421346b63c', 'July', 0),
(18256, '670967a58b45d', 'en', '688937ccaf2a2b0c45a1c9bbba09698d', 'June', 0),
(18255, '670967a58b32d', 'en', '3fcf026bbfffb63fb24b8de9d0446949', 'April', 0),
(18254, '670967a58b1f1', 'en', 'fa3e5edac607a88d8fd7ecb9d6d67424', 'March', 0),
(18253, '670967a58b0bc', 'en', '659e59f062c75f81259d22786d6c44aa', 'February', 0),
(18252, '670967a58af7c', 'en', '86f5978d9b80124f509bdb71786e929e', 'January', 0),
(18251, '670967a58ae48', 'en', 'bdee2628c7d25b020df883734f0b7be4', 'Custom Range', 0),
(18250, '670967a58ad03', 'en', '61e9c06ea9a85a5088a499df6458d276', 'W', 0),
(18249, '670967a58abba', 'en', 'ea4788705e6873b424c65e91c2846b19', 'Cancel', 0),
(18248, '670967a58aa9a', 'en', '9639e32cab248434a17ab32237cb3b71', 'Apply', 0),
(18246, '670967a58a837', 'en', '96165d6df5c2fc0a2d2049848c130c1c', 'This month', 0),
(18247, '670967a58a957', 'en', '80cbddde2192d459a99ee9b8088a6df5', 'Last month', 0),
(18243, '670967a58a4b2', 'en', '13c7d2d737f81f7bf89aed9fbcd0ad55', 'Sat', 0),
(18244, '670967a58a5d1', 'en', '4e6251a059b431419f7090d66bcdc372', 'Last 7 days', 0),
(18245, '670967a58a717', 'en', '996b68f66b2303ad8aea229e9fa625ab', 'Last 28 days', 0),
(18242, '670967a58a378', 'en', 'ac616f844b9a5ea5a827bf7fb99b1ad5', 'Fri', 0),
(18239, '670967a589fe5', 'en', '2ddecde85408faf230652444db78cb72', 'Tue', 0),
(18240, '670967a58a110', 'en', '510c292b1686eb070d9e90a575f74106', 'Wed', 0),
(18241, '670967a58a23d', 'en', 'ed5e8353dfc585f4c6b3a55d1a9fc01d', 'Thu', 0),
(18236, '670967a589c59', 'en', 'd207b4e0bce42a8f1555ce3a05e287f6', 'Dec', 0),
(18237, '670967a589d84', 'en', 'ef6572e4cd58bb39a3f4e82fc64fe9f0', 'Sun', 0),
(18238, '670967a589eba', 'en', 'fd29458ae58ac32a2d8734ed90ad51ec', 'Mon', 0),
(18234, '670967a5899ed', 'en', '594be08882c8e9d5efb9eeb62f303744', 'Oct', 0),
(18235, '670967a589b2e', 'en', '343e6957be77c6247aa2b8d0deb68bd6', 'Nov', 0),
(18233, '670967a5898c2', 'en', 'f04aa7019c490474fa3ce16e93501b57', 'Sep', 0),
(18231, '670967a589609', 'en', 'a2866cd6efaa65c92278d4771a9eaec7', 'Jul', 0),
(18232, '670967a58978f', 'en', '22f1a4667604b8557c9b209c201b4bc6', 'Aug', 0),
(18226, '670967a588ffa', 'en', 'ea171d540ccd5f0669171ef06d3cd848', 'Feb', 0),
(18227, '670967a58912f', 'en', '7ce6b2286a5396e614b8484105d277e0', 'Mar', 0),
(18228, '670967a58925a', 'en', '6d7215c4b3bc4716d026ac46c6d9ae64', 'Apr', 0),
(18229, '670967a589395', 'en', '195fbb57ffe7449796d23466085ce6d8', 'May', 0),
(18230, '670967a5894d2', 'en', 'eb4b40c1221dad5b23fe7ef84d292be1', 'Jun', 0),
(18225, '670967a588eaf', 'en', 'e68564f23e0e939acea76dc3d2bc01bf', 'Jan', 0),
(18224, '670967a588d82', 'en', '1dd1c5fb7f25cd41b291d43a89e3aefd', 'Today', 0),
(18219, '670967a58870b', 'en', 'd01d995f2e21a6cc216736ecf7bb1761', 'Please enter media url or message', 0),
(18220, '670967a588840', 'en', '6e8ab2cb95ad89e629cdc49d794f996c', 'API WhatApp REST', 0),
(18221, '670967a588973', 'en', 'db974238714ca8de634a7ce1d083a14f', 'API', 0),
(18222, '670967a588aa7', 'en', '253108b0243084ab6407278d7904a607', 'Crons', 0),
(18223, '670967a588c55', 'en', '20eb3293dfad17f0f032c419cc0c527b', 'Your plan has expired, and as a result, all current features are disabled. However, it\'s easy to reconnect. Please upgrade or extend your plan.', 0),
(18218, '670967a5885df', 'en', '39b34487212efb0589ecf8c774413d85', 'Phone number is required', 0),
(18215, '670967a58823e', 'en', 'd4b92f080156bba572baae9692a63620', 'This instance ID has not been activated yet', 0),
(18216, '670967a58837a', 'en', '32466288a2ec19f4b13a97ec1b4ecdef', 'Webhook URI Saved', 0),
(18217, '670967a5884b3', 'en', 'c847082b374279ac153fb79ba043c33d', 'Account does not exist', 0),
(18214, '670967a588114', 'en', '2e57977ebdfc34737ed52e1aa2a2be20', 'Webhook URL is not a valid URL', 0),
(18211, '670967a587d7b', 'en', '80fb614d57f24cccd439c78af13e2f9d', 'Cannot connect to WhatsApp server. Please try again later', 0),
(18212, '670967a587ea7', 'en', 'cf9917bdcba49b61c331e444151de881', 'Enable field is required', 0),
(18213, '670967a587fe8', 'en', '535eca16c6d08b042e7ea04d09a23563', 'Webhook URL is required', 0),
(18210, '670967a587c4e', 'en', '1f9ac8eb1198fb759ad3b9bd97f36678', 'Instance ID has been used', 0),
(18209, '670967a587b17', 'en', '62f43ab24cc2080fc1747f47f4ee84d4', 'Instance ID Invalidated', 0),
(18208, '670967a5879e9', 'en', '7b0a18c0257bbc9f680c6787a13f96fb', 'Instance ID generated successfully', 0),
(18206, '670967a587771', 'en', 'b74bcbdb30495fd006702661aaca26a4', 'Access token does not exist', 0),
(18207, '670967a5878bb', 'en', '638a57552510b3ace458bd228721ccb3', 'Instance ID is required', 0),
(18204, '670967a58751b', 'en', 'aba3d4b49c454e1974970e7b5514b001', 'REST API', 0),
(18205, '670967a587645', 'en', 'acf1f7ff49c3c1813db7df0550c352ac', 'Access token is required', 0),
(18202, '670967a5872b8', 'en', 'f01188535c95b7a9b1723134138b8af1', 'Send a media or file with message to a group through the app', 0),
(18203, '670967a5873ee', 'en', '536f3132f1264642bf1e5e3f12f195b6', 'Whatsapp tool', 0),
(18201, '670967a587189', 'en', '61da61d38f004800b803a6e1a8f137e6', 'Send Media & File Message Group', 0),
(18200, '670967a58704a', 'en', 'f9f2e76092cf583df80d9699f7da311c', 'Send a text message to a group through the app', 0),
(18199, '670967a586f07', 'en', '68edc5a030cfacf2fa3117e807c6a8fe', 'Send Text Message Group', 0),
(18198, '670967a586dd9', 'en', 'ddc72bfbdd42bf1021bbeba43e4d81b5', 'Group Api', 0),
(18197, '670967a586ca6', 'en', '4b6df09c2af9db500344d803c5b6e896', 'Just use for send document', 0),
(18196, '670967a586b69', 'en', '9ef9bced30244b5baf475f65593d9046', 'Send a media or file with message to a phone number through the app', 0),
(18195, '670967a586a3f', 'en', '656e25bf267b4ac126c9c16942f1a9ef', 'Send Media & File', 0),
(18194, '670967a586914', 'en', 'd06704d0e06644789d11f52e264aad4a', 'Send a text message to a phone number through the app', 0),
(18193, '670967a5867cf', 'en', '60bbdf300ad49bf28b6d3e07b921e854', 'Structure of the POST request body:', 0),
(18192, '670967a5866a1', 'en', '223d358cb50821806dd9605a25627f19', 'Resource URL:', 0),
(18191, '670967a586576', 'en', '33f0dc366da1b2477471a83ee7ec4b38', 'Send Text', 0),
(18190, '670967a58644a', 'en', '84608b11fe6ad202ee8f91a659106530', 'Send Direct Message Api', 0),
(18189, '670967a586314', 'en', '64dfd8f3467d58baaee021f15a51ee68', 'Re-initiate connection from app to Whatsapp web when lost connection', 0),
(18188, '670967a5861e7', 'en', '880b8461cba2e295e1828be8d6eedb0a', 'Reconnect', 0),
(18187, '670967a5860bc', 'en', '758428b508c39eb31b94f1355b3d4e17', 'This will logout Whatsapp web, Change Instance ID, Delete all old instance data', 0),
(18186, '670967a585f87', 'en', 'f251c3b0bc3365973a72fe4893cc627e', 'Reset Instance', 0),
(18184, '670967a585d32', 'en', '837ae07db173bbe25998c4609fe4fab7', 'Reboot Instance', 0),
(18185, '670967a585e5c', 'en', 'eda061b649e8d8ad23e8cb045202f050', 'Logout Whatsapp web and do a fresh scan', 0),
(18183, '670967a585bf8', 'en', '12dc3bb6844e52b857b1652a8691eb7c', 'Get all return values from Whatsapp. Like connection status, Incoming message, Outgoing message, Disconnected, Change Battery,...', 0),
(18182, '670967a585acc', 'en', '6227feb66305c278e957302b6b95fae8', 'Set Receving Webhook', 0),
(18181, '670967a5859a0', 'en', '86f5106a8afa1651361feb8bb5bc00fa', 'Display QR code to login to Whatsapp web. You can get the results returned via Webhook', 0),
(18180, '670967a585874', 'en', '7af079b310c5a2756390ee9293336429', 'Get QR Code', 0),
(18179, '670967a58573b', 'en', '4e2242f221531924f77b7250660af487', 'Params', 0),
(18178, '670967a585610', 'en', '6b4eb3ba6de1a7c10d8e7fb2e21701c7', 'Create a new Instance ID', 0),
(18177, '670967a5854e5', 'en', '43f8527e733785e2ca7a92853d30e4f7', 'Create Instance', 0),
(18176, '670967a5853a8', 'en', 'a02439ec229d8be0e74b0c1602392310', 'POST', 0),
(18175, '670967a58527b', 'en', '9f391801b2ff80158a5142bb44e48206', 'Instance Api', 0),
(18174, '670967a58514e', 'en', '6efa67dd300a75de419a7a97b24155e8', 'Your Access Token:', 0),
(18173, '670967a585019', 'en', '429e540733f0487f757c87dee45878d4', 'An Unexpected Error Occurred', 0),
(18172, '670967a584eee', 'en', '207412b55fa1d6d010ac2f5a8ed67bd4', 'Validate exapmle: 841234567890, 840123456789', 0),
(18171, '670967a584dc3', 'en', 'eec1181df6638aa3c60ff4f26b58d0e4', 'Ex: {Hi|Hello|Hola}', 0),
(18170, '670967a584c95', 'en', 'b3e5527b70d5d53df81ab5fb5761d7a3', 'Random message by Spintax', 0),
(18169, '670967a584b62', 'en', 'ca9874b9f275ef51408e7938086086db', 'Text & Media', 0),
(18168, '670967a584a36', 'en', '48bfcee4ea9f603ad1bf6a64499efc56', 'Sent to', 0),
(18167, '670967a58490b', 'en', 'd95de909a20dea446cf7b48640513d8a', 'Except contacts', 0),
(18166, '670967a5847cc', 'en', '72fc0364c0569b567018e734b6179af8', 'Resubmit message only after (minute)', 0),
(18165, '670967a5846a1', 'en', '03937134cedab9078be39a77ee3a48a0', 'Group', 0),
(18164, '670967a584573', 'en', '2dd4472245a696bc0b4b944db2a8b519', 'Individual', 0),
(18163, '670967a58443d', 'en', 'b1c94ca2fbc3e78fc30069c8d0f01680', 'All', 0),
(18162, '670967a584311', 'en', '8625e1de7be14c39b1d14dc03d822497', 'Tools', 0),
(18161, '670967a5841da', 'en', 'bcd95899e1214ac1d156b3739f494306', 'Caption is required', 0),
(18160, '670967a58409f', 'en', '4a0afcb64de2bf3baea95f1c422157e7', 'Write a caption', 0),
(18159, '670967a583f73', 'en', '0d4abcd9510b13d78a3025cdc129e58e', 'Save caption', 0),
(18158, '670967a583e46', 'en', '663f5d232df69836d2557c88dc06c483', 'Get Caption', 0),
(18156, '670967a583bbe', 'en', '455a72c195804422e61122b62d44dc4d', 'Enter caption title', 0),
(18157, '670967a583d11', 'en', 'e0626222614bdee31951d84c64e5e9ff', 'Select', 0),
(18155, '670967a583a92', 'en', '272ba7d164aa836995be6319a698be84', 'Caption', 0),
(18154, '670967a583966', 'en', 'be8df1f28c0abc85a0ed0c6860e5d832', 'Blog', 0),
(18152, '670967a5836ff', 'en', '47d200bafe49f3b348d9e41f557ba380', 'Content is required', 0),
(18153, '670967a583830', 'en', '0e14bfaec163534638152aa11ec70ad4', 'Image is required', 0),
(18150, '670967a583491', 'en', '205e90df3a7bb9ec1df5133336c9421c', 'Title is required', 0),
(18151, '670967a5835cd', 'en', '359ab544faf5452066b1eb6765798687', 'Description is required', 0),
(18149, '670967a583361', 'en', 'f15c1cae7882448b3fb0404682e17e61', 'Content', 0),
(18148, '670967a583225', 'en', 'cda5132955c43b0ac7ae8adfa27cc35e', 'Select file', 0),
(18146, '670967a582fb1', 'en', '189f63f277cd73395561651753563065', 'Tags', 0),
(18147, '670967a5830e1', 'en', 'b7c161bb87bb0308fb25e6f68d0a5632', 'Thumbnail', 0),
(18145, '670967a582e82', 'en', 'b78a3223503896721cca1303f776159b', 'Title', 0),
(18143, '670967a582bf8', 'en', 'e240529b1c74e5cb9a8533fb7b74c0ea', 'Login & Auth', 0),
(18144, '670967a582d25', 'en', '06933067aafd48425d67bcb01bba5cb6', 'Update', 0),
(18141, '670967a58299d', 'en', 'fcca6dc68255a4e03f3ee4a071700ea8', 'Invalid state', 0),
(18142, '670967a582acc', 'en', '2ea624d388b73c5ad7976bbb9d758a4f', 'Redirecting...', 0),
(18140, '670967a582863', 'en', '051156014e3e00388f9f5eeb3943b90c', 'Wrong captcha try again please', 0),
(18139, '670967a582736', 'en', '45d048c35e3cfd449dc0a1b503cd103a', 'Captcha', 0),
(18138, '670967a582605', 'en', '121be05a55b52b405c302293d6d782cc', 'Unscuccessfull', 0),
(18136, '670967a58239e', 'en', 'b9ab4b647cddd5ede0c15677848e9e59', 'Cannot found this team', 0),
(18137, '670967a5824ca', 'en', '37149b84027f4130547c34229c5addd5', 'Cannot access this team', 0),
(18135, '670967a582270', 'en', '0b23eec3e2eff11c0f4330de7fa96efa', 'To be able to log in, you must give permission for the app to access your email.', 0),
(18134, '670967a582129', 'en', '686f3bd61d71c5b7c6f844e3f34b4a9c', 'Recovery key', 0),
(18132, '670967a581eb7', 'en', '6ab96a5df54aa6aae2bab9ea75ab76c9', 'Confirm new password', 0),
(18133, '670967a581ffc', 'en', 'ad6d68104e793b9408fda88f17c8d2f9', 'New password and confirm password does not match.', 0),
(18131, '670967a581d73', 'en', '3544848f820b9d94a3f3871a382cf138', 'New password', 0),
(18130, '670967a581c46', 'en', '109715467b74bd66639faa5673f707c1', 'Unknown error.', 0),
(18128, '670967a5819be', 'en', 'ad8afaf60ea8011cde22576de9fe786d', 'Your account is banned.', 0),
(18129, '670967a581b02', 'en', 'd5e5b8a34ee4eb4d305ff0b05e5b9b9c', 'The activation email has been resent. Please check your email inbox. If you don\'t see it, please try searching for it in your spam folder.', 0),
(18127, '670967a58188d', 'en', 'abb932d3d34d4e80cd49d43e169f83e7', 'Your account is activated. Back to the login page to login and start using.', 0),
(18126, '670967a58170f', 'en', '2ed6a585528e99f1732d129ba7c4aaa1', 'User does not exist.', 0),
(18123, '670967a581374', 'en', '236df51bb0e6416236e255b528346fca', 'Timezone', 0),
(18124, '670967a5814a3', 'en', 'd65ea92980404b9cafdf0a9b522c8da2', 'The username already exists.', 0),
(18125, '670967a5815d3', 'en', '9214e91adc36657ee6ce8c5671d4764f', 'The email already exists.', 0),
(18119, '670967a580e82', 'en', 'f6039d44b29456b20f8f373155ae4973', 'Username', 0),
(18120, '670967a580fb4', 'en', 'ce8ae9da5b7cd6c3df2929543a9af92d', 'Email', 0),
(18121, '670967a5810ea', 'en', 'dc647eb65e6711e155375218212b3964', 'Password', 0),
(18122, '670967a581242', 'en', '4c231e0da3eaaa6a9752174f7f9cfb31', 'Confirm password', 0),
(18118, '670967a580d45', 'en', '9993039cea3e460750a2248fd8471415', 'Fullname', 0),
(18116, '670967a580acc', 'en', 'f14e18ef93f7a70cb841b2330366f7ff', 'The account you entered does not match any account', 0),
(18117, '670967a580c02', 'en', '92e72935893c7830cdec6ce385be7fff', 'The is a problem on your account. Please try again later', 0),
(18113, '670967a580719', 'en', '5ff230820162b5cc234c09c83f88a5f1', 'Recovery email sent!', 0),
(18114, '670967a580851', 'en', '0caffe1d763c8cca6a61814abe33b776', 'Email is required', 0),
(18115, '670967a580985', 'en', '47be05698f8dd87bb445ceefce6abd0d', 'Password is required', 0),
(18110, '670967a580342', 'en', '6d804006f175741340524bd6ee8b4bd8', 'You need to agree to our terms and conditions.', 0),
(18111, '670967a580480', 'en', '09e5a5be1d140742773376eb6bd0ae66', 'Thank you for your registration! Confirm your email address now to activate your account.', 0),
(18112, '670967a5805be', 'en', 'b8ad746ae730f16d3f108cb2d4a56368', 'Account does not exist.', 0);
INSERT INTO `sp_language` (`id`, `ids`, `code`, `slug`, `text`, `custom`) VALUES
(18109, '670967a5801c3', 'en', '6e62bbfb3b7d4dd9bf020f9c6780bc08', 'Your account is banned', 0),
(18108, '670967a580080', 'en', '63e68809cb958967be7eb29412787e68', 'Your account is not activated', 0),
(18107, '670967a57ff2e', 'en', '0bab7a02676e54f3e29c2478fd6b790f', 'Click this link to create Twitter app:', 0),
(18105, '670967a57fcc4', 'en', 'bb9dcf525c88efc7115dd231e18da73b', 'Click this link to create Google app:', 0),
(18106, '670967a57fde3', 'en', '42e23e6fc4bb37416ea65dac1506d627', 'Twitter login', 0),
(18104, '670967a57fba7', 'en', 'a22a1a7df8bae4e34a39b839da4e97d4', 'Google login', 0),
(18100, '670967a57f6e1', 'en', 'f105aba98c6795b88f0abb12e1cf4250', 'Google reCaptcha V2', 0),
(18101, '670967a57f7f7', 'en', '37c485c8d229d4b72128bc0e06b6064f', 'Facebook login', 0),
(18102, '670967a57f95e', 'en', '5d7b2175cb9defc3f4e640352cd35ca4', 'Callback URL:', 0),
(18103, '670967a57fa76', 'en', '9421f8ebedb29705c995fcf2a358ebee', 'Click this link to create Facebook app:', 0),
(18096, '670967a57f231', 'en', 'cc3212989c1a24226261c5a3d30df454', 'Welcome email for new user', 0),
(18097, '670967a57f388', 'en', 'be546fa8668ed1db33bfd3dfc9d543c3', 'User can change email', 0),
(18098, '670967a57f4a9', 'en', '56f4184f3a9749d1a14ff4696e46191d', 'User can change username', 0),
(18099, '670967a57f5bd', 'en', '08c0015aa7c04c2a3547090511342a40', 'Phone number field  for signup page', 0),
(18095, '670967a57f11d', 'en', '96ec30008a87dd0857e35a716b2cb56b', 'Activation email for new user', 0),
(18092, '670967a57ed85', 'en', '632c9594449737188c71ee1c8534f893', 'Auth', 0),
(18093, '670967a57ee98', 'en', 'a06ed1d01726e0a0b87a748fcb0e99f7', 'Landing page', 0),
(18094, '670967a57f006', 'en', '728fea639f5ad2e6d40b760bdd4a29a8', 'Signup page', 0),
(18091, '670967a57ec6a', 'en', 'eb154810e7eac3c8fe125a186f0930b1', 'Twitter client secret', 0),
(18090, '670967a57eb4a', 'en', 'ee7dc61c9fb631b25c148dee40cdd04e', 'Twitter client id', 0),
(18089, '670967a57ea13', 'en', '9646e959eca5aaf316fc578d3bcbffc0', 'Google client secret', 0),
(18088, '670967a57e8d5', 'en', '6d558567d9a5010faa337a3f08119282', 'Google client id', 0),
(18086, '670967a57e646', 'en', '2a8b40ee3d3d42640abd1981fc32182b', 'Facebook app secret', 0),
(18087, '670967a57e7ad', 'en', 'a678cb25405e4db8f96fcbb8a46cbef6', 'Facebook app version', 0),
(18085, '670967a57e534', 'en', 'ca81c5da8d3796beca28ff399b41ed46', 'Facebook app id', 0),
(18083, '670967a57e2de', 'en', 'f76aa877babf08bf899a249f0123aa1b', 'Google site key', 0),
(18084, '670967a57e41b', 'en', 'c37ffd6d6fd7634a9ad85f473afa0b4e', 'Google secret key', 0),
(18081, '670967a57e0b3', 'en', 'a13367a8e2a3f3bf4f3409079e3fdf87', 'Activate', 0),
(18082, '670967a57e1cb', 'en', 'a1c58e94227389415de133efdf78ea6e', 'Appearance', 0),
(18080, '670967a57df68', 'en', 'cb456215c3333db0551bd0788bc258c7', 'Activated', 0),
(18077, '670967a57dbe2', 'en', '7a1920d61156abc05a60135aefe8bc67', 'Default', 0),
(18078, '670967a57dd02', 'en', '0b3e5b731a0b9f0904f31b76626c423d', 'Custom color', 0),
(18079, '670967a57de38', 'en', '0f6a959cff32e1390fa9285a102f1ac3', 'Frontend themes', 0),
(18076, '670967a57da7f', 'en', 'e78200a05c1bc4a94e7f7af1e3b31798', 'Sidebar icon color', 0),
(18075, '670967a57d967', 'en', '8a0e340cf9a655e49154b9336eeff73c', 'Full dark', 0),
(18074, '670967a57d845', 'en', '5ccb325f644650840aa5340ddb5849e4', 'Sidebar & header light', 0),
(18072, '670967a57d5e4', 'en', '16f880e1ef8a81fb20864823f68ba6c6', 'Full light', 0),
(18073, '670967a57d708', 'en', 'ca6802aee55c713d219a5295e90abc09', 'Sidebar dark', 0),
(18069, '670967a57d223', 'en', 'c3bf447eabe632720a3aa1a7ce401274', 'Open', 0),
(18070, '670967a57d364', 'en', 'eee0168be69b854c20621fc6f01cc3fc', 'Hover', 0),
(18071, '670967a57d4ad', 'en', '45e035baf33a8e403766a606457f8b10', 'Theme color', 0),
(18067, '670967a57cfa8', 'en', '87619531ed25365ff79edf99af594264', 'Sidebar type', 0),
(18068, '670967a57d0e4', 'en', 'd3d2e617335f08df83599665eef8a418', 'Close', 0),
(18066, '670967a57ce5c', 'en', '8c6589e133503e62352be0ab682ee967', 'Backend configure', 0),
(18065, '670967a57cd1d', 'en', '75988da6628e0a0e338f72b178b237c2', 'AI Prompt Templates', 0),
(18064, '670967a57cbda', 'en', 'cc4b0ccd496053962dd9f6ae28da8f37', 'Prompt is required', 0),
(18063, '670967a57ca8f', 'en', 'b7e25993cdd87c0ca464905fceb14fe2', 'Category is required', 0),
(18062, '670967a57c94a', 'en', '99555254ded120e9d704b67afd1bcdb5', 'Category icon is required', 0),
(18061, '670967a57c802', 'en', '578b9876fcdf156b160aada38519babc', 'Category name is required', 0),
(18059, '670967a57c552', 'en', '03368e3c1eb4d2a9048775874301b19f', 'Select category', 0),
(18060, '670967a57c6a1', 'en', 'b718adec73e04ce3ec720dd11a06a308', 'ID', 0),
(18058, '670967a57c3bd', 'en', '3adbdb3ac060038aa0e6e6c138ef9873', 'Category', 0),
(18057, '670967a57c255', 'en', '8aec0dbfe36ef326c179fa9282f9ab58', 'Update Prompt Templates', 0),
(18056, '670967a57c116', 'en', 'f2a6c498fb90ee345d997f888fce3b18', 'Delete', 0),
(18053, '670967a57bcf1', 'en', '4d3d769b812b6faa6b76e1a8abaece2d', 'Active', 0),
(18054, '670967a57be4c', 'en', '7dce122004969d56ae2e0245cb754d35', 'Edit', 0),
(18055, '670967a57bfb2', 'en', '0edd8b69106cd16594aad42e3f61ecf7', 'Are you sure to delete this items?', 0),
(18052, '670967a57bb4c', 'en', '3cab03c00dbd11bc3569afa0748013f0', 'Inactive', 0),
(18049, '670967a57b7a3', 'en', '0557fa923dcee4d0f86b1409f5c2167f', 'Back', 0),
(18050, '670967a57b8fd', 'en', 'bb34a159a88035cce7ef1607e7907f8f', 'Category name', 0),
(18051, '670967a57ba22', 'en', 'b5a7adde1af5c87d7fd797b6245c2a39', 'Description', 0),
(18048, '670967a57b64a', 'en', '1b9d05b3e4051fe74c66057e3aa616a0', 'Find icon at here:', 0),
(18045, '670967a57b29c', 'en', 'ec53a8c4f07baed5d8825072c89799be', 'Status', 0),
(18046, '670967a57b3b8', 'en', '45d74bdb9de5d4f07a7b7eefac42610a', 'Prompt', 0),
(18047, '670967a57b51b', 'en', '817434295a673aed431435658b65d9a7', 'Icon', 0),
(18043, '670967a57b02e', 'en', '5de5c31ec8de1f78d3c51dda6114249c', 'The smart and fast way to publish content to your social media automatically', 0),
(18044, '670967a57b17b', 'en', 'ce2c8aed9c2fa0cfbed56cbda4d8bf07', 'Empty', 0),
(18041, '670967a57ad98', 'en', '1d15edb6b8995677d4066622acd5f9cd', 'You do not have sufficient permissions to use this feature. You need OpenAI permissions to use this feature.', 0),
(18042, '670967a57aeee', 'en', '7d13be8489a7089ca5c3fa2125b58cba', 'Write a Ai_content_generator', 0),
(18038, '670967a57a96e', 'en', '32b919d18cfaca89383f6000dcc9c031', 'Generate', 0),
(18039, '670967a57aac2', 'en', 'be11c74c1dd7f307bb80183a90dc2067', 'Get started', 0),
(18040, '670967a57ac33', 'en', '96d008db67fc0b5551a926842bbb6a71', 'Notification', 0),
(18037, '670967a57a7e4', 'en', 'b186eccee466fc7e984ee1bb010dff83', 'Result number', 0),
(18034, '670967a57a39d', 'en', 'dfc757e8f24c584c93a1e1da2185236d', 'Tone of voice', 0),
(18035, '670967a57a548', 'en', 'cd2319e298c96e765662a687772702e6', 'Creativity', 0),
(18036, '670967a57a690', 'en', '30abd1d6465ebf355e7d7cf0ce36f3ac', 'Add hashtags', 0),
(18033, '670967a57a215', 'en', 'a78cec78d05219029531d1779845cf00', 'Approximate words', 0),
(18030, '670967a579e17', 'en', 'ef61fb324d729c341ea8ab9901e23566', 'Add new', 0),
(18031, '670967a579f60', 'en', 'd35ab31f9cbfaa592bf04b5999cb050f', 'Your prompt', 0),
(18032, '670967a57a0a2', 'en', '4994a8ffeba4ac3140beb89e8d41f174', 'Language', 0),
(18028, '670967a579b36', 'en', 'fd69c5cf902969e6fb71d043085ddee6', 'Results', 0),
(18029, '670967a579cbe', 'en', 'fd591e9225e5ec854ee8e56bab93fea6', 'Prompt templates', 0),
(18026, '670967a579825', 'en', 'a399037e0d55d73ef9b3967e9b826189', 'AI Content Generator', 0),
(18027, '670967a5799c7', 'en', 'bcd03da11dd32fee1cdcc25f5c00d4c9', '%s results in this feed', 0),
(18025, '670967a5796c0', 'en', 'fd1db4ebc1768305bf1bb6b61964bf8c', 'Account manager', 0),
(18023, '670967a5793a0', 'en', 'b777034289a8d6341d5f2a22d91170bf', 'You can only add up to %s profiles', 0),
(18024, '670967a5794fb', 'en', '651ed4710990f7dac47711fd8c4cc26a', 'Please select an item to delete', 0),
(18022, '670967a579221', 'en', 'bcae115a3c517d2aba3947f58ac0911e', 'Allow add profiles for', 0),
(18021, '670967a5790d6', 'en', '69f1f723fb6c23902af35d5b205ad357', 'Connect a Profile', 0),
(18020, '670967a578fc0', 'en', 'e0a8c840efac38c1accabb61088f3d7e', 'Please select a profile', 0),
(18019, '670967a578e8e', 'en', '706f10887bbeb729378c706eee126fa7', 'Cookie', 0),
(18018, '670967a578d3e', 'en', 'e62c4f09277ddca74df752da49b4246b', 'Unofficial', 0),
(18017, '670967a578c14', 'en', 'ea60dd0dd5e4278aa90a3f4905f77a19', 'Add account', 0),
(18016, '670967a578af0', 'en', '13348442cc6a27032d2b4aa28b75a5d3', 'Search', 0),
(18015, '670967a5789c5', 'en', '20cd8258e5c60576209b7882df90b892', 'Stripe recurring', 0),
(18014, '670967a57889f', 'en', 'ce7566d1d08cc094b74cf283cf9c56a5', 'Stripe', 0),
(18013, '670967a578785', 'en', 'e7f9e382dc50889098cbe56f2554c77b', 'Credit card', 0),
(18012, '670967a578666', 'en', '622b16530530c24e7a0a65bfd14f7b6c', 'invoice.payment_succeeded, customer.subscription.deleted', 0),
(18011, '670967a578476', 'en', '952bf87c967660b7bbd4e1eb08cefc92', 'Secret key', 0),
(18009, '670967a578211', 'en', '5e36872c2e7cbb322d5aadbb33208a19', 'Paypal recurring', 0),
(18010, '670967a57834c', 'en', '30ca9973e71cc47268616e139765f5df', 'Publishable key', 0),
(18008, '670967a5780ca', 'en', 'd930dbf4a7092e01caddb358c8f20bac', 'Recurring payment', 0),
(18007, '670967a577f92', 'en', '9b88c95a15e018c3f8038a7d0160145c', 'Paypal', 0),
(18006, '670967a577e52', 'en', '6b489dbeaa7bedd0dfc18afbedb59995', 'Email Renewal reminders', 0),
(18005, '670967a577d0d', 'en', 'c453a4b8e8d98e82f35b67f433e3b4da', 'Payment', 0),
(18004, '670967a577bd3', 'en', '18bbaa10af2650f97a1dd2a53d2a8f93', 'The coupon code has already expired.', 0),
(18003, '670967a577a99', 'en', '5d1b5953daf6c647f274c141d76545ae', 'Invalid promo code', 0),
(18002, '670967a577951', 'en', '2ff126000ced5065e34359cd8c11009a', 'Have a problem on your request. Please try again later', 0),
(18001, '670967a57780d', 'en', '505a83f220c02df2f85c3810cd9ceb38', 'Success', 0),
(18000, '670967a5776e1', 'en', '47b198f1328297cd36ec62fb5cecd086', 'Have a problem on your request. Please contact us to get support', 0),
(17999, '670967a577567', 'en', '0da8d9a75492046bea7f314521e07cae', 'Payment methods', 0),
(17998, '670967a57742a', 'en', 'f042c97f10c9cba6ce1f7ea73708bdf6', 'Annually plan discount', 0),
(17997, '670967a5772ce', 'en', '20cb0934af124ed30421b21753b8e7b4', 'Billed Now', 0),
(17996, '670967a57716d', 'en', '626a54d37d402d449d6d7541911e0952', 'Promotion', 0),
(17995, '670967a57701e', 'en', '2194aaec8cc7086ab0e93f74547e5f53', 'Subtotal', 0),
(17994, '670967a576e7b', 'en', 'ab116d52ec2aa15f6cc3c5ff66deb399', 'Payment details', 0),
(17993, '670967a576d13', 'en', 'a4d3b161ce1309df1c4e25df28694b7b', 'Submit', 0),
(17992, '670967a576bd5', 'en', 'd84a3540c1046bc3a66a5380fa832965', 'Enter coupon code', 0),
(17991, '670967a576a76', 'en', '5290e2630e9d54a0fa82d0d3b69d2139', 'Coupon code', 0),
(17990, '670967a576921', 'en', 'bbc23573560c078da85b4a0a2fd240ed', 'Bill yearly', 0),
(17989, '670967a5767d1', 'en', 'd196ff62025837a85caf6584c8023890', 'Bill monthly', 0),
(17988, '670967a57664f', 'en', '77c8b920a71db70e3b5d35d924353f3a', 'We were unable to complete your payment due to an error with the payment processing system. Please update your payment details and try again.', 0),
(17987, '670967a5764f5', 'en', '1305a2b0c6c0eaf556d3ac2b18e25155', 'Payment failed', 0),
(17986, '670967a5763d0', 'en', '063daf89e17bd502452d038e3743a302', 'Managing your social media accounts has never been easier. Our powerful tool allows you to create, schedule, and post content across all your social networks with just a few clicks. Say goodbye to the hassle of managing multiple social media accounts and hello. Start simplifying your social media management today!', 0),
(17985, '670967a5762a3', 'en', '03022bb2a961a24476f30e2e062f629a', 'Simplify Your Social Media Management', 0),
(17984, '670967a57614c', 'en', '02c86eb2792f3262c21d030a87e19793', 'Symbol', 0),
(17983, '670967a576000', 'en', '386c339d37e737a436499d423a77df0c', 'Currency', 0),
(17982, '670967a575ead', 'en', 'd6d6ac6a3996036bc3fe3e0dc34d59b1', 'Email payment renewal reminders', 0),
(17981, '670967a575d1a', 'en', 'bafd7322c6e97d25b6299b5d6fe8920b', 'No', 0),
(17980, '670967a575bc5', 'en', '93cba07454f06a4a960172bbd6e2a435', 'Yes', 0),
(17979, '670967a575aa3', 'en', 'd7a1f156f4418895bb6e668f81a649db', 'Email payment success', 0),
(17978, '670967a57597a', 'en', '2652eec977dcb2a5aea85f5bec235b05', 'Sandbox', 0),
(17977, '670967a575858', 'en', '955ad3298db330b5ee880c2c9e6f23a0', 'Live', 0),
(17976, '670967a57570a', 'en', '0ba29c6a1afacf586b03a26162c72274', 'Environment', 0),
(17975, '670967a5755b7', 'en', 'c9cc8cce247e49bae79f15173ce97354', 'Save', 0),
(17974, '670967a575482', 'en', '434bf4b0300473063485325d2a7dcfe1', 'Payment configuration', 0),
(17973, '670967a575323', 'en', '2938c7f7e560ed972f8a4f68e80ff834', 'Dashboard', 0),
(17972, '670967a574d5e', 'en', '8cf04a9734132302f96da8e113e80ce5', 'Home', 0),
(17971, '670967a574c1f', 'en', '1560ce4f87edd55c645d5b8b9011e3d1', 'Congratulations, your payment has been successfully processed! We look forward to working with you more in the future. You can enjoy plan features now!', 0),
(17970, '670967a574add', 'en', 'f95da1c548338c3b25654b98a1b9779f', 'Payment successful', 0),
(17969, '670967a574983', 'en', 'f683581d3e75f05f9d9215f9b4696cef', 'Upgrade', 0),
(17967, '670967a5746f9', 'en', 'a1ce481ba044399038d177d3970d5eb0', 'Expire date: %s', 0),
(17968, '670967a57483e', 'en', '545f6c2f382c04810103b3e5e6f7d841', 'Unlimited', 0),
(17966, '670967a5745a4', 'en', '3ce3662af6cffea8677b4cb92dea4939', 'Mercado Pago', 0),
(17965, '670967a5743e3', 'en', 'f2c79c6a576b2bfcd959b9e3b21dc91b', 'Required events:', 0),
(17964, '670967a574277', 'en', '063177afa76e5ace75cdd949e31537b3', 'Webhook URL:', 0),
(17963, '670967a5740f4', 'en', '56af8e50738a1e42ee8e59f205a1c18f', 'Payment sale completed, Billing subscription cancelled', 0),
(17962, '670967a573f60', 'en', '76525f0f34b48475e5ca33f71d296f3b', 'Client ID', 0),
(17961, '670967a573dfd', 'en', '0ec54b1dd6b702d44d870fa159a61558', 'Recurring payment status', 0),
(17960, '670967a573ca0', 'en', 'b8ea84de415efcc7d66199e98df3fddf', 'Coinpayments', 0),
(17959, '670967a573b6a', 'en', 'a3e3422d5d27f7112257e3e15aadf19f', 'IPN URL:', 0),
(17958, '670967a573a2c', 'en', '930a99a25a4d963d6f80606a50c07974', 'IPN Secret Key', 0),
(17957, '670967a5738f6', 'en', 'a8da356056218e6076d878305b74df66', 'Your Merchant ID', 0),
(17956, '670967a5737be', 'en', '6c5562c545345e1e93d50451b999407b', 'Client Secret Key', 0),
(17955, '670967a573678', 'en', 'ed6445336472aef39084720adcf903b9', 'Public key', 0),
(17954, '670967a573538', 'en', '53f732c156220b22ccaa8ecf1e1ded42', 'Cryptocurrency type', 0),
(17953, '670967a573386', 'en', '1bcd8109ef982e37d57372974f425b54', 'Customize system interface', 0),
(17952, '670967a57323f', 'en', '9030e39f00132d583da4122532e509e9', 'Monthly', 0),
(17951, '670967a5730b5', 'en', '10b34207c4ef4df0cf0d0cf792e61bf9', 'Annually', 0),
(17950, '670967a572f56', 'en', '0da6ebbcd452e676a5a90bab7c6d122b', 'You are using the monthly payment plan. Cancel it if you want to change the package or change your payment method.', 0),
(17949, '670967a572db7', 'en', '47455c84bf128378bd9df621bf778863', 'One-time payment', 0),
(17948, '670967a572c62', 'en', '28d13ddddf18afba2c3727253ba0d42f', 'Coinbase', 0),
(17947, '670967a5729c7', 'en', '00804e8e5897ec03e1da50301beba114', 'Webhook \'URL:', 0),
(17946, '670967a57289b', 'en', 'f8fdcf706b2295f2972e81d2d6eae33e', 'Webhook ID', 0),
(17942, '670967a57235d', 'en', 'b2cedd9be3840f131173bc5d005caff6', 'One-time payment status', 0),
(17943, '670967a5724d0', 'en', '2faec1f9f8cc7f8f40d521c4dd574f49', 'Enable', 0),
(17944, '670967a572612', 'en', 'bcfaccebf745acfd5e75351095a5394a', 'Disable', 0),
(17945, '670967a572744', 'en', '893360f6031abd48a53379ca22697d7e', 'Coinbase api key', 0),
(19163, '670967a5d0512', 'en', '44c5fb10c845e96a38e0660ec1cd442c', 'You are all looking for a way to have a bigger impact on social media and especially in less time. We help you get better features in one platform.', 0),
(19162, '670967a5d0401', 'en', '6eeea7b1c038feb51988f50afa28eab7', 'Get more benefits', 0),
(19161, '670967a5d02e4', 'en', 'b6d2dd18a545b11b81eb20f7511a9c8e', 'More Features', 0),
(19160, '670967a5d01d2', 'en', '8b848d3126447e38f30be575afbaaeba', 'It can be used to generate high-quality content for social media posts with captions.', 0),
(19159, '670967a5d00a7', 'en', '9d5dbfc6b7e2e7c1462e98d1010771c6', 'Shortening URLs becomes essential when you have to share long and complicated web links on social media platforms that have character limitations.', 0),
(19158, '670967a5cff84', 'en', '9ea25649d30e82f628de6ef4e58e12ef', 'Produce attention-grabbing, remarkable, shareable, and stunning images with Image Editor which is integrated with Adobe Express. Upon initial image selection, you can edit and enhance your photo before publishing it to your selected network. Additionally, use the intelligent cropping tools to ensure optimal sizing based on network preference.', 0),
(19157, '670967a5cfe6f', 'en', '78369106789efa046c353c045f5bc6de', 'Photo Editor', 0),
(19156, '670967a5cfd5d', 'en', '7d2c588478c98ed7e9660b22508999aa', 'Save your content with Captions Feature that you plan to use repetitively in your social media posts that you regularly use are particularly good to be saved as captions. Sometimes, you can organize your hashtags, and links and then get them when you compose a new post.', 0),
(19155, '670967a5cfc49', 'en', '2a1a04c626bd3237d5a8249afe4b2a8d', 'Keep your content ideas safe by saving drafts from the Composer whenever you want, enabling you to perfect and publish them later.', 0),
(19154, '670967a5cfb35', 'en', 'ece18e1d9817b4f7ace6f26898b08431', 'Save and edit drafts', 0),
(19153, '670967a5cfa12', 'en', '815dc755a4de6328cf8128750f8f8d08', 'There are several types of posts that can be created on Stackposts such as Images, Videos, Links and text.', 0),
(19152, '670967a5cf8f8', 'en', '9f692bb873807c0137cf61a042826d39', 'Various Options for Media, Links and Text', 0),
(19151, '670967a5cf7ce', 'en', '7a88d0816ae22415bc9169dfd9d13753', 'Extra Features', 0),
(19150, '670967a5cf6b4', 'en', 'adfb1fd7bb89f4737dce9e085d754d3b', 'View the post before it is published on your social accounts. It is safer to preview your post and verify how your post looks on social platforms. You can edit or change the post as per your need after previewing.', 0),
(19149, '670967a5cf59c', 'en', '5cd2a4ff4bde651315cb6c4e3ec20799', 'Under the New Post tab in Settings, you\'ll find an option for Social Accounts. This is separate from the tab, where you\'ll find a lot of preferences related to how each account operates on its platform.', 0),
(19148, '670967a5cf485', 'en', 'dad7126a6c6f059960abce6a3246a580', 'Additional account settings', 0),
(19147, '670967a5cf360', 'en', '65a89abb4ad336a51560c03fe6508fe4', 'Add videos and images from platforms like Google Drive, Dropbox, One Drive and Adobe Express to your creative process in order to create visually engaging social media posts.', 0),
(19146, '670967a5cf24a', 'en', '2e681c460c32a22cc77cf80593a560a8', 'Image and Video Library', 0),
(19145, '670967a5cf12f', 'en', 'd7c6ddbd5c77a024fd42c0b0df7b5cdc', 'Streamline your content publishing process and improve your outcomes by leveraging scheduling and monitoring tools that automatically publish content during the times most likely to engage your audience.', 0),
(19144, '670967a5cf000', 'en', '5246b04bdf01152535a57dae331f4260', 'Optimize results', 0),
(19143, '670967a5ceedd', 'en', 'c383781681cc3f27325ca2296d6f8ebf', 'Save time and streamline your social media management by importing and scheduling multiple posts across various profiles and networks simultaneously. Plan ahead by queuing up posts in advance.', 0),
(19142, '670967a5ced82', 'en', '534ca52553f3bb57ecc90a57f8415ffa', 'Integrate scheduling easily', 0),
(19141, '670967a5cec48', 'en', '3f32aa23bccb10ab09157653d3c5cf0b', 'General Features', 0),
(19140, '670967a5ceb02', 'en', '65a0917f3be9cb7d160b86aa4600cfda', 'Bulk post scheduling makes daily posting effortless, you will know exactly how many and when posts will publish on your social media.', 0),
(19139, '670967a5ce9c1', 'en', '3ced0c9fcf81f4b8a38804b0256acbbd', 'With our service will help you save time and optimize profile management on social networks. Visually Plan, Schedule post and automation on social networks.', 0),
(19138, '670967a5ce879', 'en', 'c3f45eff3a34e8d7327b22c7ff76d532', 'We will help you that planning and scheduling your posts to analyze and optimize performance on many social media platforms.', 0),
(19137, '670967a5ce708', 'en', 'b2aca8602830ec5c7301085d55dcc024', 'Latest news and guides', 0),
(19136, '670967a5ce5a0', 'en', '5a4113ab73e6130652aae1cdd571f81a', 'Our Latest blog', 0),
(19135, '670967a5ce44b', 'en', '2408adb7a6613ab65643508fc1e88fd3', 'View Other FAQs', 0),
(19134, '670967a5ce305', 'en', '6a1a6f02f834d83922ae3edfc0d44173', 'FAQS', 0),
(19133, '670967a5ce1ba', 'en', '08d6d749b0e20e3e9dcf98cf84891905', 'Our clients praise us for our great results, personable service and expert knowledge. </br>Here are what just a few of them had to say.', 0),
(19132, '670967a5ce05d', 'en', 'f3270361f5db56a4f2277d17a957b0d8', 'Contact us to discuss the goals for your brand', 0),
(19131, '670967a5cdf11', 'en', '77d35a05a8e8301e20e20c74e689c772', 'View Other Features', 0),
(19130, '670967a5cddc4', 'en', '8badcac1b268560c6983cc8bb3e164bc', 'Managing all of your accounts in groups saves you time.', 0),
(19129, '670967a5cdc60', 'en', 'ca7781605eb720a38f0761cc27aad5e7', 'Fully integrated with the best image uploading and editing current files', 0),
(19128, '670967a5cdb03', 'en', '465f6bf1f6699e5748b42ed64241ad25', 'With an intuitive interface and a lot of extra features to help you create articles that are interesting and easier.', 0),
(19127, '670967a5cd9b2', 'en', 'f311e14ff1b91f5693153c94826baa37', 'A complete solution for your social marketing & save your time', 0),
(19126, '670967a5cd891', 'en', '34df5e4d91feba83174247ae1c412577', 'Why Choose Us', 0),
(19125, '670967a5cd782', 'en', '5f5a437935e0f86107dd9339a2fa3f65', 'Try for free', 0),
(19124, '670967a5cd670', 'en', 'f11b368cddfe37c47af9b9d91c6ba4f0', 'Full name', 0),
(19123, '670967a5cd55f', 'en', 'b9b68dceb6a2b28dc352924fde795a20', 'What are you waiting for? Let us help you succeed', 0),
(19122, '670967a5cd440', 'en', 'f36745467bcac6f7e5b9fec3c2c02497', 'Start your free trial - No contract - No credit card', 0),
(19121, '670967a5cd301', 'en', 'e0c4332e8c13be976552a059f106354f', 'Get Started', 0),
(19120, '670967a5cd1ed', 'en', '2bbb3be676413332df337573f5fbf730', 'Monitor engagement across all your social channels.', 0),
(19119, '670967a5cd0d7', 'en', '25c964a70c6afa8e90d9abab0f6083c5', 'Engage & build a community that loves your brand.', 0),
(19118, '670967a5ccfbf', 'en', 'f1c3d6ad483775b65373011b29354fb8', 'Get in-depth insights to grow your reach, engagement, and sales.', 0),
(19117, '670967a5cceac', 'en', '907eb04f678d74187307f6fb5c6d5c9c', 'Coordinate creative campaigns to drive engagement on social.', 0),
(19116, '670967a5ccd7e', 'en', '7b4e33b400263c87511d4c00468d70f0', 'Increase your online business with our plaftform', 0),
(19115, '670967a5ccc46', 'en', '6eb362a11a6a4a90a2990e0ca45c2a9e', 'The Bright Features', 0),
(19114, '670967a5ccb3e', 'en', '35a599f0a73067e8b33642b0fa08f63a', 'No downloads', 0),
(19113, '670967a5cca2f', 'en', '8257ce55a2743e4cb9e437984a3644b3', 'Bulk post', 0),
(19112, '670967a5cc911', 'en', '1c673827f58ce9caf3692e421991baf2', 'Analytics performance', 0),
(19111, '670967a5cc7d7', 'en', '777dfe12677ee343905c520f3a6093ae', 'Schedule posts', 0),
(19110, '670967a5cc6bc', 'en', '628577157a842535e9331c8c7f06564d', 'The Best Features', 0),
(19109, '670967a5cc57b', 'en', 'fc46f6383e012278263fd788d9b198ad', 'Discover more', 0),
(19108, '670967a5cc41a', 'en', '059c19b1a3f408b89ea254ba48e02384', 'START A FREE TRIAL', 0),
(19107, '670967a5cc2d3', 'en', '36c50a61062198424098cc2281636e34', '#1 Marketing Platform for Social Network', 0),
(19102, '670967a5cbcf6', 'en', '87c32c93590347aea0c93780841cd257', 'Login with Twitter', 0),
(19103, '670967a5cbe31', 'en', '7298e4abc5483d6bfd7a0ec46ba8bdd6', 'Quick links', 0),
(19104, '670967a5cbf49', 'en', '831d44552f2142638681102ef1ec0bf1', 'Useful Links', 0),
(19105, '670967a5cc063', 'en', '2bb6c7aa78cdcfbe5e883cbdbab676a7', 'Socials', 0),
(19106, '670967a5cc1b1', 'en', 'e77b818ce16f25eee3b0856b76a1b164', 'The Best Solution', 0),
(19101, '670967a5cbbcf', 'en', 'c936c0db0aa270c7aff9662323caff3c', 'Login with Facebook', 0),
(19100, '670967a5cbac1', 'en', '2e8243aa68e5b604be13c4d9b98c7467', 'Login with Google', 0),
(19099, '670967a5cb9b1', 'en', '9e09f7378eb0ed677fbeeb60d63f74f6', 'Or Log in with', 0),
(19098, '670967a5cb872', 'en', '01a569ddc6cf67ddec2a683f0a5f5956', 'Forgot your password?', 0),
(19097, '670967a5cb745', 'en', 'e857817b07c27f3c57caa6c40f7499d4', 'Remember Me', 0),
(19096, '670967a5cb63f', 'en', '4ed69a21c6fa416095d9427a8208aebb', 'Enter username or email', 0),
(19095, '670967a5cb50d', 'en', '702aa2223b154567629df05ef5f26bef', 'Sign in to your Account', 0),
(19093, '670967a5cb2fb', 'en', '3bfbad4ad7143671840287a7bb97dc67', '- Emily M.', 0),
(19094, '670967a5cb407', 'en', 'ebdf0f490b617d7efa3025d3625cec85', 'Welcome back', 0),
(19092, '670967a5cb1d6', 'en', 'be2dec5b6d65345364d5812ffb45a372', 'This platform is a wonderful tool. The service team is serious, professional and quickly.', 0),
(19091, '670967a5cb0a6', 'en', 'b559a3f9a873fb77a100353248c72a0d', '- Scarlett D.', 0),
(19209, '692f292f18ff5', 'en', '8732cf74c1f1bede85841200bd99e11d', 'Subscribe to %s plan', 0),
(19210, '692f292f1964e', 'en', '6cfadc68ee8bedae25623690e8c06a7f', '%s/month', 0),
(19211, '692f292f1a00d', 'en', '28d37268341503fbbf8f51b2a1b05437', '%s/year', 0),
(19212, '692f292fca36b', 'en', '22efe938b50b35a563efae8206061af1', 'Geo', 0),
(19213, '692f292ff1f61', 'en', 'b7a8e7688c3ff2c84fe05452950c58da', 'You do not have permission to access our features.', 0),
(19214, '692f292ff241b', 'en', 'ead03f42d7c24d72869c52db188bc8c0', 'Set platform is default', 0),
(19215, '692f292ff2776', 'en', '8d556ade7672ce0cfdab790d401b7cd0', 'Is default', 0),
(19216, '692f292ff2a73', 'en', '160b62fab860829c78e29566173605d4', 'This platform does not exist.', 0),
(19217, '692f292ff3143', 'en', '1f938070fbce537935b2d2a8a1afc869', 'This platform is hidden so you cannot set it as default', 0),
(19218, '692f292ff36e7', 'en', '4690e595ba2b7abbb937937a704aa65f', 'This platform is default you can not hide it.', 0),
(19219, '692f292ff3b53', 'en', '419f3742e6de8e0ec4b22cce005e7630', 'Platform', 0),
(19220, '692f293008e41', 'en', 'dc76da00d36380650af0279e88934c39', 'Add Website', 0),
(19221, '692f29300900a', 'en', '525710a10336ecf1414573d0b669cd8a', 'Default Icon', 0),
(19222, '692f293009230', 'en', '2c4121c6e98f262bdbb28670a0382f5d', 'Configure a new domain to enable Web Push Notifications', 0),
(19223, '692f293009456', 'en', '15bbb9d0bbf25e8d2978de1168c749dc', 'Website', 0),
(19224, '692f293009677', 'en', 'eeb9e745e6ef2e2c74930ecc3503c77d', 'yourdomain.com', 0),
(19225, '692f293009988', 'en', 'f049b961bd3b5f2765d18bc656d17601', 'Add new website', 0),
(19226, '692f293009c30', 'en', '3cc758b38ba341c7df684275944e18c5', 'Add website', 0),
(19227, '692f293009ed4', 'en', '14555b00ad057c724896f8664e2e16fc', 'Manage website', 0),
(19228, '692f29300a0b4', 'en', 'ef5616c1ac849b4a8b795ebe24df3beb', 'Total websites', 0),
(19229, '692f29300a55a', 'en', '5b5d7a14eab63f32085cbafc2a7bd65a', 'Total subscribers', 0),
(19230, '692f29300a801', 'en', 'b88740e1dc879a244048ac34ad31d25a', 'Manager domain', 0),
(19231, '692f29300ad54', 'en', 'a31a44ec4b2211ddc888aedf01c59840', 'All Websites', 0),
(19232, '692f29300aff0', 'en', 'b9f78170b3b595bb597ec13478d6e140', 'You have reached the maximum number of subscribers allowed in your current plan. To continue adding new subscribers, please upgrade your plan.', 0),
(19233, '692f29300b292', 'en', '93f77afdac288b20956fd3b55cb6b6e2', 'After deletion, all data related to this website will be permanently deleted. Are you sure to delete this website?', 0),
(19234, '692f29300b546', 'en', '39f7a3e2b56e9bfd753ba6325533a127', 'Subscribers', 0),
(19235, '692f29300b7cf', 'en', 'a274f4d4670213a9045ce258c6c56b80', 'Notifications', 0),
(19236, '692f29300ba64', 'en', 'ff2a7a5418a49af64a57ef3cf31d7721', 'CTR', 0),
(19237, '692f29300bcf5', 'en', '46995ffc4b2508f13452731483ce52fe', 'Go to dashboard', 0),
(19238, '692f29300bf7d', 'en', 'f4926eeeb2c867ef76313a03bc509d13', 'Web Push Notification', 0),
(19239, '692f29300c221', 'en', '01756993bd3d7fb7221953101e3d0ace', 'Website missing or incorrect', 0),
(19240, '692f29300c6c4', 'en', '62c1d45f3def9ad05880635a398b4a0a', 'Please enter website icon', 0),
(19241, '692f29300cac0', 'en', 'a59e7bd5aad95e94de5c83cb56c3fc78', 'The website already exists', 0),
(19242, '692f29300ccff', 'en', '02d13e20cb990702497e18ad848e5f9e', 'Currently, your plan can only add up to %s websites', 0),
(19243, '692f29300cec7', 'en', '883f422e1e144f30202e8c8605f529e0', 'Send failed', 0),
(19244, '692f29300d100', 'en', '8b0311244035854c33edac799b6f2ff1', 'Web Push Composer', 0),
(19245, '692f29300d5af', 'en', 'e0ac20adce6ffee48c7151b070aa5737', 'Device', 0),
(19246, '692f29300d922', 'en', '55e084575b3689ed9e7722e3f6a73352', 'Total Device', 0),
(19247, '692f29300dbfb', 'en', 'aac77152dd6ab723d807092db6e0daf4', 'Clicked', 0),
(19248, '692f29300e05e', 'en', 'fcd35afc0ef41a43fbc33da33479c679', 'Percent Clicked', 0),
(19249, '692f29300e33a', 'en', '2310408a63388fe57e3a4177168a8798', 'Desktop', 0),
(19250, '692f29300e558', 'en', '87d17f4624a514e81dc7c8e016a7405c', 'Mobile', 0),
(19251, '692f29300eb88', 'en', '36384a9ea3ec791e6bd4ab6b36f2ff2a', 'Tablet', 0),
(19252, '692f29300efe7', 'en', 'e30a7ddbf46e9a12a9d9cfebd31fe25a', 'Browsers', 0),
(19253, '692f29300f7f1', 'en', 'ef15fd2f45e6bb5ce57587895ba64f93', 'Browser', 0),
(19254, '692f29300fb36', 'en', '986c37480b1f1c2e443504b38b6361b4', 'Chrome', 0),
(19255, '692f29300fe0e', 'en', '763f7f1aec350cd1a46238d1d5c3c229', 'Firefox', 0),
(19256, '692f2930100f4', 'en', '50de9bc68c93dc32d8c7c90593471760', 'Safari', 0),
(19257, '692f2930103d0', 'en', 'a956e985535b8d57732d14dfa0e4c71a', 'Opera', 0),
(19258, '692f2930107c6', 'en', 'a5c41f715c1b8a880253846c025624e9', 'Microsoft Edge', 0),
(19259, '692f293010beb', 'en', '17bc10091293fdc562a6db69940ee924', 'OS', 0),
(19260, '692f29301108d', 'en', 'aea23489ce3aa9b6406ebb28e0cda430', 'Windows', 0),
(19261, '692f2930114e2', 'en', 'e84e30b9390cdb64db6db2c9ab87846d', 'Android', 0),
(19262, '692f2930117b6', 'en', '1748c0644a50090814d3e170723ccc5c', 'Mac', 0),
(19263, '692f293011a6f', 'en', 'edc9f0a5a5d57797bf68e37364743831', 'Linux', 0),
(19264, '692f293011e8d', 'en', '75954c5cfc8714bf4368ef70aff03a25', 'Browser/Devices analytics', 0),
(19265, '692f293012237', 'en', 'abdefc1870f5a1610d62210de2e8bb19', 'Analyzes the browsers and device types subscribers use to access your site and its CTR insights', 0),
(19266, '692f293012803', 'en', 'e0d5edce4cd2239a5135728007d246be', 'Browser/Device', 0),
(19267, '692f293012e20', 'en', 'cd25359f357b3a284ad742af36322f9d', 'Clicks Map', 0),
(19268, '692f293013107', 'en', '59716c97497eb9694541f7c3d37b1a4d', 'Country', 0),
(19269, '692f29301341c', 'en', '67edd3b99247c9eb5884a02802a20fa7', 'Delivered', 0),
(19270, '692f29301383e', 'en', 'd7bf31cfa01fbf7708eb51170aea0b37', 'Geo location analytics', 0),
(19271, '692f293013b2e', 'en', 'b78432eecba2c2ccce2aa0a9768401c2', 'Provides insights into your subscribers of countries and other relevant geographic data worldwide', 0),
(19272, '692f293013de1', 'en', '0f66316eff804ffa836d2214d80f3756', 'Geo location', 0),
(19273, '692f2930140aa', 'en', '82377db5c2808ccc8f7d5f1e494f4fb9', 'Notification details analysis', 0),
(19274, '692f2930143b3', 'en', 'a42a0ea53dbe5881083f08691e5694db', 'Provides detailed insights into each notification individually', 0),
(19275, '692f2930147c6', 'en', '54fee414eb866d1816c93daa9facdf22', 'A/B Testing', 0),
(19276, '692f293014b67', 'en', 'a7df9a5f6ccf7538eb8525f02dc464da', 'Post successed', 0),
(19277, '692f293014f9a', 'en', 'a3824eb0533064953073384a35c740e7', 'View post', 0),
(19278, '692f293015491', 'en', 'bba353c0417913fc869f3b6ece707526', 'Notifications have been sent successfully', 0),
(19279, '692f2930156c7', 'en', 'bd3b2c745779e3fbf6e4f9957c916bab', 'Notifications have reached the subscribers', 0),
(19280, '692f293015b45', 'en', '52f6c1f36af927f41390e8d3be5652bb', 'Notifications have been interacted with by clicking', 0),
(19281, '692f293015e6d', 'en', '680aea66ed70de12efd29348c5f4043d', 'Ratio subscribers clicked on delivered notifications', 0),
(19282, '692f29301636d', 'en', '21d32dba334483b534b01006d6f1f6ce', 'Geo Location', 0),
(19283, '692f293016610', 'en', '01abfc750a0c942167651c40d088531d', '#', 0),
(19284, '692f2930168c1', 'en', '647c35ecc0bd9d0cc7b83894e3ce0e07', 'Sent notification analytics', 0),
(19285, '692f293016b61', 'en', '4c2a8fe7eaf24721cc7a9f0175115bd4', 'Message', 0),
(19286, '692f293016e05', 'en', 'e116c8b14ce723e7adbc9b760a37102a', 'Understand how effectively your notifications reach and engage your audience', 0),
(19287, '692f2930170cc', 'en', '123f4931a41bba665b3249f6308f524c', 'Sent notification', 0),
(19288, '692f29301737f', 'en', 'e5d7ac55bea0fc10ec95fdd3f261f1a9', 'Subscriber information analytics', 0),
(19289, '692f29301762a', 'en', '50eb443333f13eaa0799bab8b83bfe5a', 'Subs ID', 0),
(19290, '692f293017946', 'en', '0170d8a0c6b0d922f6dee8420ee106b7', 'First Session', 0),
(19291, '692f293017c00', 'en', 'b5a4b64b2aa505bd7c11f79b8a9f458d', 'Resolution', 0),
(19292, '692f293017e92', 'en', 'ce5bf551379459c1c61d2a204061c455', 'Location', 0),
(19293, '692f29301827e', 'en', '3e24da395eb08b119f18ebdbcdba9aed', 'Subscription Url', 0),
(19294, '692f2930185b2', 'en', '6d2c67409f0f2d5a4365bf8dafcb3498', 'Last Session', 0),
(19295, '692f29301880d', 'en', '1fc544768d39d56de5ffd4187f9b9bdf', 'Last URL Visited', 0),
(19296, '692f293018a5f', 'en', '49065899f7e7da2c70d65715135b299b', 'Understand detailed data about your target subscribers, including their interests, visit frequency, location, device preferences, and more', 0),
(19297, '692f293018cbb', 'en', '5daf6a70858992abfbb97a563bfb0478', 'Subscriber information', 0),
(19298, '692f2930190a4', 'en', '33ddaaa59298b9e879fc740383bd3cf5', 'Current total subscribers', 0),
(19299, '692f293019427', 'en', 'f0c9f1bbc7563b289058e7401f3160c1', 'Subscribers (In Period)', 0),
(19300, '692f293019758', 'en', '3d59a43cb2c785beb827f4a6c847f4c6', 'Total subscribers during this period', 0),
(19301, '692f2930199dc', 'en', '80e80b53f44589dc9708c31d41957063', 'Unsubscribers (In Period)', 0),
(19302, '692f293019bef', 'en', 'd1de804eb14263e43d05eb2750e89831', 'Total unsubscribers during this period', 0),
(19303, '692f293019dee', 'en', '57d36f7ed2e6b88907e3e8f0ab15b76e', 'Subscribers by selected date', 0),
(19304, '692f29301a02a', 'en', '808c7457c768423c5651cbf676d9f6d7', 'Subscribed', 0),
(19305, '692f29301a231', 'en', '986acc5851c4bf2657444f002829909c', 'UnSubscribed', 0),
(19306, '692f29301a4ca', 'en', '5012af45088eb8e999bb8350077b12ca', 'Net', 0),
(19307, '692f29301a819', 'en', 'fdc7aa92ecb714c25019e988c09aeffa', 'Unsubscribed', 0),
(19308, '692f29301aa2a', 'en', 'aa856b4a5a8169204bda327d69791b65', 'Subscribers analytics', 0),
(19309, '692f29301ac99', 'en', '8b32745ca8b6dffb52ad45c8ec746318', 'Measurement and analysis of how the number of  subscribers changes over a specific period of time', 0),
(19310, '692f29301afd1', 'en', '2f5591e9f543212158d1870dacb1de1a', 'Campaign: %s', 0),
(19311, '692f29301b25e', 'en', '1ba7b4ba816be57ea9a31fe5b2a89faf', 'All campaigns', 0),
(19312, '692f29301bb05', 'en', '2d884fd297fdf988763b7782c9d883f3', 'Campaign management', 0),
(19313, '692f29301bf10', 'en', '71c2e4f45206fc6e3b6f3164393e2a9d', 'Efficiently manage all your campaigns and gain deeper insights into your audiences', 0),
(19314, '692f29301c260', 'en', 'f00a1d99f6f47917006e88a803ecde1f', 'Campaign', 0),
(19315, '692f29301c584', 'en', '6b3ecaab7f7d3cc9b7f1e411561572c9', 'Send Notification', 0),
(19316, '692f29301c8bc', 'en', '940d2c65df7834c0aede57c8bfce0453', 'Your message here...', 0),
(19317, '692f29301d259', 'en', 'bdb8cd20f19af6047124613f4e3cc4c0', 'New notification', 0),
(19318, '692f29301d5f0', 'en', 'e6b391a8d2c4d45902a23a8b6585703d', 'URL', 0),
(19319, '692f29301d936', 'en', 'aabe459f719ea70d3f61dbcb860e8a45', 'Custom Icon', 0),
(19320, '692f29301db85', 'en', '20058d19ac79c5f4118a3a441c9faf62', 'Include UTM Params', 0),
(19321, '692f29301ddc9', 'en', 'f31bbdd1b3e85bccd652680e16935819', 'Source', 0),
(19322, '692f29301efaa', 'en', '8a1efec19ee759d46b2a8348166c55bd', 'Campaign Source', 0),
(19323, '692f29301f330', 'en', '87f8a6ab85c9ced3702b4ea641ad4bb5', 'Medium', 0),
(19324, '692f29301f81f', 'en', '7b743b4bde111c07d015f133923c9ad9', 'Campaign Medium', 0),
(19325, '692f29301fb93', 'en', '34bf7a07cebb1900c6deb71d61668dd0', 'Campaign Name', 0),
(19326, '692f29302023b', 'en', '6c887eeb421a51bede58145cb71cfded', 'Create campaign', 0),
(19327, '692f293020551', 'en', 'e17ba50b5cb98c41862f4922d1fb7d41', 'Additional Customization', 0),
(19328, '692f2930208bc', 'en', '437b092f04592f75932f4707f6dbea50', 'Add Large Image (Supported on Chrome 56+)', 0),
(19329, '692f293020cd2', 'en', '6f92969f7b5a6a8b37b3378e344623d3', 'Action Buttons', 0),
(19330, '692f293020f78', 'en', '3f0afdd97601e3ed6b6bb760cf038a71', '1 Button', 0),
(19331, '692f2930211c2', 'en', 'f5598fdef64abd990029706a04d6afb2', '2 Button', 0),
(19332, '692f293021407', 'en', 'fd8b8ef444b6d26c9960609ca7077ef1', 'Button 1', 0),
(19333, '692f29302163e', 'en', '282befc6f5a16a3eda026389ce71d562', 'Button 2', 0),
(19334, '692f293022194', 'en', '8e597cc031384ade18357325ddc5d00d', 'Set Notification Expiry', 0),
(19335, '692f2930224e4', 'en', '640fd0cc0ffa0316ae087652871f4486', 'minutes', 0),
(19336, '692f293022785', 'en', '73cdddd7730abfc13a55efb9f5685a3b', 'hours', 0),
(19337, '692f293022a7d', 'en', '44fdec47036f482b68b748f9d786801b', 'days', 0),
(19338, '692f293022d71', 'en', 'e022dd0d3a252a3505cbbb8fd19fa23b', 'Auto-hide Notification (Chrome)', 0),
(19339, '692f29302302a', 'en', '94c832915c9f9f09594cb332584f63f6', 'Advanced Targeting', 0),
(19340, '692f29302335d', 'en', '0b30727bb85dc7906c0af09b8521c4c4', 'Select Audience', 0),
(19341, '692f293023651', 'en', '9dfc5d5738312210c3c75e68a468691d', 'Advanced Options', 0),
(19342, '692f293024794', 'en', '4b77e2a9d8e9cfc299f504b32d6e3d2b', 'Segment', 0),
(19343, '692f293024ba7', 'en', '6b086b68213c351102673d243fe4c64e', 'When to post', 0),
(19344, '692f29302526a', 'en', '45faae657667884c16cc568dc8bd26f5', 'Specific Days & Times', 0),
(19345, '692f293025576', 'en', 'f03ab16cd58372c77ba45a3d9a5a1cb9', 'Draft', 0),
(19346, '692f293025b4d', 'en', 'b62ca519bd5307ebd4e5d1a213d5aa72', 'Add more scheduled times', 0),
(19347, '692f2930260b7', 'en', 'ca87ba2b0086c314ad5b69849bbab670', 'Save as Draft', 0),
(19348, '692f293026521', 'en', '31fde7b05ac8952dacf4af8a704074ec', 'Preview', 0),
(19349, '692f29302682b', 'en', 'a3bde78e69a55dc43a79135c49a9d9b3', 'Chrome on Windows', 0),
(19350, '692f293026b0a', 'en', '76868ae832f6c6bd26cadc7d7c269986', 'Google Chrome', 0),
(19351, '692f293026e61', 'en', '464468d27cde7e69c49fc0fda41fad4f', 'Chrome on Android', 0),
(19352, '692f2930272cb', 'en', '4d8baea05f8b9545074a9d8b51fb9c4b', 'Apple iOS', 0),
(19353, '692f293027c31', 'en', '14f1f9729a8142e82600dac241e82fe2', 'via', 0),
(19354, '692f293027fff', 'en', '02a3a357710cc2a5dfdfb74ed012fb59', 'Url', 0),
(19355, '692f293028325', 'en', '7f95cd29f2c891b41cb8e897d9e12abb', 'The url is not valid', 0),
(19356, '692f2930293a8', 'en', '93cb0f22d00d42edcf39c5b90f107400', 'UTM Source', 0),
(19357, '692f293029aa0', 'en', '34f171828e816bdfbfd80774483284cf', 'UTM Medium', 0),
(19358, '692f29302a1cb', 'en', 'ba79950b879387e638df85c0c365e623', 'UTM Name', 0),
(19359, '692f29302a56d', 'en', 'fa0c22294569f84fa11f1f0f6ff9c292', 'Large image', 0),
(19360, '692f29302a96c', 'en', '608e1d5d2088a35051e04b3bdf910794', 'Name button 1', 0),
(19361, '692f29302acbe', 'en', 'b8a3103cfe51dd7beb3751ce23025bac', 'URL button 1', 0),
(19362, '692f29302b875', 'en', '92a66e0c57ae260f7eb7c9fbe365846b', 'Button 1: The url is not valid', 0),
(19363, '692f29302bbbf', 'en', '4b9f68728d261aa9d44dfdc61ca8c24a', 'Name button 2', 0),
(19364, '692f29302be56', 'en', 'a4de7440ba759578db9a2fc1992612e4', 'URL button 2', 0),
(19365, '692f29302c123', 'en', '3461e0b643c09e2c8286db0b66c1cdd3', 'Button 2: The url is not valid', 0),
(19366, '692f29302c445', 'en', 'cf85caf9554115bf35a613c58f3e38d8', 'Please select at least a time post', 0),
(19367, '692f29302c77e', 'en', '4af6969e0eaffe35e510940b2d57613e', 'Time post must be greater than current time', 0),
(19368, '692f29302ca85', 'en', '7d55c1a1a40f025bf88b36f56fb3fee5', 'Create a message to prompt users to take action', 0),
(19369, '692f29302dea5', 'en', 'bcba235aa0401fd10464df6afbfaab77', 'Composer', 0),
(19370, '692f29302e257', 'en', '1fc4a347e05e46ff3d53785bef6ff097', 'Sent notifications', 0),
(19371, '692f29302e643', 'en', '310a76f869991e2d5f6654d56aeb2a23', 'Total notifications have reached the subscribers', 0),
(19372, '692f29302e97f', 'en', '969bed55fa5419ef654b5a4690f089bb', 'Total notifications have been interacted', 0),
(19373, '692f29302ec9f', 'en', '69194adea2f8efd40fdba20bfee21d31', 'The dashboard shows information on sent notifications, click interactions, and subscriber reach', 0),
(19374, '692f29302ef9d', 'en', '6a98a1d954831a10ac1bf17c61030823', 'There are no drafts', 0),
(19375, '692f29302f1c4', 'en', 'd2a7f14d9cb55bd7809484407c088a17', 'Send notification', 0),
(19376, '692f29302f3dc', 'en', '4b4905e76dfdcf9dea8b006b7113b82f', 'Create notification', 0),
(19377, '692f29302f641', 'en', 'db3af42ba64b595db6ab3ea999fe0bb1', 'Drafts', 0),
(19378, '692f29302f842', 'en', '5b48ee238be9e90df14272fb0476e84f', 'Upload the file (%s/sw.js) into the root directory of your website, typically the public_html or html folder on your web server. (Required)', 0),
(19379, '692f29302fa42', 'en', '1115b855bb2a508bc2ca0609cc2d0f65', 'Integration', 0),
(19380, '692f29302fcc3', 'en', '93f67aa9431f8559bf2429c0a0fd3b24', 'Step 1:', 0),
(19381, '692f29302ff3a', 'en', '5af90727183a304f77abfc11f48847e7', 'Download file:', 0),
(19382, '692f293030131', 'en', '0f61eca3c505141ec59e6602e0870f52', 'Step 2:', 0),
(19383, '692f29303032b', 'en', '750d54aae5a9dd6aba5797c90d02574e', 'Insert the provided code below into your website, ideally just before the closing head tag.', 0),
(19384, '692f293030535', 'en', '62ec6f215018003cfd472eebff237a3c', 'Implement our integration code on your website to start gaining new subscribers', 0),
(19385, '692f2930307ca', 'en', '53cd3f04df292f1d05f2a0406eeadc0f', 'Integrate', 0),
(19386, '692f293031314', 'en', '45f0fb72a0defdfdb01de4b5a5a6876b', 'Allow', 0),
(19387, '692f2930316e3', 'en', '61057a0c84605444201929bdd72014f0', 'Later', 0),
(19388, '692f2930319f3', 'en', '0b5642e4845e6c695968833c3908b0ae', 'When \"None\" is selected, a Widget icon will appear in the bottom right corner of the website. Click here to configure your settings.', 0),
(19389, '692f293031cb9', 'en', 'd721757161f7f70c5b0949fdb6ec2c30', 'Theme', 0),
(19390, '692f293031fdd', 'en', '2e73789b91a9aeaf94c9f25311316627', 'Mininal', 0),
(19391, '692f2930322f5', 'en', '3cfce651e667ab85486dd42a8185f98a', 'Box', 0),
(19392, '692f293032618', 'en', '0d4c14a20b4d98a5de54e1480bf99a25', 'Popup', 0),
(19393, '692f2930328fe', 'en', 'ddc35f88fa71b6ef142ae61f35364653', 'Bar', 0),
(19394, '692f293032bf4', 'en', '833b7ee6589bae53faa1382a155c7fcb', 'Native (One-click)', 0),
(19395, '692f293032ee2', 'en', '6ff29916f99fff9d2494d28e721ae77e', 'Banner', 0),
(19396, '692f2930331ce', 'en', 'd1bc60ddc0d3a3191b68589478336ec9', 'Choose Trigger', 0),
(19397, '692f2930333e5', 'en', '4c2d7d30ca9b425132f1142ba303d846', 'On Landing', 0),
(19398, '692f293033621', 'en', 'b92a34aa48d7be7a3e8fbab0583cf05e', 'On Scroll', 0),
(19399, '692f29303395f', 'en', '6712445abd9af111a8db4cef1585ad4f', 'On Inactivity', 0),
(19400, '692f293033be7', 'en', 'c7aa2b26616aa682bfe33bac857ff5d7', 'On Pageviews', 0),
(19401, '692f293033e13', 'en', 'a668da87d4e51f0152540c8fe4b4a663', 'When user scrolls (percent)', 0),
(19402, '692f293034039', 'en', 'ae936b2c2936cfe22d13aba1c60bb442', 'Display after (seconds)', 0),
(19403, '692f293035142', 'en', 'f0d912cfd6aa70020487b56ce8f6fd2f', 'When user visits (pages)', 0),
(19404, '692f293035571', 'en', 'aabd08574a6bf9704b04631a2ad00425', 'Overlay Opacity', 0),
(19405, '692f293035822', 'en', 'a9ded1e5ce5d75814730bb4caaf49419', 'Background', 0),
(19406, '692f293035aa1', 'en', '8eb39684216919d8cd8ce58e22e3e5ab', 'Delay (seconds)', 0),
(19407, '692f293035d09', 'en', 'a4ffdcf0dc1f31b9acaf295d75b51d00', 'Top', 0),
(19408, '692f293035f47', 'en', '2ad9d63b69c4a10a5cc9cad923133bc4', 'Bottom', 0),
(19409, '692f29303616d', 'en', '2c5a94778deba8d729ce15567c6153c6', 'Allow Button', 0),
(19410, '692f2930363bb', 'en', '368d9ac76af05f714092bc808a426bfc', 'Background color', 0),
(19411, '692f293036635', 'en', '5f111ae4c490902059da2004cbc8b424', 'Text color', 0),
(19412, '692f293036917', 'en', '54a999b570e80384f2f268a13a2e9b31', 'Deny Button', 0),
(19413, '692f293036c06', 'en', 'cc04578f805cc210352f25e55b5d628a', 'Are you sure you want to reset?', 0),
(19414, '692f293036ed9', 'en', '526d688f37a86d3c3f27d0c5016eb71d', 'Reset', 0),
(19415, '692f2930371ce', 'en', 'a9ca6403f058f61ff13ee0f5e7421482', 'On Scroll default', 0),
(19416, '692f293037457', 'en', '8f9daa9e7285caaa0ee396d61ebe566a', 'On Inactivity default (seconds)', 0),
(19417, '692f29303763b', 'en', '766c6e18d110eda3e2ae5602f95b55dc', 'On Pageviews default (pages)', 0),
(19418, '692f29303782c', 'en', '3682d1665cf331373000c20680732d3a', 'Deny', 0),
(19419, '692f293037a54', 'en', '4245dd4f164d1fa5d525a4706c4c6460', 'This is a browser native theme, where user is directly asked to allow notification.', 0),
(19420, '692f293037f84', 'en', '8a65d1fd9d3802743174658f2e864a54', 'Opt-in Box', 0),
(19421, '692f29303823f', 'en', '94966d90747b97d1f0f206c98a8b1ac3', 'Send', 0),
(19422, '692f29303855c', 'en', '2664245a2d456788c063beab2c1e51d9', 'User key and domain key is required', 0),
(19423, '692f2930395d4', 'en', '15c91e1606fa714c3c4c8f360476d7bc', 'User key invalid', 0),
(19424, '692f293039928', 'en', 'be64284e1f1f2a949f4ff98eb170ead5', 'Domain key does not exist', 0),
(19425, '692f293039c12', 'en', '3d719f5f6edb9ce45a82b527f0ea8a64', 'Error 1', 0),
(19426, '692f293039ed4', 'en', 'df52ba24814055ca4fe9a04c46f9ddf5', 'Error 2', 0),
(19427, '692f29303a18b', 'en', '5a1865b87c6aeb10f68b3c6dd5b4fdd5', 'Error 3', 0),
(19428, '692f29303a496', 'en', '772639a73e9fce8c9f4fd08d265089c2', 'Error 4', 0),
(19429, '692f29303a81b', 'en', '902b0d55fddef6f8d651fe1035b7d4bd', 'Error', 0),
(19430, '692f29303aae0', 'en', '64951e6b109998a5fd3c89b2a161d693', 'Push request', 0),
(19431, '692f29303ad97', 'en', '722ad2d05ecf4868b00c5484b82fd808', 'Queue', 0),
(19432, '692f29303af8a', 'en', '9b9d8a976b42e0bd66381797644943d5', 'Published', 0),
(19433, '692f29303b17f', 'en', 'f2fb0b80c2c7e171cd27b2b79806772a', 'Delete schedules', 0),
(19434, '692f29303b355', 'en', 'ccdb7bf9d93e5652b57cabcc8c41e061', 'Schedules', 0),
(19435, '692f29303b535', 'en', 'ecb8dfb4778360becce31db89fc0c4c9', 'Audience: ', 0),
(19436, '692f29303b760', 'en', '658b7ba952fa455a4b3e0b63b0a1dd2f', 'All Audience', 0),
(19437, '692f29303ba1a', 'en', '12b65b0c25526ef52ec1ddaee66cb521', 'The list of subscribers following your customized segmentation', 0),
(19438, '692f29303be4e', 'en', '250a90cb10270c3d265e190247af5eed', 'Subscription URL', 0),
(19439, '692f29303c20e', 'en', 'e5f094c28b31721fe5b611058ae47c36', 'Subscription Date', 0),
(19440, '692f29303c459', 'en', 'ee28a95fe13b0fd98385b20ce296221c', 'Total Visits', 0),
(19441, '692f29303c9a9', 'en', 'fc206df990a7be7634b905267f01ad00', 'First visit', 0),
(19442, '692f29303cc76', 'en', '5e5914912e8d2f2765525840acf98bea', 'Last visit', 0),
(19443, '692f29303cf88', 'en', '57d056ed0984166336b7879c2af3657f', 'City', 0),
(19444, '692f29303d26f', 'en', '6a9e716e63d2b621d4409baf444046c2', 'Audience Name', 0),
(19445, '692f29303f132', 'en', 'c33315685a0cba3ce53be378b3c7874b', 'And', 0),
(19446, '692f29303f7fd', 'en', 'b270372be5b4433b4736daaf25e1c74e', 'Contains', 0),
(19447, '692f29303ff4c', 'en', 'd9fec50b6df62e49ea802004e0e65fb3', 'Not Contains', 0),
(19448, '692f293040273', 'en', '689202409e48743b914713f96d93947c', 'Value', 0),
(19449, '692f293041061', 'en', 'c1d440380910d1e2647a5045f3d6c938', 'Equal To', 0),
(19450, '692f29304149c', 'en', '7288454fa442d48bc741c5cbadc2621b', 'Greater Than', 0),
(19451, '692f29304172d', 'en', '45ed1ce04bcf6003d4702422e1221c85', 'Less Than', 0),
(19452, '692f29304194e', 'en', 'df7fda987a7c290c43ff688f805f5949', 'Hs', 0),
(19453, '692f293041bc0', 'en', '37bac6dce4f46277d89bfa3003e2e39b', 'Within', 0),
(19454, '692f29304263c', 'en', '8051dfc09cc42da80aaa6b3c0525548e', 'Earlier Than', 0),
(19455, '692f293042f5f', 'en', '521c36a31c2762741cf0f8890cbe05e3', 'On', 0),
(19456, '692f29304334b', 'en', '9060587edeb01a63e3d3edc959678d1e', 'Before', 0),
(19457, '692f2930436a8', 'en', '7bfcadb5535fe8aad5032762b7bfe159', 'After', 0),
(19458, '692f29304395f', 'en', '27d4cf7da57f6748f79254f7be42cca3', 'Is', 0),
(19459, '692f2930442f7', 'en', '0ccb67e7eaae09d9e4078d161eeca100', 'Equals', 0),
(19460, '692f2930445ee', 'en', 'fb83c9b66919b4a757a43a807b6af2cf', 'Not Equals', 0),
(19461, '692f293044819', 'en', '42b8c20a38fafb4bbf537b9254ad4fb9', 'Deleting this segmentation will immediately stop all active campaigns?', 0),
(19462, '692f293044aa2', 'en', 'dffa80ffe4b20c7438f3a51dcf53ab63', 'Auto segmentation', 0),
(19463, '692f293044d4e', 'en', '73afae42cc81364bdfbb02693e46a7b9', 'Audience ID', 0),
(19464, '692f293045071', 'en', '79cc911c270f1852f7027bdf8b152d24', 'Please enter audience name', 0),
(19465, '692f2930456ee', 'en', 'e07534b8b9a57aa7b974331210ff32b6', 'Please enter all fields to continue', 0),
(19466, '692f293045aaf', 'en', '9da3f83e5202c507e323c99e82fad8f6', 'Generate dynamic segments according to user behaviour', 0),
(19467, '692f293045e2e', 'en', '7483621ba9b3428b9cf2efedb9b28a4d', 'Audience creator', 0),
(19468, '692f29304647e', 'en', '4a2b3cd1dcfc8f6b662530c344c1b6c0', 'Segmentation', 0),
(19469, '692f293046806', 'en', '56563dc7172349399cbe8b4adacfbf88', 'Segment: ', 0),
(19470, '692f2930474cb', 'en', '493a2f5e00ffea08ecaa7c547af8dd9b', 'All Segmentation', 0),
(19471, '692f2930477a5', 'en', '86f291a82812259d4bad09c43be60044', 'Segment code', 0);
INSERT INTO `sp_language` (`id`, `ids`, `code`, `slug`, `text`, `custom`) VALUES
(19472, '692f293047a30', 'en', 'ca0dbad92a874b2f69b549293387925e', 'Code', 0),
(19473, '692f293047d58', 'en', '5bbae89a91cee72a0c7fbec447f97ab7', 'View Audience', 0),
(19474, '692f293048011', 'en', 'cf3ae602688b7b3cc9f33adac2eb260c', 'Categorize users based on common characteristics to target users according to their interests', 0),
(19475, '692f29304825c', 'en', '2ccbf07e3dc687345e30a2cd5aca00aa', 'Manual segmentation', 0),
(19476, '692f29304848a', 'en', '95b07bf1ce022c4cc67973c6da0f5703', 'Web Push Config', 0),
(19477, '692f293048adf', 'en', '6402e8314ee5537db906915cd4f66cda', 'Default Website Icon', 0),
(19478, '692f293048e25', 'en', '1d4b8f994bcdfba186c894cd7d80a360', 'Default Badge Icon', 0),
(19479, '692f293049407', 'en', 'ae76dd1636eda6ddd27bb215f7f17951', 'Web Push settings', 0),
(19480, '692f293049750', 'en', 'f06916125dc253936078ccb2c30520c1', 'VAPID Configuration', 0),
(19481, '692f293049e7e', 'en', '616a38e7676d48a29cdc23d52a790d97', 'Click this link to create VAPID:', 0),
(19482, '692f29304a134', 'en', '6eb9040e470e8018db394832a528f56a', 'Private key', 0),
(19483, '692f29304a492', 'en', '23c63d3d1b19b9a6043a908cb0172b35', 'Website Configuration', 0),
(19484, '692f29304a838', 'en', 'dca663f3d0e3b0ffcb63b03f9dacd825', 'Advance Configuration', 0),
(19485, '692f29304afaf', 'en', 'beb923842f18a065796c1db0c54b5b3e', 'Delay notifications (minutes)', 0),
(19486, '692f29304b2cb', 'en', '86cfebd71d2e416aea6e894106cc5c23', 'Configure the interval time for the next notifications during a single scheduled campaign', 0),
(19487, '692f29304ba9a', 'en', '04c345816907d1c1634852a4a5c5b67f', 'Try times', 0),
(19488, '692f29304bdfb', 'en', '35be92b798023aa18d496718f8211f1d', 'If a notification is sent unsuccessfully, it will make another attempt to send', 0),
(19489, '692f29304c550', 'en', '8e47ba72be47eeed9cf13e75958bc60b', 'Default Notification Expiry (hours)', 0),
(19490, '692f29304c843', 'en', 'a456a4029970bb5c32930f506111d6ac', 'Website ID', 0),
(19491, '692f29304cac7', 'en', '0930533c57a7895ca8a475e299930f57', 'Badge Icon', 0),
(19492, '692f29304cd8a', 'en', '910049cf44f5e999a47ddeb8e39a41da', 'Short Name', 0),
(19493, '692f29304dc20', 'en', '7e91f7be5e9ff7a50a44d4a7f21afb90', 'Start URL', 0),
(19494, '692f29304e01f', 'en', '56d4c82f96f0345eba514adf6bfc148e', 'Website Push ID:', 0),
(19495, '692f29304e3cc', 'en', 'fe40f3a6dbf00d5414b66817cc7b5193', '.p12 Certificate:', 0),
(19496, '692f29304e738', 'en', '09f69f3f5675bdfec06333834c78dadf', 'Website Name:', 0),
(19497, '692f29304e9f0', 'en', 'bb606298cf1a8e697188557a0ab63d2f', 'Allowed Sub-domains:', 0),
(19498, '692f29304ed1b', 'en', '1ba96b1c28699e787886f0ea20a998b7', 'Website settings', 0),
(19499, '692f29304f04e', 'en', '2a7c362be16685adaa267eb695584740', 'Default UTM Params', 0),
(19500, '692f29304f38f', 'en', 'da831a395999fe256ea1aab3d8e7abee', 'iOS/iPadOS Configuration', 0),
(19501, '692f29304f722', 'en', '26121c9cd2051ba5e4fadb1cdd0d4a25', 'Manifest File Builder', 0),
(19502, '692f29304fb46', 'en', '1adc583749a62cde18ed5d762c8804cd', 'Please fill in all the fields below to create the Manifest.json file', 0),
(19503, '692f293050002', 'en', '75e7422f2fe253fc69d3f6c148d197ee', 'Background Color', 0),
(19504, '692f293050f04', 'en', '04975fb6c1a2d1e145fd9b2e2d58d942', 'Theme Color', 0),
(19505, '692f293051355', 'en', '82a7aefe8c30b20734dacae486d21f98', 'Download manifest.json', 0),
(19506, '692f29305163d', 'en', '7e0f36a384ee772e0f336c0cf77f09e0', 'Display guidance popup for HomeScreen settings', 0),
(19507, '692f293051a07', 'en', '8903861290617267b361478ab7f16f31', 'Text Color', 0),
(19508, '692f293052076', 'en', '279b8498659a9abbae4cbebef196f791', 'Name mentioned in \'Manifest Settings\'', 0),
(19509, '692f29305246d', 'en', 'a106009c463fb744b1d4cb9f042f71fa', 'Safari (macOS) Configuration', 0),
(19510, '692f293052834', 'en', 'f929017e512734a94b96d58f2ebc5d38', 'Comma separated and enter only sub-domain name (excluding main domain name)', 0),
(19511, '692f293052c62', 'en', '98fc9226c3fe878e39cd048fbd1c3692', 'Short name', 0),
(19512, '692f29305301a', 'en', '15dc451463a8c362e9e75e2b85b45574', 'IOS Icon', 0),
(19513, '692f2930533d9', 'en', '5fd45a3fbd3a5706820479006bfd93a5', 'HomeScreen popup Background Color', 0),
(19514, '692f2930538d4', 'en', '24089c82cd5e897dd5a49247fb9e2656', 'HomeScreen popup Text Color', 0),
(19515, '692f293053b7f', 'en', '21d7b993422dcc901ab2542258b3ad29', 'HomeScreen popup Text', 0),
(19516, '692f293053e2f', 'en', '427741cfdb9536447712e14cec1b1842', 'Website Push ID', 0),
(19517, '692f293054e34', 'en', '8eca9c4465a08ff11892e7b7b8a7790f', 'p12 certificate', 0),
(19518, '692f293055209', 'en', '004779b951f00aa5f78bdbe74ec1a047', 'Website name', 0),
(19519, '692f293055891', 'en', 'f0eb130d03f925bc274658e3e1262d18', 'Website_icon', 0),
(19520, '692f293055c57', 'en', '90d75b2ed271b273135a2dad47c38070', 'The default and advanced configurations for the domain', 0),
(19521, '692f293055f92', 'en', '513deb18c4e66bb678f40de1a0937dcd', 'Auto add welcome notification when add new website', 0),
(19522, '692f29305620f', 'en', '1442a7b6e2c20b27775175eecba84dac', 'mins', 0),
(19523, '692f2930564b9', 'en', '5d6a643e7b82ed8a3465a77b0758561c', 'from when a visitor subscribes to Web Push', 0),
(19524, '692f293056785', 'en', 'e52a24a9fe6ac97328cf3a0f4fe2f661', 'from previous notification', 0),
(19525, '692f293056e35', 'en', '59a6f0512a75571a35dd945161509d44', 'Welcome to our platform', 0),
(19526, '692f2930573a2', 'en', '2430a9e84cc4b2fdaffacf7ab1917ee8', 'We help you enhance customer engagement through the strategic use of real-time web push notifications.', 0),
(19527, '692f293057c59', 'en', '0ac41dd73048106a78e5036237a2372e', 'Get started here', 0),
(19528, '692f293057fa0', 'en', '0399fd9d576177d5bca8b36a1e7bdec4', 'Send to new subscribers with a sequence of notifications', 0),
(19529, '692f293058247', 'en', '745979015e01e5da63d754675dfeb8de', 'Welcome Notification', 0),
(19530, '692f293058871', 'en', 'fe83fe4d43244bb1ca4e8943ba3e4011', 'Web Push Notification - Welcome Notification', 0),
(19531, '692f293058f45', 'en', '5f571982cfed88d0a4b0a057a3c9e1d3', 'Bell Icon', 0),
(19532, '692f2930596b3', 'en', '945d5e233cf7d6240f6b783b36a374ff', 'Left', 0),
(19533, '692f29305a713', 'en', '92b09c7c48c520c3c55e497875da437c', 'Right', 0),
(19534, '692f29305ab0b', 'en', 'ebee8133d40fcbe36b0b8a723db92dd3', 'Left (px)', 0),
(19535, '692f29305af01', 'en', 'b6d7327da8d57ad25bf8cfb65dfc5bf1', 'Right (px)', 0),
(19536, '692f29305b305', 'en', '0bab8f196e6ac18088d28dd9a0f863f4', 'Bottom (px)', 0),
(19537, '692f29305bd43', 'en', '178ccd2382a9ac8b58f7be1d1192f831', 'When you select the Disable option, the widget icon image will be hidden on your website, making it invisible to your visitors. If you want to display the widget icon again, you just need to activate it again.', 0),
(19538, '692f29305c2f1', 'en', '6ed562a0d4381eef12d92c87520f3208', 'Widget', 0),
(19539, '692f2930d98e9', 'en', '2c29d487727ea8926c090ceeb7c8799c', 'We are your solution', 0),
(19540, '692f2930da21a', 'en', '0cd46c48113c490452ed86efb5b21357', 'Enhance Engagement & Retention with', 0),
(19541, '692f2930dac07', 'en', 'cc7403482c4a0b6b95c3cc310add1179', 'Web Push Notifications', 0),
(19542, '692f2930daf23', 'en', '2e5cd2b4bfd44b629bef2eacb1d06f90', 'We help you design notifications such as images, text, or interactive components to capture user attention and encourage their interaction', 0),
(19543, '692f2930db1ce', 'en', 'd59048f21fd887ad520398ce677be586', 'Learn more', 0),
(19544, '692f2930db444', 'en', '794d692e78dc3bccb126b6b504ab5e33', 'No credit card required', 0),
(19545, '692f2930db76f', 'en', '564383e225420af6439cae080a06be6f', 'Get start now', 0),
(19546, '692f2930dbbc7', 'en', '92fdea6325628a45de2a3bab21df2174', '98K+', 0),
(19547, '692f2930dbfb1', 'en', '504894b22ecc743eb94d05d5c70e4f80', 'Campaigns', 0),
(19548, '692f2930dc442', 'en', '601134fb189b572df2be7c62821a5db0', '5K+', 0),
(19549, '692f2930dc70d', 'en', '622fbbcf746903b903f2af5462c8550a', '4.9', 0),
(19550, '692f2930dccee', 'en', '70d0c3282a43f3bc6303aa4fd659ed4c', 'Satisfaction', 0),
(19551, '692f2930ddf92', 'en', '867a29196a5c6955e3870d19dbcb8c2f', 'Trusted by 20,000+ clients', 0),
(19552, '692f2930de45a', 'en', 'c394d78e18e370715c50cd2ecef6ee31', 'Total Digital Marketing Campaigns completed per month', 0),
(19553, '692f2930de951', 'en', '0e861542397041e635f7235509fe3c0f', 'Notifications are scheduled without interruption every week', 0),
(19554, '692f2930debc5', 'en', '553f27c4b4191634e970aacf9557cc12', 'Clients choose us to build brand through Web Push', 0),
(19555, '692f2930e0fdc', 'en', 'c55460511f08b5965953e27b3a6f5657', 'Deliver visually engaging push notifications', 0),
(19556, '692f2930e1b9c', 'en', 'ddaf1684ba28341f0f36ecdeaf591b11', 'It is essential for every modern website to include web notifications, as they offer a unique capability to send direct messages to customers, whether they are currently using the website or not', 0),
(19557, '692f2930e3e37', 'en', 'fce520ed13dae03e4e6cb73003efad87', 'Notification Composer', 0),
(19558, '692f2930e5db1', 'en', '01f67ec6ee5cdeb280ebf3199ba741eb', 'Create impressive web notifications by personalizing the title, body, link, icon, expiration, and sender domain. Additionally, you can enhance them with emojis, large images, and action buttons.', 0),
(19559, '692f2930e7dcb', 'en', '5d841da42fc3d780f12b843b70af8ed3', 'Easily create automated welcome messages for new subscribers. Ensure timely engagement by having these messages sent immediately upon subscription.', 0),
(19560, '692f2930e9010', 'en', '381ce0c107005a0ba2ab012743da418d', 'Offline Notifications', 0),
(19561, '692f2930e9701', 'en', '02efd35e9edbca754b2a2a28b040ae82', 'Schedule and send push notifications at any time and ensure delivery to subscribers, even when they\'re offline, so they receive notifications upon reconnecting to the internet.', 0),
(19562, '692f2930e9f29', 'en', 'fbba0ff99d6404e0b939e3bf2d82c381', 'Custom Domains & Branding', 0),
(19563, '692f2930ea5d8', 'en', 'fddd55d7687f78a7eef1a6a0df0915dd', 'Boost brand recognition and trust and drive engagement with custom domains and branding. Your custom-branded domain will be shown as the sender on all push notifications, enhancing trust and boosting click-through rates.', 0),
(19564, '692f2930eae29', 'en', '0f8079859c9d2bc7bc4b4648874888f0', 'Campaign Management', 0),
(19565, '692f2930eb60f', 'en', '6f6ecbb95eb5deabe7b395471701667a', 'The ability to effectively oversee and control all notification campaigns while also obtaining a more comprehensive understanding of the characteristics, behaviours, and preferences of the target audience at each campaign.', 0),
(19566, '692f2930ebb61', 'en', '4d39cb0f97168195fb483fd7a43c1aa6', 'Notification Calendar', 0),
(19567, '692f2930ebea3', 'en', '6d7b2ab93e08c17efbc549a35ac425a8', 'Easily visualize all your scheduled notifications, allowing you to review and fine-tune them before they go live. With a clear overview of your marketing plan, you can ensure consistency, creativity, and strategic alignment in every notification.', 0),
(19568, '692f2930ec421', 'en', 'aa5628492b521e41552cb094971d1b55', 'Auto Segmentation', 0),
(19569, '692f2930ec910', 'en', '0915b214d247c0a77e134fe45858199d', 'Segment push notifications to target the appropriate subscribers at the optimal time, maximizing your results. Create dynamic segments based on user behaviour to enhance the effectiveness of your messaging.', 0),
(19570, '692f2930ed07e', 'en', '0a3c165d7ae6122360bcfa69ac441092', 'Manual Segmentation', 0),
(19571, '692f2930ed733', 'en', '9eb8a5dd763b0abd032aa48d349394a9', 'Create segment users manually based on subscription pages, site interactions, device type, location, and other relevant factors. Group users by common characteristics to send target messages to them according to their interests.', 0),
(19572, '692f2930edd51', 'en', 'e74591e17f414f11259091c788416312', 'Sent Notification Analytics', 0),
(19573, '692f2930ee197', 'en', '13b3ab632bfc26296b42d6ab082e78fa', 'Gain a comprehensive understanding of the effectiveness of your notifications in reaching and engaging your audience. Assess the impact of your messaging to optimize engagement strategies.', 0),
(19574, '692f2930ee488', 'en', 'b73250b3537855df9bfbd755660270c8', 'Subscribers Analytics', 0),
(19575, '692f2930ee76c', 'en', '54daca285d30653d723f51cf66b9317d', 'Track and analyze the fluctuations in subscriber numbers over a specified period. Evaluate these changes to inform strategic adjustments and improve subscriber retention and growth.', 0),
(19576, '692f2930ee981', 'en', 'f199ce80f2a77da0dcacaccd993dcb97', 'Subscribers Information Analytics', 0),
(19577, '692f2930eed5e', 'en', '79001e5cc78609187c93b098a35a5ca6', 'Gain in-depth insights into your target subscribers, encompassing their interests, visit frequency, location, device preferences, and more. Utilize this comprehensive data to tailor your strategies and enhance audience engagement.', 0),
(19578, '692f2930ef061', 'en', 'a5badbd2748bcfb416f4daf831cb47c6', 'Geolocation Analytics', 0),
(19579, '692f2930ef375', 'en', '9c7ec70732c35663f46c43d0589061a8', 'Obtain valuable insights into your subscribers\' countries and other pertinent geographic data globally. Leverage this information to refine your targeting strategies and optimize outreach efforts.', 0),
(19580, '692f2930ef873', 'en', '3602971c4b088b58daf3059653331c19', 'Brower/Device Analytics', 0),
(19581, '692f2930efe2e', 'en', 'e2f292019f97c3e76677c399fdd8488d', 'Analyze the browsers and device types your subscribers use to access your site, along with corresponding click-through rate (CTR) insights. Utilize this data to optimize your content and improve user engagement across different browsers and devices.', 0),
(19582, '692f2930f04e8', 'en', '135aaf49c50cd65f4351b3ffa4686f70', 'Customizable Opt-Ins', 0),
(19583, '692f2930f0a11', 'en', 'baf2a0e3dca5682801472ba2f0fb4806', 'Increase your subscriber base by implementing well-timed, targeted push notification opt-ins. Configure these themes to trigger at the perfect moment for maximum signups, using criteria like time on the page, scroll percentage, or clicks on specific elements.', 0),
(19584, '692f2930f0ee3', 'en', '52a253559a0f4a969f7183ff493f4ec6', 'Customizable Widget', 0),
(19585, '692f2930f360e', 'en', '7e52fdf50ba5e2a70088b51f01d1c6c1', 'Collecting subscribers on your website is effortless with the widget, whether using a subscription prompt, floating action button or subscribe button. Customize every aspect, including text, colour, position, icon, and additional design elements.', 0),
(19586, '692f2930f3fa8', 'en', '4efba051ece7d5d5f11bb02ce5604560', 'Compatibility with popular web browsers', 0),
(19587, '692f29310045e', 'en', '80bb6533afa716584d0fc0e620f46310', 'Our platform enables the sending of desktop and browser notifications across Google Chrome, Safari, Firefox, and other major browsers.', 0),
(19588, '692f2931008ce', 'en', 'e4a297a0f76119a442c2595ac040673e', 'Edge', 0),
(19589, '692f293100d28', 'en', '00ec5040d6f5d8950d36b9f7fae1a49a', 'Operar', 0),
(19590, '692f2931013d7', 'en', '3910b1e0ccab19bc46fd9db27cca49c9', 'Samsung', 0),
(19591, '692f29310189f', 'en', '2362690f98611d89d782357c7738ba9c', 'Let Us Do More For You', 0),
(19592, '692f293101e78', 'en', '5c2f6fe3097bca5f46e12b3d90219101', 'Integrating web push notifications can yield substantial benefits for your business.', 0),
(19593, '692f293103512', 'en', 'e6c5ee5a37c5f0278e21728c1ee62ee7', 'Customer engagement strategy', 0),
(19594, '692f2931040f6', 'en', '1795bb3c337f5ca3d14d0a2fe428d0f7', 'We enable you to enhance your customer engagement strategy by driving users back to your site, even when they are browsing elsewhere', 0),
(19595, '692f2931046b5', 'en', 'd861bf406f3255a2c0f04e933f5be9dc', 'Turn Site Visitors into Subscribers', 0),
(19596, '692f293104b5e', 'en', '7b1325d47f826d2beb1576673e88c5d2', 'Visitors can easily subscribe to web push notifications with a single click, without needing to provide personal information', 0),
(19597, '692f29310543b', 'en', 'b9003b260414fd9829a4ef8d227a1219', 'Higher Conversion Rates', 0),
(19598, '692f29310646c', 'en', 'ae316a26f9073b9841b5fffbd0c400c2', 'Research indicates that web push notifications achieve conversion rates thirty times higher than email', 0),
(19599, '692f293106ac7', 'en', '9a15e7eb06760765ead79d0cac57d82d', 'Increased website traffic', 0),
(19600, '692f29310709b', 'en', '1cccd1a090333c37f5cbf3da5f7ecfd5', 'Keep your brand in users\' minds and provide valuable content, which can lead to higher traffic, better visibility, and increased sales opportunities.', 0),
(19601, '692f293107674', 'en', 'cf5831cce8b6e7f49239f7ad393fd501', 'Deliver Personalized Notifications', 0),
(19602, '692f293108110', 'en', '8e9faec67f78f5992d06fa6b1ddd6394', 'Customize notifications so that they are specifically relevant to the unique preferences or desires of an individual or group', 0),
(19603, '692f293108b5e', 'en', 'f51db1384fe482d02816dd7a6f992a7d', 'Experience our service for free, with no commitments or payment information required.', 0),
(19604, '692f2931092d8', 'en', 'eb29cc48042160f0497d4debe84d9ee7', 'Complete Tool for Social Media Agencies', 0),
(19605, '692f29310a0ce', 'en', 'ee4c817a3f1891ca17eb545a9b2792ed', 'It\'s amazing to have found a tool that integrates all the necessary resources for a Social Media Marketing agency into one comprehensive and accessible platform.', 0),
(19606, '692f29310b056', 'en', '0d6bd998e7d8bcbf4b8c47e5c3690871', 'John Carter', 0),
(19607, '692f29310ba4b', 'en', '6f44e1794f0520f89db7e843f7c9b17d', 'Digital Marketing Manager', 0),
(19608, '692f29310c952', 'en', '9934856d59654f0e66e462a41aedbee3', 'Efficient Marketing Management and Expanded Presence', 0),
(19609, '692f29310dc2b', 'en', '993538c79fbe74fb69ac1a34af2644cb', 'With this platform, I can efficiently manage my marketing efforts, reduce the time spent on tasks, and expand my presence in multiple locations effortlessly.', 0),
(19610, '692f29310e88d', 'en', 'f650ae6912bb007451a746136ed24971', 'Emma Grace', 0),
(19611, '692f293110357', 'en', '70f8d7b31ba8402d67905770a5720663', 'SEO Specialist', 0),
(19612, '692f293111f83', 'en', '5f6e5eba70343d22c637423432630bf1', 'Comprehensive Analytics and Impressive Post Management', 0),
(19613, '692f29311354a', 'en', '59eea154bc3696b81b0e49b9150307a3', 'I really appreciate this platform for its comprehensive analytics, ability to schedule in bulk, versatile scheduling options, and impressive post appearance.', 0),
(19614, '692f2931143af', 'en', '5ec059d8a38ae844d0328ded6b24c68b', 'Liam Scott', 0),
(19615, '692f2931155f9', 'en', 'a79bbadcd47f8feb1ac7b1d181c534d5', 'Social Media Strategist', 0),
(19616, '692f293116928', 'en', '0474c2621affb30186f02b2d6ac93142', 'One Hour a Week, Zero Social Media Worries', 0),
(19617, '692f29311704e', 'en', '0501465a7928e79a741997d2e8b2734b', 'It’s fantastic to spend just an hour each week adding to my library and then not have to worry about social media for the rest of the week.', 0),
(19618, '692f293118c4b', 'en', '172f735e0a0e4a409a74f84bce37f20d', 'Ava Rose', 0),
(19619, '692f2931198e3', 'en', 'cdf3d574b501b5f5c5a125006a263b9a', 'Social Media Analyst', 0),
(19620, '692f29311a769', 'en', '48c5bff59a7b144b0dac9b3ba3f963c9', 'Doubling Growth and 68% More Productivity', 0),
(19621, '692f29311b8b0', 'en', '30525aa83af9f4488be61e3f398470b0', 'Thanks to this tool, our company has grown doubled. Without it, we would have been floundering, but now we’re accomplishing 68% more work with the same team.', 0),
(19622, '692f29311bc88', 'en', 'bd6fa597b6048c5975732573f65a18a6', 'Noah James', 0),
(19623, '692f29311caa5', 'en', '5394a538c8ff2b122ac065401fe80dbf', 'Content Manager', 0),
(19624, '692f29311d79b', 'en', '1e50da1f23d6b677efd5dc69f110fbcd', 'Easy Scheduling and Metrics with the team', 0),
(19625, '692f29311dc6e', 'en', '4334ebc3686b855772a47f9839cf3f64', 'This incredible platform has unified our team. It offers easy post scheduling, smooth team collaboration, and centralized metric sharing with all stakeholders, all in one convenient place.', 0),
(19626, '692f29311ea29', 'en', '3dbe087138c28b1225eac322cf8219bf', 'Olivia Claire', 0),
(19627, '692f29311f00d', 'en', '74c9a9b317568096b5be53972313e269', 'Marketing Automation Specialist', 0),
(19628, '692f29312011b', 'en', '90c6c71b852eafd14030d4128815753d', 'Join over 5,000 satisfied customers who trust us to help them manage their web push notifications', 0),
(19629, '692f293121301', 'en', '2c8013988921c80f4b00d341b7a6b529', 'You can get started in mere minutes.', 0),
(19630, '692f29312198d', 'en', '8a0ecf6ffc2effb9febbbb0d9f1d6d28', 'Sign up for Free', 0),
(19631, '692f293121d33', 'en', '393e8dadf37ef7c2d6ddc719ee2dddfd', 'Manage social <span class=\"text-warning\">media accounts</span> through one centralized dashboard', 0),
(19632, '692f2931226ab', 'en', '3c21a298a92beda2b15967ceac53b3f9', 'We help you that planning and schedule your posts to analyze and optimize performance on your social media accounts.', 0),
(19633, '692f2931234ca', 'en', 'b1c8873fce36bf1177a043b44632b5f0', 'Total Social Media Campaigns completed per month', 0),
(19634, '692f293123c5c', 'en', '8a4d2444f78aeea4a9019295e807b1de', 'Posts are scheduled without interruption every week', 0),
(19635, '692f2931244f3', 'en', '678d32b5b4a3ffac983285b00d1ea8cb', 'Clients choose platform to build brand through social media', 0),
(19636, '692f293125473', 'en', '21021ea0e52be8e9c599f4dff41e5be0', 'Feature', 0),
(19637, '692f293125866', 'en', 'f8589dc2b9b274878474c01b49986340', 'It is the best solution for Individuals, Small or Large Companies, Software Companies, and Digital Marketers.', 0),
(19638, '692f2931263a1', 'en', 'fb91848eca3b31d3a93196a5f24caf4d', 'Create and publish social media content across multiple platforms. Individuals, Small or Large Companies, Software Companies', 0),
(19639, '692f2931278d8', 'en', 'ccf96d9dd92671c13d176262b57f35cc', 'Select your date, time or whenever you want to publish on each your social accounts. A few clicks to complete and enjoy.', 0),
(19640, '692f293127c84', 'en', '6cfa5a789a8498833167e9dd1ae8a05f', 'Bulk upload multiple posts', 0),
(19641, '692f29312827a', 'en', '9791f0913c2ba0f19c70cd2161c3d46a', 'Save time and effort by scheduling more than a hundred social media posts using our Bulk Uploader in three easy steps.', 0),
(19642, '692f293128772', 'en', '96cabcb264fd9f91fd74779999b4ab66', 'Clear and Concise Dashboard', 0),
(19643, '692f29312930f', 'en', 'ee2340b38da99bd09866ab6b8ad6b114', 'It helps you to quickly and easily understand all your post reports on social media networks', 0),
(19644, '692f29312a12a', 'en', '1216b89a638f1c5d12538a37f863fb9c', 'Maximizing Business Growth with Social Media', 0),
(19645, '692f29312aa25', 'en', '2006da35dbb7a27154b9cf7b54eb3374', 'Creating attractive content can be a challenging and time-consuming task. Let us ease the burden by helping you effectively distribute your ideas across all relevant social media channels, ensuring that your content reaches a broader audience.', 0),
(19646, '692f29312b3cc', 'en', '69ae1e82087ddd2cb126b760576c4fe5', 'Boosting Brand Visibility Through Strategic Social Media Engagement', 0),
(19647, '692f29312c1f4', 'en', '65a0e22ea6e92373d3c422af9b4a9e57', 'Maintaining a consistent and strategically planned social media presence significantly enhances your brand’s visibility and recognition, ensuring that your message reaches a wider audience and reinforces your brand identity over time.', 0),
(19648, '692f29312cfa3', 'en', '8c1a15d2fb04db359bebd4fee43a5e1e', 'Enhancing Website Traffic Through Effective Social Media Strategies', 0),
(19649, '692f29312d4b6', 'en', 'd756547d6bd8aef55dce439ff5d16339', 'Effective social media management plays a crucial role in driving increased traffic to your website by strategically placing well-designed links, executing targeted promotions, and creating engaging content.', 0),
(19650, '692f29312e3d7', 'en', '989cb18e6999046bd8e0f6c1c66239b0', 'Achieving High ROI with Social Media vs. Traditional Advertising', 0),
(19651, '692f29312fc60', 'en', '0321217dc322da678e6ca2219eacbc8e', 'Social media offers a highly cost-effective method for reaching a broad and diverse audience compared to traditional advertising channels, providing businesses with a significantly higher return on investment.', 0),
(19652, '692f2931300b1', 'en', 'c6b871b921a925f0c07d9159a7716962', 'Strengthening Customer Relationships with Consistent Social Media Presence', 0),
(19653, '692f2931317fa', 'en', '31872b30dfe28de7cbc74e39baf881de', 'By regularly engaging with your audience, sharing valuable content, and consistently representing your brand’s voice, you build trust leading to long-term customer loyalty and a deeper connection with your audience.', 0),
(19654, '692f2931322bb', 'en', 'ff293c8866801a6120be5fab82c309bf', 'Brand Awareness', 0),
(19655, '692f29313333f', 'en', 'ed3c76671c6647134ec0545728d6550d', 'Website Traffic', 0),
(19656, '692f293135241', 'en', '572485039d0d4007aec24fc4ba2bed1f', 'Cost Efficiency', 0),
(19657, '692f293135d3b', 'en', '59d71aae92a15e9390de18ec4eae0528', 'Customer Relationships', 0),
(19658, '692f293136675', 'en', '27fd831f11006b77904f841dff99f09c', 'Streamline Social Media and Unlock Advanced Features', 0),
(19659, '692f293136ffa', 'en', '0fbe55e543475468dcb326784fb78fec', 'Beyond managing your social media accounts from a single location, we offer a suite of advanced features designed to take your social media efforts further.', 0),
(19660, '692f293139734', 'en', '9b517cba20eaf9e8f7d537bf42c3dd34', 'Save & Get Caption', 0),
(19661, '692f29313b2b3', 'en', '9f70c522779c39a751db9dad29f2e23e', 'Save time on social media by connecting your accounts to the platform. With us, you can manage activity for all your linked accounts in one place, removing the need to sign in to each social network individually.', 0),
(19662, '692f29313c78a', 'en', 'a789fdbf04062dc64ce7a6c6e64bf88c', 'With the file manager, you can create and view the files/folders hierarchy and access a range of functions like uploading, moving, as well as deleting files, and folders.', 0),
(19663, '692f29313d275', 'en', '2cb23bf54431af0353a5a1408e42ddee', 'A watermark is a visible overlay that is applied to an image that is placed in a prominent location on the media file, such as the corner or centre.', 0),
(19664, '692f29313e57b', 'en', 'cfc16ff645510d628e9f298a1e655b81', 'Produce attention-grabbing, remarkable, shareable, and stunning images with Image Editor which is integrated with our platform. You can edit and enhance your photo before publishing it to your selected network.', 0),
(19665, '692f29313e8f7', 'en', 'd6107e117e19bbf0fb5ddacf916c135f', 'Social Media Post Types', 0),
(19666, '692f29313f358', 'en', '6dcea9114833faa0411d0251fcc85dd2', 'There are several types of posts that can be created on our platform such as Images, Videos, Links and text and we are constantly evolving, and new features and post types are added regularly.', 0),
(19667, '692f2931426cf', 'en', 'ed4beb072e3845c0077a2c8269a25669', 'It’s an ideal tool to create massive content. It could minimize the risk of account lockouts if social media platforms tag the messages as spam.', 0),
(19668, '692f293143f1f', 'en', 'ee8c29977bf32d1ac110ac0826ed1096', 'Get started free', 0),
(19669, '692f293144f00', 'en', '3989320fa4ff63a9da18ee2769166855', 'We receive high praise from our clients for our outstanding results, approachable service. Take a look at what some of them have to say.', 0),
(19670, '692f293146127', 'en', '044c2e7d397cc485e8a001a2d05b3948', 'Join 5,000 happy customers like you who trust us to help them manage their social media calendars.', 0),
(19671, '692f293151543', 'en', '6ee8b85efbfe0d65907bc0843bcd27ea', 'Start your business growth', 0),
(19672, '692f293151e6d', 'en', '62306062df9127b8c31fac83a14fb75e', 'The simplest way to manage', 0),
(19673, '692f2931527d9', 'en', 'e654f7a86a4458b9cd662267e0f29b52', 'Benefits', 0),
(19674, '692f29315398b', 'en', '113aeab1d57870e3775053cf0d46d77c', 'We understand what you need', 0),
(19675, '692f293153d4c', 'en', 'd73816dd33eea4cf00eb7eabc36812dd', 'We offer a complete suite of solutions carefully designed to meet your unique business needs, bringing everything together in one cohesive and user-friendly platform.', 0),
(19676, '692f2931550f3', 'en', 'f79bc3ea06543c50c74bb967777697cf', 'Rather than navigating the complexity of multiple subscriptions, you can benefit from a unified structure. Additionally, the burden of managing several vendors is greatly reduced, simplifying budget planning.', 0),
(19677, '692f29315558f', 'en', '92a86e8a8db30a5d0aebf401fe12c0b4', 'Excessive use of applications can diminish productivity. Switching tasks between multiple apps consumes time and can lead to frustration within a digital marketing workflow.', 0),
(19678, '692f29315585e', 'en', 'eca7916d3a1891e3a0fa812bfcd4818a', 'An all-in-one software solution stands out for its seamless integration, streamlining setup and reducing the likelihood of encountering unexpected software conflicts in the future.', 0),
(19679, '692f293156109', 'en', 'c825199ada53e8870ac0816825c9c1b2', 'By leveraging a contemporary data platform, you can access real-time operational insights that empower swift, informed decision-making, enabling proactive rather than reactive strategies.', 0),
(19680, '692f29315801e', 'en', '062e45828fdd2ef010ef73a2c2b32db1', 'Ideal for any business size', 0),
(19681, '692f293158d25', 'en', 'c743553fd720824f7dec386f66be476d', 'Our digital marketing platform is ideal for businesses of all sizes. From cost-effective solutions for small businesses to comprehensive tools for large enterprises, it accommodates a wide range of requirements.', 0),
(19682, '692f293159bc1', 'en', '8c4bbcce972916eafc59df974ef853b5', 'User-friendly platform for beginners', 0),
(19683, '692f29315bad2', 'en', '23fae629df31a9acf62b14f506965640', 'The platform includes an intuitive design and straightforward dashboards. It has various resources, such as tutorials, webinars, and responsive customer support to ensure a smooth learning experience.', 0),
(19684, '692f29315bf7b', 'en', '21bd3d7a709e611cfe52d9fd1c64de3e', 'Our support is available to assist you', 0),
(19685, '692f29315d5bb', 'en', '9c7ce4549e83e448b54a6898facc9ed0', 'Our support services include 24/7 live chat for immediate help, email support for detailed inquiries and follow-ups, and a comprehensive knowledge base that offers a wealth of information and resources.', 0),
(19686, '692f29315da12', 'en', '622870ceee4bdcc3d1dca32f76c64edc', 'Key Aspects', 0),
(19687, '692f29315e0f7', 'en', '9413542b381b9c0929a8ef5d2634d5fc', 'Achieve more with less effort', 0),
(19688, '692f29315ea62', 'en', 'fca71d319862826d13646317dfdc4561', 'This effective tool is designed to simplify your workflow, boost operational efficiency, and enhance your marketing ROI', 0),
(19689, '692f29315ee13', 'en', '8c866498928aad4c1723391ec9670744', 'Make workflow smooth', 0),
(19690, '692f29315f2a6', 'en', '315665f275eb5034f8bb81ef0e1cfd5f', 'Think of automation as a dedicated marketing assistant who’s always on the job, never taking a break or a day off.', 0),
(19691, '692f29315f86b', 'en', '29860db0df2353eb5357e1e86d960e0c', 'Data-driven optimization', 0),
(19692, '692f293160278', 'en', 'fd85adc07940d2bbdc46b127a4dd7fa9', 'By providing valuable insights, marketing automation platforms facilitate data-driven planning for future campaigns.', 0),
(19693, '692f293160a53', 'en', '176f2bdb117e310c6591089876789b38', 'Expand your efforts', 0),
(19694, '692f293160dca', 'en', '06c9d003ec1c2228af3ddaf7ade602f6', 'With business expansion comes greater marketing needs. It helps you amplify your efforts without expanding your team.', 0),
(19695, '692f29316144d', 'en', '441f9d431923bfb643445f01c25c9077', 'Personalized Content Delivery', 0),
(19696, '692f2931618a7', 'en', '16a8d3471c8769733c08dc5d59f8f0aa', 'Boosts the effectiveness of your marketing efforts by reaching the right audience with the right content at the perfect time.', 0),
(19697, '692f293161bfa', 'en', '0b7e99f7ad29b0f1e34f086194ef9ba1', 'Support marketing team', 0),
(19698, '692f293162085', 'en', '2a2d594b68e13385a15abdedbbd807a8', 'It serves as an invaluable ally for marketers who drive results, enhance customer experiences of the modern marketing.', 0),
(19699, '692f29316245a', 'en', 'd6abddd07d0f51716b7f2651bdd2da27', 'Automate boring tasks', 0),
(19700, '692f29316286e', 'en', '2bcd2a73c6cbcd93a2a62205cf2a3523', 'Automation reduces the time spent on repetitive tasks, allowing marketers to focus on strategy and creativity.', 0),
(19701, '692f293162c30', 'en', '0ad65d958b968407b3b0ee30c753b5a0', 'Exceptional Results and Intuitive Interface!', 0),
(19702, '692f29316326d', 'en', '3425ebbff09f3519ba24deec0b3fb3c1', 'The interface is user-friendly, making it easy for even beginners to navigate. Highly recommend it for any business serious about scaling their online presence!', 0),
(19703, '692f293163891', 'en', '55d36bcd25380ecc34746c3890feb406', 'Michael Smith', 0),
(19704, '692f29316408a', 'en', '0cef8d050cb97f12d7a4ee26e8269fa2', 'Boosted Our ROI Significantly!', 0),
(19705, '692f293164415', 'en', '3a5756e40d4407b8d154c29ff004a3f0', 'Switching to this platform was the best decision we made this year. Our ROI has seen a 40% increase. A must-have tool for any digital marketer.', 0),
(19706, '692f293164755', 'en', '15b1c2a121ecdb58f97d420ddb6d2d30', 'Emily Johnson', 0),
(19707, '692f293164bf8', 'en', 'a25e5ac7e125fe880217f1970318ba59', 'Comprehensive and Easy to Use', 0),
(19708, '692f293165152', 'en', '541d91bd6431509f9cc6a963c91b6c72', 'This platform offers everything we need in one place. The integration capabilities with other software we use are seamless, saving us time and effort. ', 0),
(19709, '692f2931658f2', 'en', 'bf05a26a1b04d8e9701d163b5394635a', 'Samantha Brown', 0),
(19710, '692f2931662f2', 'en', 'e38a4e19617d9f45f368d24faf761aea', 'Game Changer for Our Marketing Strategy', 0),
(19711, '692f2931668a6', 'en', 'd3741d0e862d647784a7ea47086603be', 'We’ve tried several digital marketing platforms over the years, but this one stands out. The ability to track customer journeys and segment audiences has allowed us to personalize our messaging like never before.', 0),
(19712, '692f293166b4c', 'en', '972735291e9dae3b229865e06664c59f', 'David Lee', 0),
(19713, '692f293166dae', 'en', '601145e70be1378d75d678aa29edf776', 'Content Marketing Coordinator', 0),
(19714, '692f293167004', 'en', '5e574b04b5f31cf297f2333dd92fb07c', 'Outstanding Features and Support', 0),
(19715, '692f293167269', 'en', '1213aebe67a0eb840eb9a2d53a61dc75', 'The variety of features available on this platform is impressive. From detailed analytics to customizable dashboards, it has everything a digital marketer could ask for. What sets it apart, though, is the exceptional customer support.', 0),
(19716, '692f293167496', 'en', '13398957abc0f13a7475f150fda9b7ac', 'Jessica Taylor', 0),
(19717, '692f2931676a0', 'en', 'df581a715c0e326db9b3eabd18bdf806', 'PPC Campaign Manager', 0),
(19718, '692f2931679aa', 'en', '037c59612e377fdd789f3ed481e0ec18', 'Perfect for Growing Businesses', 0),
(19719, '692f293167da3', 'en', 'de1192837257baa9e71c06b6594c4365', 'Finding a cost-effective yet powerful digital marketing platform was challenging as a small business owner until we discovered this one. The platform has helped us expand our reach and engage with our audience more effectively. Highly recommend!', 0),
(19720, '692f293168176', 'en', '660ef3fc17b0df51a68dd5ccca331182', 'Andrew Clark', 0),
(19721, '692f29316a5d9', 'en', 'ed49a36c4fd547e5e2ace11bef4f21cf', 'Platforms', 0),
(19722, '692f29316bcf1', 'en', 'ee09e0bf99bec1a73c40cfabb9f04f02', '© Copyright 2024. All Rights Reserved', 0),
(19723, '692f293177b19', 'en', '4b56f0ecccebde394dcd4b02c4da1da6', 'Maximize efficiency with our automation features, and measure the success of your strategy using real-time analytics and insights.', 0),
(19724, '692f29317dd7c', 'en', 'bf7259ae109784a126a4fa26426e278b', 'Stackblue', 0),
(19725, '69327189089cd', 'en', '9cc8e80a9cd83287ac9133a82ec4860e', 'WA Live Chat', 0),
(19726, '6932718909271', 'en', '5e48f2660948be164f961a280abe040c', 'Live chat with WhatsApp contacts', 0),
(19727, '6932718909b63', 'en', '8cb5924e73aea6319b9a1ffddbb9c2fa', 'Use this feature to have live conversations with your WhatsApp contacts. Select a WhatsApp account below to start chatting.', 0),
(19728, '693271890a4ef', 'en', 'eba94347b2c7c8d68a31e501f094ff6c', 'Open Live Chat', 0),
(19729, '693271890aabb', 'en', 'b3e8fda26c3d17d5da91a5cf0e591cc5', 'No WhatsApp Accounts', 0),
(19730, '693271890b400', 'en', '35a90d62085f0f340fa091d4a3ecbc8c', 'You don\'t have any active WhatsApp accounts. Please add a WhatsApp account first to use the Live Chat feature.', 0),
(19731, '693271894db1b', 'en', '007d5dc267e02ff105bbb43bd09630d5', '© 2025-26 MQ TECH GURU All Rights Reserved', 0);

-- --------------------------------------------------------

--
-- Table structure for table `sp_language_category`
--

CREATE TABLE `sp_language_category` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `dir` varchar(3) NOT NULL,
  `is_default` int(1) DEFAULT NULL,
  `auto_translate` varchar(32) DEFAULT NULL,
  `status` int(1) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_midtrans_history`
--

CREATE TABLE `sp_midtrans_history` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `user` int(11) DEFAULT NULL,
  `plan_id` int(11) DEFAULT NULL,
  `plan_by` int(11) DEFAULT NULL,
  `txn_id` varchar(255) DEFAULT NULL,
  `amount` text DEFAULT NULL,
  `status` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_options`
--

CREATE TABLE `sp_options` (
  `id` int(11) NOT NULL,
  `name` longtext NOT NULL,
  `value` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_options`
--

INSERT INTO `sp_options` (`id`, `name`, `value`) VALUES
(157, 'sidebar_icon_color', '0'),
(158, 'frontend_template', 'Stackblue'),
(159, 'website_keyword', 'WHATSAPP API'),
(160, 'website_description', 'Mass sending to WhatsApp with cloud system🎉📲'),
(161, 'website_title', 'MQ TECH GURU API'),
(162, 'website_favicon', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(163, 'website_logo_color', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(164, 'signup_status', '1'),
(165, 'social_page_facebook', 'https://www.facebook.com/people/MQ-TECH-GURU/100089488967349/'),
(166, 'social_page_twitter', 'https://x.com/mqtechguru/'),
(167, 'social_page_pinterest', 'https://mqtechguru.com/'),
(168, 'social_page_youtube', 'https://www.youtube.com/c/mqtechguru'),
(169, 'social_page_tiktok', 'https://in.linkedin.com/in/mqtechguru/hi'),
(170, 'social_page_instagram', 'https://www.instagram.com/mqtechguru/'),
(171, 'gdpr_status', '1'),
(172, 'base_url', 'https://wagrow.cloud'),
(173, 'beamer_status', '0'),
(174, 'wa_menu_type', '0'),
(175, 'landing_page_status', '1'),
(176, 'payment_symbol', '₹'),
(177, 'google_recaptcha_status', '0'),
(178, 'google_login_status', '1'),
(179, 'facebook_login_status', '0'),
(180, 'twitter_login_status', '0'),
(181, 'format_date', 'd/m/Y'),
(182, 'shortlink_bitly_status', '1'),
(183, 'theme_color', 'light'),
(184, 'format_datetime', 'd/m/Y g:i A'),
(185, 'sidebar_type', 'sidebar-small'),
(186, 'website_logo_mark', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(187, 'poupup_nofification_backend_status', '0'),
(188, 'embed_code_status', '1'),
(189, 'embed_code', '&lt;style&gt;\r\n    .float-wa {\r\n        bottom: 20px;\r\n        display: block;\r\n        height: 60px;\r\n        margin: 0px 12px;\r\n        overflow: visible;\r\n        padding: 0px;\r\n        position: fixed;\r\n        right: 12px;\r\n        top: auto;\r\n        width: 60px;\r\n        z-index: 2147483644;\r\n        box-shadow: 0px 0px 20px 0px rgb(0 0 0 / 20%);\r\n        border-radius: 60px;\r\n    }\r\n\r\n    .float-wa:hover {\r\n        transform: scale(1.1);\r\n        box-shadow: 0px 0px 20px 0px rgb(0 0 0 / 30%);\r\n    }\r\n\r\n    .img-wa {\r\n        width: 100%;\r\n        height: auto;\r\n    }\r\n&lt;/style&gt;\r\n\r\n&lt;div class=&quot;float-wa&quot;&gt;\r\n    &lt;a target=&quot;_blank&quot; href=&quot;https://api.whatsapp.com/send?phone=917357935653&amp;text=Hello%2C%20I%20need%20support.&quot;&gt;\r\n        &lt;img class=&quot;img-wa&quot; src=&quot;data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAFAAAABQCAMAAAC5zwKfAAAAS1BMVEVHcEwmz2omz2omz2omz2omz2omz2omz2omz2omz2omz2omz2omz2r///8u0W/4/vo91HmC46nf+OlO2IZm3Zbs+/K68NCg6r7P9N55IZbFAAAADHRSTlMArlOSHg80zPbed2NWckMYAAADgklEQVR42sVZ2XarMAwMENYQ79v/f+mluEEnGZnQctvOW4/pWKORLdu57KPt6qnqx3nF2FdT3bWXb+NaN/0wzE8Yhr6pr99ha+tmzGSIsarbrwY39cTGYOin65foxvktxsOU7a2fD6G/HRLeVSC2KLzqDoQHavcwvgvy2kB4+xia6y5fNX8Ze7K7fv4G+u4cH2LsjvCdj/FKfCcYz/lBqMDrtplPoXmtx1u5/oSyzmntnFWiXI+3F0PGEpvVwXh5XyC9CdqKQ1a3hQQqHfz9CTJoVUhj+1awcEneATJpwYt+VzE2fNJ5E+KCVXqO0rK1Q05PbHgmswX9YYZYzXlkwDguyGkvQKH9ShdfXLBxncdzsscrBYh8krRxmZDECCG2TIBaUhhc8Dxjn42u0WLn10TNBazp9Q6NrlfCBssvER8L+8FoLNbiaskImiIEwEmQQaAtm2L4Wn+S0/qFJEucs+YUi7AEmGcXOqWg5gz8KMFQw3ns5IdgikPzacwy0Odu5DIYxJb7e+JF589efe4whcps2dF58bliiN5i4UyoeAsq3FdEINtGNSaxAikbhUiZ0KiS0ai5urx6ItKmWIRdQuWZofEyMin0ioLlvKSpvQVC9ITmtX5NoSgQBq62L2geFYoIhQBJgD5MSLtOUv+PcI6SNJ8hVLSRsXspLSnIYdkU2vmI0Tr11hRYyua5GJyn5mKNTFrR1GzZ9DsrihjvRqusnygtW9iw9NYdIcwEkRml0eFxGhH0ITaBCVyR28TUkwi0+SauRhvYvkT+EFsxIQ+6wvaFBzmNxSy0IUpjs8eFDRZbgDWMFqWT/ORz1MkctgCuLUd2yxIuBmOSVlTx2EcbaqNoC0IoJR6rRGIGF9Rso9cwOXuWkrFw/moONQs8LgXFHUVIM7Y9BOnNZvOHpbZn2p7KOSselbPZ6PGKG6YwLmQuJqOBUmnzKB7ABEfirWJjDPmEbqIVT7eW3FpT1ouW4Jk4dyaC9Ck6qxZYF1Mek1HNpQAxRCeJbCM1xhv/+LNwUemv/MUn3jN8iG5bwgRJeYWLD3s1U+khU6wWrLkk/YHo4GrGXx6tMSvZButiSGZBCjRQvDyiaGXV/PpfQqgFAshA8A9ewM8/Efz8I8b5Zxae8e+flpDv/GPaLz73nX+QPP9k+vuPuuefnc8/jJ9/uh/o6f6PflzAnz+G4z9//AMWYPwAHbpE7gAAAABJRU5ErkJggg==&quot;&gt;\r\n    &lt;/a&gt;\r\n&lt;/div&gt;'),
(190, 'coinbase_status', '0'),
(191, 'coinbase_api_key', ''),
(192, 'coinbase_webhook_id', ''),
(193, 'coinpayments_status', '0'),
(194, 'coinpayments_public_coin', 'BTC'),
(195, 'coinpayments_public_key', ''),
(196, 'coinpayments_private_key', ''),
(197, 'coinpayments_merchant_id', ''),
(198, 'coinpayments_ipn_secrect', ''),
(199, 'payment_environment', '0'),
(200, 'email_payment_success', '0'),
(201, 'email_payment_renewal_reminders', '0'),
(202, 'payment_currency', 'INR'),
(203, 'paypal_one_time_status', '0'),
(204, 'paypal_recurring_status', '0'),
(205, 'paypal_client_id', ''),
(206, 'paypal_client_secret_key', ''),
(207, 'paypal_webhook_id', ''),
(208, 'stripe_one_time_status', '0'),
(209, 'stripe_recurring_status', '0'),
(210, 'stripe_publishable_key', ''),
(211, 'stripe_secret_key', ''),
(212, 'stripe_webhook_id', ''),
(213, 'admin_api_key', '67a576fc-e0fd-4299-848b-45e8a50a50e1'),
(214, 'site_icon_color', '#005eeb'),
(215, 'activation_email_status', '1'),
(216, 'welcome_email_status', '1'),
(217, 'accept_change_email', '1'),
(218, 'accept_change_username', '1'),
(219, 'signup_phone_number', '0'),
(220, 'google_recaptcha_site_key', '6LeNOR8sAAAAAOkwJeON0StNeoyMGrMHUpaCIf6A'),
(221, 'google_recaptcha_secret_key', '6LeNOR8sAAAAAOnGjxMyF84iChh3eEUOmDddJNzm'),
(222, 'facebook_login_app_id', ''),
(223, 'facebook_login_app_secret', ''),
(224, 'facebook_login_app_version', 'v16.0'),
(225, 'google_login_client_id', '499745273444-2222cpq7mrpndf0jaksctnub5u3vt1s8.apps.googleusercontent.com'),
(226, 'google_login_client_secret', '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'),
(227, 'twitter_login_client_id', ''),
(228, 'twitter_login_client_secret', ''),
(229, 'fm_medias_per_page', '36'),
(230, 'fm_allow_extensions', 'jpeg,gif,png,jpg,mp4,csv,mp3,ogg,pdf,xls,xlsx,doc,docx,zip, webp, svg'),
(231, 'fm_allow_upload_via_url', '1'),
(232, 'fm_adobe_status', '0'),
(233, 'fm_adobe_client_id', ''),
(234, 'fm_google_drive_status', '0'),
(235, 'fm_google_api_key', ''),
(236, 'fm_google_client_id', ''),
(237, 'fm_google_dropbox_status', '0'),
(238, 'fm_dropbox_api_key', ''),
(239, 'fm_google_onedrive_status', '0'),
(240, 'fm_onedrive_api_key', ''),
(241, 'beamer_product_id', ''),
(242, 'poupup_nofification_id_backend', ''),
(243, 'poupup_nofification_repeat_backend', '2400'),
(244, 'poupup_nofification_backend', ''),
(245, 'poupup_nofification_frontend_status', '0'),
(246, 'poupup_nofification_id_frontend', ''),
(247, 'poupup_nofification_repeat_frontend', '2400'),
(248, 'poupup_nofification_frontend', ''),
(249, 'openai_status', '1'),
(250, 'openai_api_key', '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'),
(251, 'openai_default_model', 'text-davinci-003'),
(252, 'openai_default_dalle_model', 'dall-e-2'),
(253, 'openai_default_language', 'en-GB'),
(254, 'openai_default_tone_of_voice', 'Formal'),
(255, 'openai_default_creativity', '0.25'),
(256, 'openai_default_max_input_lenght', '1000'),
(257, 'openai_default_max_output_lenght', '50'),
(258, 'http_to_https_status', '0'),
(259, 'terms_of_use', ''),
(260, 'privacy_policy', ''),
(261, 'website_logo_light', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(262, 'website_logo_black', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(263, 'shortlink_bitly_client_id', 'cce9d0bad05a436e15eb12257b151be622e5a465'),
(264, 'shortlink_bitly_client_secret', '65b6c341a794f6373770b830c9e17a4678c359e4'),
(265, 'whatsapp_server_url', 'https://api.wagrow.cloud/'),
(266, 'razorpay_status', '1'),
(267, 'razorpay_api', ''),
(268, 'razorpay_secret', ''),
(269, 'razorpay_api_test', 'rzp_test_rckDZYTgCYv9Ys'),
(270, 'razorpay_secret_test', 'iYXw94Q0KFsfq2x7RPXDWd8v'),
(271, 'robokassa_status', '1'),
(272, 'robokassa_login_id', 'leadbot'),
(273, 'robokassa_password', 'knC8vy5zg4d1RYSw0KYa'),
(274, 'robokassa_password2', 'tOwF9b70X7gAFgabAj8b'),
(275, 'midtrans_status', '1'),
(276, 'midtrans_server_key', 'SB-Mid-server-DXjyDCxQOOwUoCzpkq8v9jqL'),
(277, 'whatsapp_server_evo', 'https://evoapi.iaclicks.com/'),
(278, 'whatsapp_evo_api', 'd44d2a5e-3f22-456e-b87e-243c89c99e95'),
(279, 'wa_paircode', '0'),
(280, 'mercadopago_one_time_status', '0'),
(281, 'mercadopago_public_token', ''),
(282, 'mercadopago_access_token', ''),
(283, 'creditCard_status', '1'),
(284, 'creditCard_maxInstallments', '1'),
(285, 'debitCard_status', '1'),
(286, 'ticket_status', '1'),
(287, 'bankTransfer_status', '1'),
(288, 'mail_template', 'Dora'),
(289, 'sender_protocol', '2'),
(290, 'sender_email', 'info@mail.mqtechguru.com'),
(291, 'sender_name', 'WAZMOD'),
(292, 'sender_test', 'Ramju9602@gmail.com'),
(293, 'activation_email_subject', 'Hello, {fullname}! Activate your account!'),
(294, 'activation_email_content', '&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;Welcome to MQ TECH GURU,&lt;span class=&quot;mce-nbsp-wrap&quot; contenteditable=&quot;false&quot;&gt;&amp;nbsp;&lt;/span&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;&lt;!-- pagebreak --&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Thank you for Registering on WappBuzz! We are happy to have you as a member of the community.&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;All you need to do is activate your account by clicking the link below:&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;{activation_link}&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;&lt;!-- pagebreak --&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Thank you for your trust and we are here for you if you need anything.&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Best regards,&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Team &lt;strong&gt;MQ TECH GURU&lt;/strong&gt;&amp;nbsp;&lt;span style=&quot;font-family: &#039;Segoe UI Emoji&#039;,sans-serif; mso-bidi-font-family: &#039;Segoe UI Emoji&#039;;&quot;&gt;😊&lt;/span&gt;&lt;/p&gt;'),
(295, 'welcome_email_subject', 'Hi {fullname}! Start Using Our Service!'),
(296, 'welcome_email_content', '&lt;p&gt;&lt;strong&gt;Congratulations 😍&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p&gt;&lt;strong&gt;&lt;!-- pagebreak --&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p&gt;You Have Successfully Signed Up for Our Service, you are on Free Trial for the Next 3 Days Starting today!.&lt;/p&gt;\r\n&lt;p&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p&gt;Click here : &lt;a href=&quot;https://wazmod.mqtechguru.com/login&quot; target=&quot;_blank&quot; rel=&quot;noopener&quot;&gt;https://wazmod.mqtechguru.com/login&lt;/a&gt; and start using the application now.&lt;/p&gt;\r\n&lt;p&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p&gt;Best Regards,&lt;/p&gt;\r\n&lt;p&gt;Team MQ TECH GURU 😊&lt;/p&gt;'),
(297, 'forgot_password_email_subject', 'Hi {fullname}! 🔒🔑 Password Reset!'),
(298, 'email_forgot_password_content', '&lt;p class=&quot;MsoNormal&quot;&gt;Hi, &lt;strong&gt;{fullname}!&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;&lt;!-- pagebreak --&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Someone (probably you) has requested a new password for your account.&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;No changes have been made to your account yet.&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;You can reset your password by clicking this link:&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;{recovery_password_link}.&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;&lt;!-- pagebreak --&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;If you did not request a password reset, no further action is required.&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;Best Regards&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;Team MQ TECH GURU!&amp;nbsp;&lt;span style=&quot;font-family: &#039;Segoe UI Emoji&#039;,sans-serif; mso-bidi-font-family: &#039;Segoe UI Emoji&#039;;&quot;&gt;🌟&lt;/span&gt;&lt;/strong&gt;&lt;/p&gt;'),
(299, 'renewal_reminders_email_subject', 'Hi {fullname}, Here&#039;s a reminder that your subscription is expiring soon...'),
(300, 'renewal_reminders_email_content', '&lt;p class=&quot;MsoNormal&quot;&gt;Dear &lt;strong&gt;{fullname},&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;&lt;!-- pagebreak --&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Your subscription with your current package will expire in&amp;nbsp;&lt;strong&gt;{days_left} days&lt;/strong&gt;.&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;We hope you enjoy renewing your subscription and continue being part of our community. It&#039;s very simple - just click here to renew: &lt;em&gt;{pricing_page}&lt;/em&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Thank you and Warm Regards from the &lt;strong&gt;MQ TECH GURU&lt;/strong&gt;&lt;strong&gt;!&lt;/strong&gt; team &lt;span style=&quot;font-family: &#039;Segoe UI Emoji&#039;,sans-serif; mso-bidi-font-family: &#039;Segoe UI Emoji&#039;;&quot;&gt;🌟&lt;/span&gt;&lt;/p&gt;'),
(301, 'payment_success_email_subject', 'Hi {fullname}, Thank you for your payment.'),
(302, 'payment_success_email_content', '&lt;p class=&quot;MsoNormal&quot;&gt;Hi &lt;strong&gt;{fullname},&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;&lt;!-- pagebreak --&gt;&lt;/strong&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;You have just successfully completed payment on our service.&amp;nbsp;&lt;span style=&quot;font-family: &#039;Segoe UI Emoji&#039;,sans-serif; mso-bidi-font-family: &#039;Segoe UI Emoji&#039;;&quot;&gt;🎉&lt;/span&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;span style=&quot;font-family: &#039;Segoe UI Emoji&#039;,sans-serif; mso-bidi-font-family: &#039;Segoe UI Emoji&#039;;&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/span&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Thank you for being awesome, we hope you enjoy your package.&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;!-- pagebreak --&gt;&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;Thanks and Kind regards!&lt;/p&gt;\r\n&lt;p class=&quot;MsoNormal&quot;&gt;&lt;strong&gt;Team MQ TECH GURU!!&lt;/strong&gt;&lt;/p&gt;'),
(303, 'fm_storage_server', 'direct'),
(304, 'fm_aws_region', ''),
(305, 'fm_aws_access_key', ''),
(306, 'fm_aws_secret_access_key', ''),
(307, 'fm_aws_bucket_name', ''),
(308, 'fm_contabo_region', ''),
(309, 'fm_contabo_access_key', ''),
(310, 'fm_contabo_secret_access_key', ''),
(311, 'fm_contabo_bucket_name', ''),
(312, 'fm_contabo_public_url', ''),
(313, 'fm_unsplash_status', '0'),
(314, 'fm_unsplash_app_id', ''),
(315, 'fm_unsplash_access_key', ''),
(316, 'fm_unsplash_secret_key', ''),
(317, 'fm_pexels_status', '0'),
(318, 'fm_pexels_api_key', ''),
(319, 'fm_pixabay_status', '0'),
(320, 'fm_pixabay_api_key', ''),
(321, 'accept_change_whatsapp', '1'),
(322, 'otp_id_instacia', '697DECDB63539'),
(323, 'otp_id_token', '692fbc0826bbd'),
(324, 'recovery_password_success', ''),
(325, 'push_subject', 'info@mail.mqtechguru.com'),
(326, 'push_min_sub_ab', '100'),
(327, 'push_opt_theme', 'box'),
(328, 'push_opt_trigger', 'on_landing'),
(329, 'push_opt_on_scroll', '20'),
(330, 'push_opt_on_inactivity', '7'),
(331, 'push_opt_on_pageviews', '3'),
(332, 'push_opt_opacity', '0'),
(333, 'push_opt_bg', '#fff'),
(334, 'push_opt_delay', '3'),
(335, 'push_opt_position', 'top'),
(336, 'push_opt_allow_btn_bg', '#00b0ff'),
(337, 'push_opt_allow_btn_text', '#fff'),
(338, 'push_opt_deny_btn_bg', '#f3f3f3'),
(339, 'push_opt_deny_btn_text', '#717171'),
(340, 'push_opt_title', 'Get our Latest News and Updates'),
(341, 'push_opt_desc', 'Click on Allow to get notifications'),
(342, 'push_public_key', 'BIPkd7e_A20_v33Sdqc615EtIZoRFkM9oMtliLl2VP9lXUim3a0mXcYfl3cKjaxUD2I1WT6PIm8wrGG-ZmiQBqE'),
(343, 'push_private_key', '9sdpo1_v6iacpmdysx7Ca7SuOrq7hT7kuXwBwhBmUEc'),
(344, 'push_website_icon', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(345, 'push_website_badge_icon', ''),
(346, 'push_time_post', '1'),
(347, 'push_try_times', '1'),
(348, 'push_notification_expiry', '24'),
(349, 'push_welcome_status', '0'),
(350, 'push_welcome_large_image', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(351, 'push_welcome_text', 'Welcome'),
(352, 'push_welcome_message', 'Thanks for subscribing to us!'),
(353, 'push_widget_status', '0'),
(354, 'push_widget_icon', ''),
(360, 'badge', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(355, 'push_widget_bg', '#0055ff'),
(356, 'push_widget_position', 'right'),
(357, 'push_widget_left', '15'),
(358, 'push_widget_right', '15'),
(359, 'push_widget_bottom', '15'),
(361, 'push_opt_banner', ''),
(362, 'widget_icon', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(363, 'waziper_api_url', 'https://apiwazmod.mqtechguru.com/'),
(364, 'otp_status', '1'),
(365, 'otp_message_template', 'Your OTP to Validate Account is {otp}.\r\nPlease Don&#039;t share otp.'),
(366, 'whatsapp_livechat_status', '0'),
(367, 'website_copyright', '© 2025-26 &lt;a href=&quot;https://mqtechguru.com&quot;&gt;MQ TECH GURU&lt;/a&gt; All Rights Reserved'),
(368, 'app_version', '6.0.5');

-- --------------------------------------------------------

--
-- Table structure for table `sp_payment_history`
--

CREATE TABLE `sp_payment_history` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `uid` int(11) DEFAULT NULL,
  `plan` int(11) DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `by` int(1) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_payment_subscriptions`
--

CREATE TABLE `sp_payment_subscriptions` (
  `id` int(11) NOT NULL,
  `ids` text DEFAULT NULL,
  `uid` int(11) DEFAULT NULL,
  `plan` int(11) DEFAULT NULL,
  `by` int(1) DEFAULT NULL,
  `type` text DEFAULT NULL,
  `subscription_id` text DEFAULT NULL,
  `customer_id` text DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_plans`
--

CREATE TABLE `sp_plans` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `price_monthly` float DEFAULT NULL,
  `price_annually` float DEFAULT NULL,
  `plan_type` int(1) DEFAULT NULL,
  `number_accounts` int(11) DEFAULT NULL,
  `trial_day` float DEFAULT NULL,
  `featured` int(11) DEFAULT NULL,
  `position` int(11) DEFAULT NULL,
  `permissions` mediumtext DEFAULT NULL,
  `data` mediumtext DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_plans`
--

INSERT INTO `sp_plans` (`id`, `ids`, `name`, `description`, `type`, `price_monthly`, `price_annually`, `plan_type`, `number_accounts`, `trial_day`, `featured`, `position`, `permissions`, `data`, `status`) VALUES
(1, 'de39a2bd850', 'Free Trial', 'Try For Free', 1, 0, 0, 1, 1, 2, 0, 0, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL, 1),
(2, 'de39a2bd851', 'Basic', 'begin your Journey', 2, 499, 449, 2, 5, 0, 0, 5, '{\"push\":\"1\",\"push_total_websites\":\"3\",\"push_total_subscribers\":\"100\",\"push_widget\":\"1\",\"push_welcome\":\"1\",\"push_segmentation_manual\":\"1\",\"push_segmentation_audience_creator\":\"1\",\"push_opt_in_box\":\"1\",\"push_integrate\":\"1\",\"push_composer\":\"1\",\"push_campaign\":\"1\",\"push_analytics_subscribers\":\"1\",\"push_analytics_subscriber_info\":\"1\",\"push_analytics_sent_notification\":\"1\",\"push_analytics_geo_location\":\"1\",\"push_analytics_browser_device\":\"1\",\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_evo_profile\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"50\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"10\",\"whatsapp_bulk_max_phone_numbers\":\"5000\",\"whatsapp_message_per_month\":\"50000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"1000\",\"plan_type\":2,\"number_accounts\":\"5\"}', NULL, 1),
(3, 'de39a2bd852', 'Standard', 'Elevating Your Experience', 2, 799, 749, 2, 10, 0, 0, 10, '{\"push\":\"1\",\"push_total_websites\":\"5\",\"push_total_subscribers\":\"100\",\"push_widget\":\"1\",\"push_welcome\":\"1\",\"push_segmentation_manual\":\"1\",\"push_segmentation_audience_creator\":\"1\",\"push_opt_in_box\":\"1\",\"push_integrate\":\"1\",\"push_composer\":\"1\",\"push_campaign\":\"1\",\"push_analytics_subscribers\":\"1\",\"push_analytics_subscriber_info\":\"1\",\"push_analytics_sent_notification\":\"1\",\"push_analytics_geo_location\":\"1\",\"push_analytics_browser_device\":\"1\",\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"100\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"10\",\"whatsapp_bulk_max_phone_numbers\":\"10000\",\"whatsapp_message_per_month\":\"50000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"1000\",\"plan_type\":2,\"number_accounts\":\"10\"}', NULL, 1),
(4, 'de39a2bd853', 'Premium', 'Scale is a place for few', 2, 999, 949, 2, 10, 0, 0, 15, '{\"push_total_websites\":\"10\",\"push_total_subscribers\":\"100\",\"push_widget\":\"1\",\"push_welcome\":\"1\",\"push_segmentation_manual\":\"1\",\"push_segmentation_audience_creator\":\"1\",\"push_opt_in_box\":\"1\",\"push_integrate\":\"1\",\"push_composer\":\"1\",\"push_campaign\":\"1\",\"push_analytics_subscribers\":\"1\",\"push_analytics_subscriber_info\":\"1\",\"push_analytics_sent_notification\":\"1\",\"push_analytics_geo_location\":\"1\",\"push_analytics_browser_device\":\"1\",\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"101\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"9999999\",\"whatsapp_bulk_max_contact_group\":\"10000\",\"whatsapp_bulk_max_phone_numbers\":\"4899998\",\"whatsapp_message_per_month\":\"1000000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"whatsapp_livechat\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"50000\",\"plan_type\":2,\"number_accounts\":\"10\"}', NULL, 1),
(33, '69307bd45eeda', 'Unlimited Plan', 'Unlimited Plan ', 2, 2699, 26990, 1, 11, 0, 1, 4, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_evo_profile\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"3\",\"whatsapp_chatbot_item_limit\":\"20\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"20\",\"whatsapp_bulk_max_phone_numbers\":\"1001\",\"whatsapp_message_per_month\":\"9000000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"16\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"10\",\"plan_type\":1,\"number_accounts\":\"11\"}', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sp_platform`
--

CREATE TABLE `sp_platform` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `platform_id` int(11) DEFAULT NULL,
  `icon` varchar(250) DEFAULT NULL,
  `color` varchar(250) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `default_page` varchar(255) NOT NULL,
  `is_default` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_platform`
--

INSERT INTO `sp_platform` (`id`, `ids`, `platform_id`, `icon`, `color`, `name`, `default_page`, `is_default`, `status`) VALUES
(1, '66f41be1c4bcc', 1, 'fad fa-paper-plane', '#ff0e0e', 'Social Media Management', 'dashboard', 1, 1),
(2, '67083de570f2e', 3, 'fad fa-bell-on', '#0089cf', 'Web Push Notification', 'push', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `sp_posts`
--

CREATE TABLE `sp_posts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `account_id` int(11) DEFAULT NULL,
  `social_network` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `function` varchar(50) NOT NULL,
  `api_type` int(1) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `time_post` int(11) DEFAULT NULL,
  `delay` int(11) DEFAULT NULL,
  `repost_frequency` int(11) DEFAULT NULL,
  `repost_until` int(11) DEFAULT NULL,
  `result` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_proxies`
--

CREATE TABLE `sp_proxies` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT 0,
  `is_system` int(11) DEFAULT NULL,
  `proxy` varchar(255) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `limit` float DEFAULT NULL,
  `plans` varchar(255) DEFAULT NULL,
  `active` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_purchases`
--

CREATE TABLE `sp_purchases` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `item_id` varchar(32) DEFAULT NULL,
  `is_main` int(11) DEFAULT NULL,
  `purchase_code` varchar(64) DEFAULT NULL,
  `version` varchar(20) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_rss`
--

CREATE TABLE `sp_rss` (
  `id` int(11) NOT NULL,
  `ids` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `name` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `url` text DEFAULT NULL,
  `data` text DEFAULT NULL,
  `next_action` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` datetime DEFAULT NULL,
  `created` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_rss_accounts`
--

CREATE TABLE `sp_rss_accounts` (
  `id` int(11) NOT NULL,
  `ids` text DEFAULT NULL,
  `rss_id` int(11) DEFAULT NULL,
  `account_id` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_rss_posts`
--

CREATE TABLE `sp_rss_posts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` text DEFAULT NULL,
  `rss_id` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `account_id` int(11) DEFAULT NULL,
  `social_network` text DEFAULT NULL,
  `category` text DEFAULT NULL,
  `function` varchar(50) DEFAULT NULL,
  `api_type` int(1) DEFAULT NULL,
  `type` text DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `time_post` int(11) DEFAULT NULL,
  `delay` int(11) DEFAULT NULL,
  `repost_frequency` int(11) DEFAULT NULL,
  `repost_until` int(11) DEFAULT NULL,
  `result` text DEFAULT NULL,
  `link` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_smtp`
--

CREATE TABLE `sp_smtp` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `server` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `port` int(11) DEFAULT NULL,
  `encryption` varchar(32) DEFAULT NULL,
  `status` int(1) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_smtp`
--

INSERT INTO `sp_smtp` (`id`, `ids`, `server`, `username`, `password`, `port`, `encryption`, `status`) VALUES
(1, '692f26f295252', 'mail.mqtechguru.com', 'info@mail.mqtechguru.com', 'Ramju786@', 587, 'NONE', 1);

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_audience_filter`
--

CREATE TABLE `sp_stackpush_audience_filter` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `domain_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `data` text DEFAULT NULL,
  `query` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_campaigns`
--

CREATE TABLE `sp_stackpush_campaigns` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `domain_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `desc` varchar(500) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_domains`
--

CREATE TABLE `sp_stackpush_domains` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `domain` text DEFAULT NULL,
  `icon` text DEFAULT NULL,
  `badge` varchar(255) DEFAULT NULL,
  `sw_file` varchar(255) DEFAULT NULL,
  `integrate_file` varchar(255) DEFAULT NULL,
  `utm_source` varchar(500) DEFAULT NULL,
  `utm_medium` varchar(500) DEFAULT NULL,
  `utm_name` varchar(500) DEFAULT NULL,
  `remove_brand` int(11) DEFAULT NULL,
  `safari_website_push_id` varchar(250) DEFAULT NULL,
  `safari_p12_certificate` varchar(500) DEFAULT NULL,
  `safari_website_name` varchar(250) DEFAULT NULL,
  `safari_allow_subdomains` varchar(500) DEFAULT NULL,
  `safari_website_icon` varchar(500) DEFAULT NULL,
  `ios_status` int(1) DEFAULT 0,
  `ios_icon` varchar(500) DEFAULT NULL,
  `ios_short_name` varchar(12) DEFAULT NULL,
  `ios_name` varchar(45) DEFAULT NULL,
  `ios_start_url` varchar(250) DEFAULT NULL,
  `ios_bg_color` varchar(50) DEFAULT NULL,
  `ios_theme_color` varchar(50) DEFAULT NULL,
  `ios_popup_bg_color` varchar(50) DEFAULT NULL,
  `ios_popup_text_color` varchar(50) DEFAULT NULL,
  `ios_popup_text` varchar(500) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_logs`
--

CREATE TABLE `sp_stackpush_logs` (
  `id` int(11) NOT NULL,
  `type` varchar(30) NOT NULL,
  `team_id` int(11) DEFAULT NULL,
  `subscriber_id` int(11) DEFAULT NULL,
  `post_id` int(11) DEFAULT NULL,
  `result` varchar(500) DEFAULT NULL,
  `expiry` int(11) DEFAULT NULL,
  `try_times` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_map`
--

CREATE TABLE `sp_stackpush_map` (
  `id` int(11) NOT NULL,
  `post_id` int(11) DEFAULT NULL,
  `subscriber_id` int(11) DEFAULT NULL,
  `number_sent` int(11) DEFAULT NULL,
  `number_delivered` int(11) DEFAULT NULL,
  `number_action` int(11) DEFAULT NULL,
  `number_box` int(11) DEFAULT NULL,
  `number_btn_left` int(11) DEFAULT NULL,
  `number_btn_right` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_notification_title_bar`
--

CREATE TABLE `sp_stackpush_notification_title_bar` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `animation` text DEFAULT NULL,
  `speed` int(11) DEFAULT NULL,
  `delay` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` datetime DEFAULT NULL,
  `created` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_options`
--

CREATE TABLE `sp_stackpush_options` (
  `id` int(11) NOT NULL,
  `domain_id` int(11) DEFAULT NULL,
  `name` longtext NOT NULL,
  `value` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_stackpush_options`
--

INSERT INTO `sp_stackpush_options` (`id`, `domain_id`, `name`, `value`) VALUES
(1, 2, 'widget_status', '1'),
(2, 2, 'widget_bottom', '15'),
(3, 2, 'widget_right', '15'),
(4, 2, 'widget_left', '15'),
(5, 2, 'widget_bg', '#0055ff'),
(6, 2, 'widget_icon', ''),
(7, 2, 'widget_position', 'right'),
(8, 7, 'opt_theme', 'box'),
(9, 7, 'opt_trigger', 'on_landing'),
(10, 7, 'opt_on_scroll', '20'),
(11, 7, 'opt_on_inactivity', '7'),
(12, 7, 'opt_on_pageviews', '3'),
(13, 7, 'opt_opacity', '0'),
(14, 7, 'opt_bg', '#fff'),
(15, 7, 'opt_delay', '3'),
(16, 7, 'opt_position', 'top'),
(17, 7, 'opt_allow_btn_bg', '#00b0ff'),
(18, 7, 'opt_allow_btn_text', '#fff'),
(19, 7, 'opt_deny_btn_bg', '#f3f3f3'),
(20, 7, 'opt_deny_btn_text', '#717171'),
(21, 7, 'opt_title', 'Get our Latest News and Updates'),
(22, 7, 'opt_desc', 'Click on Allow to get notifications'),
(23, 7, 'opt_banner', ''),
(24, 8, 'opt_theme', 'box'),
(25, 8, 'opt_trigger', 'on_landing'),
(26, 8, 'opt_on_scroll', '20'),
(27, 8, 'opt_on_inactivity', '7'),
(28, 8, 'opt_on_pageviews', '3'),
(29, 8, 'opt_opacity', '0'),
(30, 8, 'opt_bg', '#fff'),
(31, 8, 'opt_delay', '3'),
(32, 8, 'opt_position', 'top'),
(33, 8, 'opt_allow_btn_bg', '#00b0ff'),
(34, 8, 'opt_allow_btn_text', '#fff'),
(35, 8, 'opt_deny_btn_bg', '#f3f3f3'),
(36, 8, 'opt_deny_btn_text', '#717171'),
(37, 8, 'opt_title', 'Get our Latest News and Updates'),
(38, 8, 'opt_desc', 'Click on Allow to get notifications'),
(39, 8, 'opt_banner', ''),
(40, 8, 'widget_status', '0'),
(41, 8, 'widget_bottom', '15'),
(42, 8, 'widget_right', '15'),
(43, 8, 'widget_left', '15'),
(44, 8, 'widget_bg', '#0055ff'),
(45, 8, 'widget_icon', 'https://wazmod.mqtechguru.com/writable/uploads/1764701203_ae6f00a4951ee7867494.png'),
(46, 8, 'widget_position', 'right');

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_schedules`
--

CREATE TABLE `sp_stackpush_schedules` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` text DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `action_type` varchar(255) DEFAULT NULL,
  `pid` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `domain_id` int(11) DEFAULT NULL,
  `campaign_id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `message` varchar(500) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `utm` varchar(500) DEFAULT NULL,
  `utm_status` int(11) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `large_image` varchar(255) DEFAULT NULL,
  `large_image_status` int(11) DEFAULT NULL,
  `actions` varchar(1024) DEFAULT NULL,
  `expiry` int(11) DEFAULT NULL,
  `expiry_by` varchar(10) DEFAULT NULL,
  `expiry_status` int(11) DEFAULT NULL,
  `auto_hide` int(11) DEFAULT NULL,
  `audience_status` int(11) DEFAULT NULL,
  `audience_id` int(11) DEFAULT NULL,
  `segment_id` int(11) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `device` varchar(100) DEFAULT NULL,
  `os` varchar(50) DEFAULT NULL,
  `browser` varchar(50) DEFAULT NULL,
  `start_time` int(11) DEFAULT NULL,
  `time_post` int(11) DEFAULT NULL,
  `delay` varchar(255) DEFAULT NULL,
  `number_sent` int(11) DEFAULT NULL,
  `number_delivered` int(11) DEFAULT NULL,
  `number_action` int(11) DEFAULT NULL,
  `number_box` int(11) DEFAULT NULL,
  `number_btn_left` int(11) DEFAULT NULL,
  `number_btn_right` int(11) DEFAULT NULL,
  `custom_field1` varchar(255) DEFAULT NULL,
  `custom_field2` varchar(255) DEFAULT NULL,
  `custom_field3` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_segmentation`
--

CREATE TABLE `sp_stackpush_segmentation` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `domain_id` int(11) DEFAULT NULL,
  `name` varchar(250) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_segmentation_map`
--

CREATE TABLE `sp_stackpush_segmentation_map` (
  `id` int(11) NOT NULL,
  `segment_id` int(11) DEFAULT NULL,
  `subscriber_id` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_stackpush_subscriber`
--

CREATE TABLE `sp_stackpush_subscriber` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `domain_id` int(11) DEFAULT NULL,
  `token` text DEFAULT NULL,
  `sub_id` varchar(500) DEFAULT NULL,
  `timezone` varchar(50) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `device` varchar(50) DEFAULT NULL,
  `os` varchar(50) DEFAULT NULL,
  `browser` varchar(50) DEFAULT NULL,
  `resolution` varchar(50) DEFAULT NULL,
  `location` varchar(150) DEFAULT NULL,
  `language` varchar(50) DEFAULT NULL,
  `subscription_url` text DEFAULT NULL,
  `last_visited_url` varchar(250) DEFAULT NULL,
  `number_sent` int(11) DEFAULT NULL,
  `number_delivered` int(11) DEFAULT NULL,
  `number_action` int(11) DEFAULT NULL,
  `number_box` int(11) DEFAULT NULL,
  `number_btn_left` int(11) DEFAULT NULL,
  `number_btn_right` int(11) DEFAULT NULL,
  `total_visits` int(11) DEFAULT NULL,
  `first_visit` int(11) DEFAULT NULL,
  `last_visit` int(11) DEFAULT NULL,
  `welcome_drip_joined` int(1) DEFAULT 0,
  `next_welcome_drip_time` int(11) DEFAULT NULL,
  `next_welcome_drip_id` int(11) DEFAULT NULL,
  `welcome_drip_status` int(11) DEFAULT NULL,
  `attributes` text DEFAULT NULL,
  `status` int(1) DEFAULT 1,
  `unsubscribe_date` int(11) DEFAULT NULL,
  `updated` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_team`
--

CREATE TABLE `sp_team` (
  `id` int(11) NOT NULL,
  `ids` mediumtext DEFAULT NULL,
  `owner` int(11) DEFAULT NULL,
  `pid` int(11) DEFAULT NULL,
  `permissions` longtext DEFAULT NULL,
  `data` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_team`
--

INSERT INTO `sp_team` (`id`, `ids`, `owner`, `pid`, `permissions`, `data`) VALUES
(26, '697e128e058d4', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(2, '692fbc0826bbd', 1, 4, '{\"push_total_websites\":\"10\",\"push_total_subscribers\":\"100\",\"push_widget\":\"1\",\"push_welcome\":\"1\",\"push_segmentation_manual\":\"1\",\"push_segmentation_audience_creator\":\"1\",\"push_opt_in_box\":\"1\",\"push_integrate\":\"1\",\"push_composer\":\"1\",\"push_campaign\":\"1\",\"push_analytics_subscribers\":\"1\",\"push_analytics_subscriber_info\":\"1\",\"push_analytics_sent_notification\":\"1\",\"push_analytics_geo_location\":\"1\",\"push_analytics_browser_device\":\"1\",\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"101\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"9999999\",\"whatsapp_bulk_max_contact_group\":\"10000\",\"whatsapp_bulk_max_phone_numbers\":\"4899998\",\"whatsapp_message_per_month\":\"1000000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"whatsapp_livechat\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"50000\",\"plan_type\":2,\"number_accounts\":\"10\"}', '{\"shortlink_status\":0}'),
(24, '697e127241651', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(25, '697e128d5b9e8', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(23, '697e1271922d3', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(22, '697e127090140', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(21, '697e126fe0ff4', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(20, '697c56f8a1a53', 19, 33, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_evo_profile\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"3\",\"whatsapp_chatbot_item_limit\":\"20\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"20\",\"whatsapp_bulk_max_phone_numbers\":\"1001\",\"whatsapp_message_per_month\":\"9000000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"16\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"10\",\"plan_type\":1,\"number_accounts\":\"11\"}', '{\"shortlink_status\":0}'),
(19, '69653a4fd5741', 18, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(17, '696354f50db8a', 16, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(18, '6964971695575', 17, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(16, '69622f96ca7e6', 15, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(14, '695dcc628b96c', 13, 4, '{\"push_total_websites\":\"10\",\"push_total_subscribers\":\"100\",\"push_widget\":\"1\",\"push_welcome\":\"1\",\"push_segmentation_manual\":\"1\",\"push_segmentation_audience_creator\":\"1\",\"push_opt_in_box\":\"1\",\"push_integrate\":\"1\",\"push_composer\":\"1\",\"push_campaign\":\"1\",\"push_analytics_subscribers\":\"1\",\"push_analytics_subscriber_info\":\"1\",\"push_analytics_sent_notification\":\"1\",\"push_analytics_geo_location\":\"1\",\"push_analytics_browser_device\":\"1\",\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"101\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"9999999\",\"whatsapp_bulk_max_contact_group\":\"10000\",\"whatsapp_bulk_max_phone_numbers\":\"4899998\",\"whatsapp_message_per_month\":\"1000000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"whatsapp_livechat\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"50000\",\"plan_type\":2,\"number_accounts\":\"10\"}', '{\"shortlink_status\":0}'),
(13, '695b930a3461f', 12, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', '{\"shortlink_status\":0}'),
(15, '69620b3c4ee28', 14, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(27, '697e128e68d5f', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(28, '697e128e9b0a9', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(29, '697e12ba64c34', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(30, '697e12bae45d5', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(31, '697e12bb94ff1', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(32, '697e12bc249e7', 0, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(33, '697e16ef58dd3', 21, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(34, '697e16ef7c793', 22, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(35, '697e16ef9dc4e', 23, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', '{\"shortlink_status\":0}'),
(36, '697e16f00612b', 24, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(37, '697e23fb57392', 26, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(38, '697e23fb7cbb5', 27, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(39, '697e23fbdeb32', 28, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', '{\"shortlink_status\":0}'),
(40, '697e23fc70f55', 29, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(41, '697ec620a8e13', 31, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(42, '697ec620cbcfb', 32, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(43, '697ec620eb3d2', 33, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(44, '697ec6215adc6', 34, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(45, '697ecb76ec1ef', 36, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL);
INSERT INTO `sp_team` (`id`, `ids`, `owner`, `pid`, `permissions`, `data`) VALUES
(46, '697ecb779660e', 37, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(47, '697ecb783ffce', 38, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(48, '697ecbe664918', 39, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(49, '697ecbe68538d', 40, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(50, '697ecbe6a79f1', 41, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(51, '697ecbe6c7f18', 42, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(52, '697ed026459e1', 44, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(53, '697ed0266e280', 45, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(54, '697ed0268fe41', 46, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(55, '697ed026b2aad', 47, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(56, '697ed1d970485', 49, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(57, '697ed1d997503', 50, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(58, '697ed1d9b7a9b', 51, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(59, '697ed1d9d61e9', 52, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(60, '697edde433be5', 54, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(61, '697edde4dbb72', 55, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(62, '697edde588514', 56, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(63, '697eea2ada42b', 57, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(64, '697eea2adb9fe', 58, 33, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"criptografia_copy\":\"1\",\"whatsapp_evo_profile\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"3\",\"whatsapp_chatbot_item_limit\":\"20\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"20\",\"whatsapp_bulk_max_phone_numbers\":\"1001\",\"whatsapp_message_per_month\":\"9000000\",\"whatsapp_link_generator\":\"1\",\"whatsapp_data_capturer\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"16\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"shortlink\":\"1\",\"openai\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"10\",\"plan_type\":1,\"number_accounts\":\"11\"}', NULL),
(65, '697eea2adc02f', 59, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL),
(66, '697eea2adcc89', 60, 1, '{\"dashboard\":\"1\",\"whatsapp\":\"1\",\"whatsapp_profile\":\"1\",\"whatsapp_bulk\":\"1\",\"whatsapp_autoresponder\":\"1\",\"whatsapp_callresponder\":\"1\",\"whatsapp_history\":\"1\",\"whatsapp_chatbot\":\"1\",\"whatsapp_export_participants\":\"1\",\"whatsapp_contact\":\"1\",\"whatsapp_api\":\"1\",\"whatsapp_send_message\":\"1\",\"whatsapp_button_template\":\"1\",\"whatsapp_list_message_template\":\"1\",\"whatsapp_poll_template\":\"1\",\"whatsapp_send_media\":\"1\",\"whatsapp_autoresponser_delay\":\"1\",\"whatsapp_chatbot_item_limit\":\"10\",\"whatsapp_bulk_schedule_by_times\":\"1\",\"whatsapp_bulk_max_run\":\"10\",\"whatsapp_bulk_max_contact_group\":\"50\",\"whatsapp_bulk_max_phone_numbers\":\"40\",\"whatsapp_message_per_month\":\"100\",\"whatsapp_link_generator\":\"1\",\"whatsapp_api_data\":\"1\",\"blog_internal\":\"1\",\"account_manager\":\"1\",\"whatsapp_profiles\":\"1\",\"file_manager\":\"1\",\"file_manager_google_drive\":\"1\",\"file_manager_dropbox\":\"1\",\"file_manager_onedrive\":\"1\",\"file_manager_photo\":\"1\",\"file_manager_video\":\"1\",\"file_manager_other_type\":\"1\",\"file_manager_image_editor\":\"1\",\"max_storage_size\":\"100\",\"max_file_size\":\"10\",\"tools\":\"1\",\"group_manager\":\"1\",\"caption\":\"1\",\"openai_content\":\"1\",\"openai_image\":\"1\",\"openai_limit_tokens\":\"100\",\"plan_type\":1,\"number_accounts\":\"1\"}', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sp_team_member`
--

CREATE TABLE `sp_team_member` (
  `id` int(11) NOT NULL,
  `ids` mediumtext DEFAULT NULL,
  `uid` int(11) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `permissions` longtext DEFAULT NULL,
  `pending` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_tiktok_sessions`
--

CREATE TABLE `sp_tiktok_sessions` (
  `id` int(11) NOT NULL,
  `ids` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `instance_id` text DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `proxy` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_tinder_activities`
--

CREATE TABLE `sp_tinder_activities` (
  `id` int(11) NOT NULL,
  `ids` varchar(50) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `account_id` varchar(50) DEFAULT NULL,
  `data` text DEFAULT NULL,
  `next_action` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_tinder_activities_log`
--

CREATE TABLE `sp_tinder_activities_log` (
  `id` int(11) NOT NULL,
  `ids` varchar(50) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `pid` int(11) DEFAULT NULL,
  `action` varchar(50) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `user_id` varchar(100) DEFAULT NULL,
  `media_id` text DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_twitter_analytics`
--

CREATE TABLE `sp_twitter_analytics` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `account_id` varchar(32) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `next_action` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_twitter_analytics_stats`
--

CREATE TABLE `sp_twitter_analytics_stats` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `account_id` varchar(32) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `date` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_users`
--

CREATE TABLE `sp_users` (
  `id` int(11) NOT NULL,
  `ids` mediumtext DEFAULT NULL,
  `pid` text DEFAULT NULL,
  `is_admin` int(1) DEFAULT NULL,
  `role` int(11) DEFAULT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `plan` int(11) DEFAULT NULL,
  `expiration_date` int(11) DEFAULT NULL,
  `timezone` mediumtext DEFAULT NULL,
  `language` varchar(30) DEFAULT NULL,
  `login_type` mediumtext DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `data` mediumtext DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `last_login` int(11) DEFAULT NULL,
  `recovery_key` varchar(32) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_users`
--

INSERT INTO `sp_users` (`id`, `ids`, `pid`, `is_admin`, `role`, `fullname`, `username`, `email`, `whatsapp`, `password`, `plan`, `expiration_date`, `timezone`, `language`, `login_type`, `avatar`, `data`, `status`, `last_login`, `recovery_key`, `changed`, `created`) VALUES
(1, '692fbc0826bba', '110455462423388336764', 1, 0, 'AdminWAZ', 'AdminWAZ', 'info@mail.mqtechguru.com', '917357935653', 'e10adc3949ba59abbe56e057f20f883e', 4, 2080405800, 'Asia/Kolkata', NULL, 'google', 'avatar/692fbc080d5d6.jpg', '{\"is_subscription\":0,\"bill_owner\":\"\",\"bill_tax_number\":\"\",\"bill_address\":\"\"}', 2, 1769970762, NULL, 1764736596, 1764736008);

-- --------------------------------------------------------

--
-- Table structure for table `sp_user_roles`
--

CREATE TABLE `sp_user_roles` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `permissions` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_ai`
--

CREATE TABLE `sp_whatsapp_ai` (
  `id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `instance_id` text NOT NULL,
  `status` int(11) NOT NULL,
  `apikey` text DEFAULT NULL,
  `temperature` text DEFAULT NULL,
  `model` text DEFAULT NULL,
  `key_disable` text DEFAULT NULL,
  `key_enable` text DEFAULT NULL,
  `max_tokens` int(11) NOT NULL,
  `api_status` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_ar_responses`
--

CREATE TABLE `sp_whatsapp_ar_responses` (
  `id` int(11) NOT NULL,
  `whatsapp` varchar(255) NOT NULL,
  `instance_id` varchar(255) NOT NULL,
  `last_response` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_autoresponder`
--

CREATE TABLE `sp_whatsapp_autoresponder` (
  `id` int(11) NOT NULL,
  `ids` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `instance_id` text DEFAULT NULL,
  `type` int(1) DEFAULT NULL,
  `template` int(11) DEFAULT NULL,
  `caption` text DEFAULT NULL,
  `media` longtext DEFAULT NULL,
  `except` longtext DEFAULT NULL,
  `path` text DEFAULT NULL,
  `delay` int(11) DEFAULT NULL,
  `result` text DEFAULT NULL,
  `sent` int(11) DEFAULT NULL,
  `failed` int(11) DEFAULT NULL,
  `send_to` int(1) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_callresponder`
--

CREATE TABLE `sp_whatsapp_callresponder` (
  `id` int(11) NOT NULL,
  `ids` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `instance_id` text DEFAULT NULL,
  `type` int(1) DEFAULT NULL,
  `template` int(11) DEFAULT NULL,
  `caption` text DEFAULT NULL,
  `media` longtext DEFAULT NULL,
  `except` longtext DEFAULT NULL,
  `path` text DEFAULT NULL,
  `delay` int(11) DEFAULT NULL,
  `result` text DEFAULT NULL,
  `sent` int(11) DEFAULT NULL,
  `failed` int(11) DEFAULT NULL,
  `send_to` int(1) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL,
  `caption2` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_chatbot`
--

CREATE TABLE `sp_whatsapp_chatbot` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` text DEFAULT NULL,
  `name` text DEFAULT NULL,
  `keywords` text DEFAULT NULL,
  `instance_id` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `type_search` int(11) DEFAULT 1,
  `template` int(11) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `caption` text DEFAULT NULL,
  `media` text DEFAULT NULL,
  `except` text DEFAULT NULL,
  `run` int(1) DEFAULT 1,
  `sent` int(11) DEFAULT NULL,
  `failed` int(11) DEFAULT NULL,
  `send_to` int(1) DEFAULT NULL,
  `status` int(1) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL,
  `presenceTime` int(11) NOT NULL DEFAULT 0,
  `presenceType` int(11) NOT NULL DEFAULT 0,
  `nextBot` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `use_ai` int(11) DEFAULT NULL,
  `is_default` int(11) DEFAULT NULL,
  `save_data` int(11) NOT NULL DEFAULT 0,
  `inputname` text DEFAULT NULL,
  `api_config` longtext DEFAULT NULL,
  `api_url` text DEFAULT NULL,
  `get_api_data` int(11) NOT NULL DEFAULT 1,
  `send_as_voicenotes` int(11) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_whatsapp_chatbot`
--

INSERT INTO `sp_whatsapp_chatbot` (`id`, `ids`, `name`, `keywords`, `instance_id`, `team_id`, `type_search`, `template`, `type`, `caption`, `media`, `except`, `run`, `sent`, `failed`, `send_to`, `status`, `changed`, `created`, `presenceTime`, `presenceType`, `nextBot`, `description`, `use_ai`, `is_default`, `save_data`, `inputname`, `api_config`, `api_url`, `get_api_data`, `send_as_voicenotes`) VALUES
(23, '697fa230a2de5', 'I\'m Interested ', 'i\'m interested', '697F9F389EA21', 2, 1, 5, 4, '', NULL, NULL, 1, 2, 0, 2, 1, 1769972272, 1769972272, 3, 1, '', 'I\'m Interested', 0, 0, 1, '', '{\"method\":\"get\"}', '', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_contacts`
--

CREATE TABLE `sp_whatsapp_contacts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_whatsapp_contacts`
--

INSERT INTO `sp_whatsapp_contacts` (`id`, `ids`, `team_id`, `name`, `status`, `changed`, `created`) VALUES
(1, '697c5a0caa3a7', 20, 'Demo', 1, 1769757196, 1769757196);

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_funnels`
--

CREATE TABLE `sp_whatsapp_funnels` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL,
  `desc` text NOT NULL,
  `order` int(11) NOT NULL,
  `color` varchar(20) NOT NULL,
  `instance_id` text NOT NULL,
  `team_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_history`
--

CREATE TABLE `sp_whatsapp_history` (
  `id` int(11) NOT NULL,
  `instance_id` mediumtext DEFAULT NULL,
  `team_id` int(11) NOT NULL,
  `phone` mediumtext DEFAULT NULL,
  `type` mediumtext DEFAULT NULL,
  `message` mediumtext NOT NULL,
  `status` int(11) NOT NULL,
  `time_post` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sp_whatsapp_history`
--

INSERT INTO `sp_whatsapp_history` (`id`, `instance_id`, `team_id`, `phone`, `type`, `message`, `status`, `time_post`) VALUES
(277, '697F9F389EA21', 2, '919116146475', 'direct', 'this is testing MSG by  https://wagrow.cloud/', 1, 1769972134),
(278, '697F9F389EA21', 2, '919116146475', 'direct', 'TEMPLATE MESSAGE CONTENT', 1, 1769972153),
(279, '697F9F389EA21', 2, '919116146475', 'direct', 'TEMPLATE MESSAGE CONTENT', 1, 1769972158),
(280, '697F9F389EA21', 2, '919116146475', 'direct', 'TEMPLATE MESSAGE CONTENT', 1, 1769972163),
(281, '697F9F389EA21', 2, '919116146475', 'direct', 'TEMPLATE MESSAGE CONTENT', 1, 1769972167),
(282, '697F9F389EA21', 2, '280246767083586', 'chatbot', 'TEMPLATE MESSAGE CONTENT', 1, 1769972325),
(283, '697F9F389EA21', 2, '919116146475', 'direct', 'TEMPLATE MESSAGE CONTENT', 1, 1769972368),
(284, '697F9F389EA21', 2, '173933928181780', 'chatbot', 'TEMPLATE MESSAGE CONTENT', 1, 1769972401);

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_livechat`
--

CREATE TABLE `sp_whatsapp_livechat` (
  `id` varchar(50) NOT NULL,
  `instance_id` text NOT NULL,
  `pushName` text NOT NULL,
  `messageTimestamp` text DEFAULT NULL,
  `message_type` text DEFAULT NULL,
  `remoteJid` text DEFAULT NULL,
  `text` text NOT NULL,
  `imagePath` text DEFAULT NULL,
  `media` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_messages`
--

CREATE TABLE `sp_whatsapp_messages` (
  `id` varchar(50) NOT NULL,
  `instance_id` text NOT NULL,
  `remoteJid` text NOT NULL,
  `contactId` text DEFAULT NULL,
  `participant` text DEFAULT NULL,
  `ack` text DEFAULT NULL,
  `read` tinyint(1) NOT NULL DEFAULT 0,
  `fromMe` tinyint(1) NOT NULL DEFAULT 0,
  `body` text NOT NULL,
  `mediaUrl` text DEFAULT NULL,
  `mediaType` text NOT NULL,
  `isDeleted` tinyint(1) NOT NULL DEFAULT 0,
  `createdAt` int(11) NOT NULL,
  `updatedAt` int(11) NOT NULL,
  `dataJson` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_whatsapp_messages`
--

INSERT INTO `sp_whatsapp_messages` (`id`, `instance_id`, `remoteJid`, `contactId`, `participant`, `ack`, `read`, `fromMe`, `body`, `mediaUrl`, `mediaType`, `isDeleted`, `createdAt`, `updatedAt`, `dataJson`) VALUES
('3EB07A0B85A1CA576B0881', '697F9F389EA21', '173933928181780@s.whatsapp.net', NULL, '173933928181780@lid', '2', 1, 1, 'now check again', NULL, 'extendedTextMessage', 0, 1769972367, 1769972367, '{\"key\":{\"remoteJid\":\"173933928181780@lid\",\"fromMe\":true,\"id\":\"3EB07A0B85A1CA576B0881\"},\"messageTimestamp\":1769972366,\"pushName\":\"MQ Tech Guru YT\",\"broadcast\":false,\"status\":2,\"message\":{\"extendedTextMessage\":{\"text\":\"now check again\",\"contextInfo\":{\"expiration\":604800,\"ephemeralSettingTimestamp\":\"1762679420\",\"disappearingMode\":{\"initiator\":\"CHANGED_IN_CHAT\",\"trigger\":\"ACCOUNT_SETTING\",\"initiatedByMe\":true}},\"inviteLinkGroupTypeV2\":\"DEFAULT\"}},\"verifiedBizName\":\"MQ Tech Guru YT\"}'),
('A51ED2447FAA2FBFFB6CDE91C867D61A', '697F9F389EA21', '173933928181780@s.whatsapp.net', '282', '173933928181780@lid', '3', 0, 0, 'Suniye', NULL, 'extendedTextMessage', 0, 1769972427, 1769972427, '{\"key\":{\"remoteJid\":\"173933928181780@lid\",\"fromMe\":false,\"id\":\"A51ED2447FAA2FBFFB6CDE91C867D61A\",\"senderPn\":\"919116146475@s.whatsapp.net\"},\"messageTimestamp\":1769972426,\"pushName\":\"Suhail Tech\",\"broadcast\":false,\"message\":{\"extendedTextMessage\":{\"text\":\"Suniye\",\"previewType\":\"NONE\",\"contextInfo\":{\"expiration\":604800,\"ephemeralSettingTimestamp\":\"1762679420\",\"disappearingMode\":{\"initiator\":\"CHANGED_IN_CHAT\",\"trigger\":\"ACCOUNT_SETTING\",\"initiatedByMe\":false}},\"inviteLinkGroupTypeV2\":\"DEFAULT\"},\"messageContextInfo\":{\"deviceListMetadata\":{\"senderKeyHash\":\"U6tfG/r/8d6sTA==\",\"senderTimestamp\":\"1769957779\",\"recipientKeyHash\":\"oYWpUrk0tMnyuQ==\",\"recipientTimestamp\":\"1769972049\"},\"deviceListMetadataVersion\":2,\"messageSecret\":\"Zf/pgzt3n+iMhMr6Z8J8+V3qbjIxcqoiUfsn+yWaKiE=\"}},\"verifiedBizName\":\"Suhail Tech\"}'),
('A57D0D46C062B8077BA6937AD40F7EC7', '697F9F389EA21', '173933928181780@s.whatsapp.net', '282', '173933928181780@lid', '3', 0, 0, 'Sir', NULL, 'extendedTextMessage', 0, 1769972424, 1769972424, '{\"key\":{\"remoteJid\":\"173933928181780@lid\",\"fromMe\":false,\"id\":\"A57D0D46C062B8077BA6937AD40F7EC7\",\"senderPn\":\"919116146475@s.whatsapp.net\"},\"messageTimestamp\":1769972423,\"pushName\":\"Suhail Tech\",\"broadcast\":false,\"message\":{\"extendedTextMessage\":{\"text\":\"Sir\",\"previewType\":\"NONE\",\"contextInfo\":{\"expiration\":604800,\"ephemeralSettingTimestamp\":\"1762679420\",\"disappearingMode\":{\"initiator\":\"CHANGED_IN_CHAT\",\"trigger\":\"ACCOUNT_SETTING\",\"initiatedByMe\":false}},\"inviteLinkGroupTypeV2\":\"DEFAULT\"},\"messageContextInfo\":{\"deviceListMetadata\":{\"senderKeyHash\":\"U6tfG/r/8d6sTA==\",\"senderTimestamp\":\"1769957779\",\"recipientKeyHash\":\"oYWpUrk0tMnyuQ==\",\"recipientTimestamp\":\"1769972049\"},\"deviceListMetadataVersion\":2,\"messageSecret\":\"4UFWsNjop2xjpiwERikMlN+AdjMCYiHRxEukKTcjdTc=\"}},\"verifiedBizName\":\"Suhail Tech\"}'),
('A5AA59042EF6F5133664023525A41E8F', '697F9F389EA21', '280246767083586@s.whatsapp.net', '283', '280246767083586@lid', '3', 0, 0, 'hibot', NULL, 'conversation', 0, 1769972308, 1769972308, '{\"key\":{\"remoteJid\":\"280246767083586@lid\",\"fromMe\":false,\"id\":\"A5AA59042EF6F5133664023525A41E8F\",\"senderPn\":\"917688907953@s.whatsapp.net\"},\"messageTimestamp\":1769972307,\"pushName\":\"Mo. Mushtaq\",\"broadcast\":false,\"message\":{\"conversation\":\"hibot\",\"messageContextInfo\":{\"deviceListMetadata\":{\"senderKeyHash\":\"GG+h/VWTnR4ISg==\",\"senderTimestamp\":\"1769924335\",\"recipientKeyHash\":\"oYWpUrk0tMnyuQ==\",\"recipientTimestamp\":\"1769972049\"},\"deviceListMetadataVersion\":2,\"messageSecret\":\"xWYy2Bj/8POFMYt41y0hbleN3MwH7iATSE/cAWpBE5U=\"}},\"verifiedBizName\":\"Mo. Mushtaq\"}');

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_phone_numbers`
--

CREATE TABLE `sp_whatsapp_phone_numbers` (
  `id` int(11) NOT NULL,
  `ids` varchar(15) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `pid` int(11) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `params` text DEFAULT NULL,
  `is_valid` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_schedules`
--

CREATE TABLE `sp_whatsapp_schedules` (
  `id` int(11) UNSIGNED NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `accounts` text DEFAULT NULL,
  `next_account` int(11) DEFAULT NULL,
  `contact_id` int(11) DEFAULT NULL,
  `type` int(11) DEFAULT 1,
  `template` int(11) DEFAULT NULL,
  `time_post` int(11) DEFAULT NULL,
  `min_delay` int(11) DEFAULT NULL,
  `schedule_time` varchar(255) DEFAULT NULL,
  `timezone` varchar(100) DEFAULT NULL,
  `max_delay` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `caption` text DEFAULT NULL,
  `media` text DEFAULT NULL,
  `sent` int(11) DEFAULT 0,
  `failed` int(11) DEFAULT 0,
  `result` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `run` int(11) DEFAULT 0,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_sessions`
--

CREATE TABLE `sp_whatsapp_sessions` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `instance_id` varchar(255) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `creds` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_whatsapp_sessions`
--

INSERT INTO `sp_whatsapp_sessions` (`id`, `ids`, `team_id`, `instance_id`, `data`, `status`, `creds`) VALUES
(16, '697f9f389eac6', 2, '697F9F389EA21', '{\"id\":\"917357935653:43@s.whatsapp.net\",\"name\":\"MQ Tech Guru YT\",\"avatar\":\"https://pps.whatsapp.net/v/t61.24694-24/316996832_819735552419156_1972143147487910185_n.jpg?stp=dst-jpg_s96x96_tt6&ccb=11-4&oh=01_Q5Aa3gEluKvEqo1fDlW_je303dpGvrFCh9fcdHJsrcvOuwTP4A&oe=698CCCA4&_nc_sid=5e03e0&_nc_cat=108\"}', 1, '{\"noiseKey\":{\"private\":{\"type\":\"Buffer\",\"data\":[208,104,217,48,57,158,195,40,194,83,245,41,101,45,3,162,229,1,63,83,81,115,108,174,3,121,225,102,189,154,13,69]},\"public\":{\"type\":\"Buffer\",\"data\":[96,1,23,163,235,186,142,228,68,151,33,233,142,234,70,201,51,186,151,17,189,100,77,57,164,28,191,123,79,93,105,24]}},\"pairingEphemeralKeyPair\":{\"private\":{\"type\":\"Buffer\",\"data\":[216,45,192,182,200,30,90,30,234,76,255,31,130,160,11,10,164,42,241,41,169,195,137,142,221,152,150,19,242,210,137,95]},\"public\":{\"type\":\"Buffer\",\"data\":[72,174,240,79,11,156,153,251,188,214,222,57,61,208,182,54,248,240,14,76,152,202,133,168,162,90,53,123,5,157,70,85]}},\"signedIdentityKey\":{\"private\":{\"type\":\"Buffer\",\"data\":[104,177,60,38,202,241,121,137,167,57,199,235,111,150,0,176,139,99,16,59,252,250,92,184,42,151,201,176,116,157,71,95]},\"public\":{\"type\":\"Buffer\",\"data\":[103,204,160,222,152,108,190,215,46,243,137,134,221,249,98,85,118,37,93,9,242,117,197,156,51,10,119,197,198,39,81,0]}},\"signedPreKey\":{\"keyPair\":{\"private\":{\"type\":\"Buffer\",\"data\":[240,45,93,153,149,86,20,25,168,168,135,230,93,209,4,84,133,166,201,112,230,160,33,161,27,217,4,49,22,212,236,113]},\"public\":{\"type\":\"Buffer\",\"data\":[98,110,215,71,143,90,146,86,20,158,210,243,212,18,155,151,253,254,195,24,97,95,15,0,32,47,217,88,39,175,210,84]}},\"signature\":{\"type\":\"Buffer\",\"data\":[79,50,102,105,101,80,54,179,237,246,175,191,157,139,29,52,244,227,42,10,23,130,14,61,254,0,42,69,79,220,21,83,21,187,170,217,105,1,233,61,121,4,147,61,119,193,62,102,199,211,11,68,22,210,78,129,155,25,132,65,24,7,217,135]},\"keyId\":1},\"registrationId\":206,\"advSecretKey\":\"F87racH7xE1opAUEQjioIADH/CBjGCBO/TVGOvglJlU=\",\"processedHistoryMessages\":[],\"nextPreKeyId\":31,\"firstUnuploadedPreKeyId\":31,\"accountSyncCounter\":0,\"accountSettings\":{\"unarchiveChats\":false},\"registered\":false,\"account\":{\"details\":\"CI7DsZEEENHC/ssGGF0gACgA\",\"accountSignatureKey\":\"vVU+tbWMRhVDpx6GheHxnaDJUe1Xw8TtwGESL43Niyc=\",\"accountSignature\":\"v4FtDCA/bMZ1Xx6uJtF/VyBX5HBb1Hl77VgkR9LRCsJiZppOT/Mrd6md7xds3zTD+0dPKBvm3R04g8+lvl+ZAw==\",\"deviceSignature\":\"Kd2NUimLuloH4rBPRtUeMU5WaeVTv1YfYIWW4vTnC39cDGid6O+z1gKNaMw76m/gICgEs+UAWr78lmW+vgG8gg==\"},\"me\":{\"id\":\"917357935653:43@s.whatsapp.net\",\"name\":\"MQ Tech Guru YT\",\"lid\":\"176695155916836:43@lid\"},\"signalIdentities\":[{\"identifier\":{\"name\":\"917357935653:43@s.whatsapp.net\",\"deviceId\":0},\"identifierKey\":{\"type\":\"Buffer\",\"data\":[5,189,85,62,181,181,140,70,21,67,167,30,134,133,225,241,157,160,201,81,237,87,195,196,237,192,97,18,47,141,205,139,39]}}],\"platform\":\"smba\",\"routingInfo\":{\"type\":\"Buffer\",\"data\":[8,3,8,13,8,2]},\"lastAccountSyncTimestamp\":1769972056,\"lastPropHash\":\"C4fJN\",\"myAppStateKeyId\":\"AAAAAARc\"}');

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_sessions_evo`
--

CREATE TABLE `sp_whatsapp_sessions_evo` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `instance_id` varchar(255) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `creds` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_stats`
--

CREATE TABLE `sp_whatsapp_stats` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `wa_total_sent_by_month` int(11) DEFAULT NULL,
  `wa_total_sent` int(11) DEFAULT NULL,
  `wa_chatbot_count` int(11) DEFAULT NULL,
  `wa_autoresponder_count` int(11) DEFAULT NULL,
  `wa_api_count` int(11) DEFAULT NULL,
  `wa_bulk_total_count` int(11) DEFAULT NULL,
  `wa_bulk_sent_count` int(11) DEFAULT NULL,
  `wa_bulk_failed_count` int(11) DEFAULT NULL,
  `wa_time_reset` int(11) DEFAULT NULL,
  `next_update` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_whatsapp_stats`
--

INSERT INTO `sp_whatsapp_stats` (`id`, `ids`, `team_id`, `wa_total_sent_by_month`, `wa_total_sent`, `wa_chatbot_count`, `wa_autoresponder_count`, `wa_api_count`, `wa_bulk_total_count`, `wa_bulk_sent_count`, `wa_bulk_failed_count`, `wa_time_reset`, `next_update`) VALUES
(1, 'kscyjsav4qvlt', 2, 8, 941, 187, 174, 289, 4, 4, 0, 1772564132, 1769972433);

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_subscriber`
--

CREATE TABLE `sp_whatsapp_subscriber` (
  `id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `instance_id` text NOT NULL,
  `chatid` text NOT NULL,
  `data` longtext DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `kanban_group` text DEFAULT NULL,
  `last_chatbot_id` int(11) DEFAULT NULL,
  `last_response` longtext DEFAULT NULL,
  `last_response_time` int(11) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `enabled_chatbot` int(11) NOT NULL DEFAULT 1,
  `kanban_order` int(11) DEFAULT 0,
  `contact_data` longtext DEFAULT NULL,
  `unreadMessages` int(11) DEFAULT 0,
  `lastMessage` text DEFAULT NULL,
  `lastMessageTime` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_whatsapp_subscriber`
--

INSERT INTO `sp_whatsapp_subscriber` (`id`, `team_id`, `instance_id`, `chatid`, `data`, `tags`, `kanban_group`, `last_chatbot_id`, `last_response`, `last_response_time`, `status`, `enabled_chatbot`, `kanban_order`, `contact_data`, `unreadMessages`, `lastMessage`, `lastMessageTime`) VALUES
(281, 2, '697F9F389EA21', '917357935653@s.whatsapp.net', '{\"created\":\"2026-02-01T18:54:18.194Z\"}', '', '', NULL, NULL, 1769972057, 1, 0, 0, '{\"name\":\"\",\"number\":\"\",\"profilePicUrl\":\"\",\"isGroup\":false,\"extraInfo\":[]}', 0, '', 0),
(282, 2, '697F9F389EA21', '173933928181780@lid', '{\"created\":\"2026-02-01T18:56:21.112Z\"}', '', '', NULL, NULL, 1769972180, 1, 1, 0, '{\"name\":\"Suhail Tech\",\"number\":\"173933928181780\",\"profilePicUrl\":\"https://pps.whatsapp.net/v/t61.24694-24/534426637_1981457762425332_3249750576916099941_n.jpg?stp=dst-jpg_s96x96_tt6&ccb=11-4&oh=01_Q5Aa3gEGTF4_Fvxm_Vh4kUbJpzdMxWNobBmZjj1j5e39DZuT5Q&oe=698CCDE1&_nc_sid=5e03e0&_nc_cat=111\",\"isGroup\":false,\"extraInfo\":[]}', 2, 'Suniye', 1769972427),
(283, 2, '697F9F389EA21', '280246767083586@lid', '{\"created\":\"2026-02-01T18:58:27.695Z\"}', '', '', NULL, NULL, 1769972307, 1, 1, 0, '{\"name\":\"Mo. Mushtaq\",\"number\":\"280246767083586\",\"profilePicUrl\":\"https://pps.whatsapp.net/v/t61.24694-24/328173497_1962226287618854_8812475462398947261_n.jpg?stp=dst-jpg_s96x96_tt6&ccb=11-4&oh=01_Q5Aa3gH6eSd0ckHj8EWHbHHWQItxxEOV_OFiFqqhWQkN13aC4Q&oe=698CC9B3&_nc_sid=5e03e0&_nc_cat=102\",\"isGroup\":false,\"extraInfo\":[]}', 1, 'hibot', 1769972308);

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_template`
--

CREATE TABLE `sp_whatsapp_template` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `type` int(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `data` longtext DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sp_whatsapp_template`
--

INSERT INTO `sp_whatsapp_template` (`id`, `ids`, `team_id`, `type`, `name`, `data`, `changed`, `created`) VALUES
(1, '6953a4e7375c8', 2, 2, 'testBT3', '{\"templateButtons\":[{\"index\":1,\"callButton\":{\"displayText\":\"Call me\",\"phoneNumber\":\"917357935653\"}},{\"index\":2,\"urlButton\":{\"displayText\":\"Get here\",\"url\":\"https://bt.wappbuzz.in\"}},{\"index\":3,\"quickReplyButton\":{\"displayText\":\"I\'m Interested \",\"id\":\"6953a4e736f99\"}}],\"footer\":\"mqtg\",\"title\":\"test\",\"text\":\"bdgxhsButton template\\r\\nName\\r\\ntestBT\\r\\nTitle Button\\r\\ntest\\r\\nMain image\"}', 1767089383, 1767089383),
(2, '6953f37908cb4', 2, 2, 'BT reply 1', '{\"templateButtons\":[{\"index\":1,\"quickReplyButton\":{\"displayText\":\"Im Interested\",\"id\":\"6953f379087f9\"}}],\"footer\":\"mqtg\",\"title\":\"BT reply 1\",\"text\":\"Main description Main descriptionMain descriptionMain descriptionMain descriptionMain descriptionMain descriptionMain description\"}', 1767109497, 1767109497),
(3, '695b93827baed', 13, 2, 'Test', '{\"templateButtons\":[{\"index\":1,\"urlButton\":{\"displayText\":\"Test\",\"url\":\"https://temp-mail.org/en/view/695b930db8aa300116a77f3d\"}},{\"index\":2,\"callButton\":{\"displayText\":\"Call Now\",\"phoneNumber\":\"+9193065097879\"}}],\"title\":\"test\",\"text\":\"test wokring btton\"}', 1767609218, 1767609218),
(8, '696b510b0a12a', 2, 2, 'Services ', '{\"templateButtons\":[{\"index\":1,\"urlButton\":{\"displayText\":\"simple text msg\",\"url\":\"https://www.whatsapp.com/otp/code/?otp_type=COPY_CODE&code=simple+text+msg\",\"disabled\":false}},{\"index\":2,\"quickReplyButton\":{\"displayText\":\"Poll single selete\",\"id\":\"696b52a60d99a\"}},{\"index\":3,\"quickReplyButton\":{\"displayText\":\"Poll Multi selecte\",\"id\":\"696b52a60d99d\"}}],\"footer\":\"MQTG\",\"title\":\"Services \",\"text\":\"You can choose Services which you need testing purposes.\"}', 1768641190, 1768640779),
(5, '695fdf9335a78', 2, 3, 'single select Poll', '{\"name\":\"Main descriptionMain descriptionMain description\",\"values\":[\"Bike\",\"Car\",\"Bus\"],\"selectableCount\":1}', 1767890835, 1767890835),
(6, '695fe00196760', 2, 3, 'Multi select Poll', '{\"name\":\"Main description Main descriptionMulti select Poll\",\"values\":[\"Mobile\",\"Laptop\",\"Computer\"],\"selectableCount\":0}', 1767890945, 1767890945),
(7, '6960e558e4f2f', 2, 1, 'List message', '{\"text\":\"Menu description Menu descriptionMenu descriptionMenu description.\",\"footer\":\"mqtg\",\"title\":\"List message\",\"buttonText\":\"Menu\",\"sections\":[{\"title\":\"Electronics\",\"rows\":[{\"title\":\"Fan\",\"rowId\":\"6960e558e4a36\",\"description\":\"bulb\"}]},{\"title\":\"Hardware\",\"rows\":[{\"title\":\"Table\",\"rowId\":\"6960e558e4a3a\",\"description\":\"chair\"}]}]}', 1767957848, 1767957848),
(9, '697c58fb85b61', 20, 2, 'approval', '{\"templateButtons\":[{\"index\":1,\"urlButton\":{\"displayText\":\"APPROVE\",\"url\":\"http://wa.me/7997042457\"}},{\"index\":2,\"urlButton\":{\"displayText\":\"NOT APPROVED\",\"url\":\"http://wa.me/7997042457\"}}],\"footer\":\"Approval\",\"title\":\"approval\",\"text\":\"Branch: {{1}}  %param1%\\r\\nModel Name: {{2}} %param2%\\r\\nCustomer Name: {{3}} %param3%, %name%\\r\\nVehicle Cost: {{4}} %param4%,\\r\\nVehicle Aging: %{{5}}%,\\r\\nDiscount Amount: %{{6}}%,\\r\\nDiscount Reason: %{{7}}%,\\r\\n\\r\\nPADMAJA SUZUKI.\"}', 1769874849, 1769756923);

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_virtual_number`
--

CREATE TABLE `sp_whatsapp_virtual_number` (
  `id` int(11) NOT NULL,
  `ids` varchar(32) DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `phone_id` varchar(45) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `amount` text DEFAULT NULL,
  `timeofpanding` text DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `params` text DEFAULT NULL,
  `messgaeint` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `changed` int(11) DEFAULT NULL,
  `created` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sp_whatsapp_webhook`
--

CREATE TABLE `sp_whatsapp_webhook` (
  `id` int(11) NOT NULL,
  `ids` text DEFAULT NULL,
  `team_id` int(11) DEFAULT NULL,
  `instance_id` text DEFAULT NULL,
  `webhook_url` text DEFAULT NULL,
  `allowed_events` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sp_accounts`
--
ALTER TABLE `sp_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_token` (`token`(250)),
  ADD KEY `idx_team_id` (`team_id`),
  ADD KEY `idx_token_team` (`token`(191),`team_id`);

--
-- Indexes for table `sp_account_sessions`
--
ALTER TABLE `sp_account_sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_ai_prompt_categories`
--
ALTER TABLE `sp_ai_prompt_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_ai_prompt_templates`
--
ALTER TABLE `sp_ai_prompt_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_blogs`
--
ALTER TABLE `sp_blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_captions`
--
ALTER TABLE `sp_captions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_coinpayments_history`
--
ALTER TABLE `sp_coinpayments_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_country`
--
ALTER TABLE `sp_country`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_faqs`
--
ALTER TABLE `sp_faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_files`
--
ALTER TABLE `sp_files`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_groups`
--
ALTER TABLE `sp_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_language`
--
ALTER TABLE `sp_language`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_language_category`
--
ALTER TABLE `sp_language_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_midtrans_history`
--
ALTER TABLE `sp_midtrans_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_options`
--
ALTER TABLE `sp_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_payment_history`
--
ALTER TABLE `sp_payment_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_payment_subscriptions`
--
ALTER TABLE `sp_payment_subscriptions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_plans`
--
ALTER TABLE `sp_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_platform`
--
ALTER TABLE `sp_platform`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_posts`
--
ALTER TABLE `sp_posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_proxies`
--
ALTER TABLE `sp_proxies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_purchases`
--
ALTER TABLE `sp_purchases`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_rss`
--
ALTER TABLE `sp_rss`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_rss_accounts`
--
ALTER TABLE `sp_rss_accounts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_rss_posts`
--
ALTER TABLE `sp_rss_posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_smtp`
--
ALTER TABLE `sp_smtp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_audience_filter`
--
ALTER TABLE `sp_stackpush_audience_filter`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_campaigns`
--
ALTER TABLE `sp_stackpush_campaigns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_domains`
--
ALTER TABLE `sp_stackpush_domains`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_logs`
--
ALTER TABLE `sp_stackpush_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_map`
--
ALTER TABLE `sp_stackpush_map`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_notification_title_bar`
--
ALTER TABLE `sp_stackpush_notification_title_bar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_options`
--
ALTER TABLE `sp_stackpush_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_schedules`
--
ALTER TABLE `sp_stackpush_schedules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_segmentation`
--
ALTER TABLE `sp_stackpush_segmentation`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_segmentation_map`
--
ALTER TABLE `sp_stackpush_segmentation_map`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_stackpush_subscriber`
--
ALTER TABLE `sp_stackpush_subscriber`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_team`
--
ALTER TABLE `sp_team`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_team_member`
--
ALTER TABLE `sp_team_member`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_tiktok_sessions`
--
ALTER TABLE `sp_tiktok_sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_tinder_activities`
--
ALTER TABLE `sp_tinder_activities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_tinder_activities_log`
--
ALTER TABLE `sp_tinder_activities_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_twitter_analytics`
--
ALTER TABLE `sp_twitter_analytics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_twitter_analytics_stats`
--
ALTER TABLE `sp_twitter_analytics_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_users`
--
ALTER TABLE `sp_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_user_roles`
--
ALTER TABLE `sp_user_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_ai`
--
ALTER TABLE `sp_whatsapp_ai`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_ar_responses`
--
ALTER TABLE `sp_whatsapp_ar_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_whatsapp_instance_id` (`whatsapp`,`instance_id`);

--
-- Indexes for table `sp_whatsapp_autoresponder`
--
ALTER TABLE `sp_whatsapp_autoresponder`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_callresponder`
--
ALTER TABLE `sp_whatsapp_callresponder`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_chatbot`
--
ALTER TABLE `sp_whatsapp_chatbot`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_contacts`
--
ALTER TABLE `sp_whatsapp_contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_team_id` (`team_id`);

--
-- Indexes for table `sp_whatsapp_funnels`
--
ALTER TABLE `sp_whatsapp_funnels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_history`
--
ALTER TABLE `sp_whatsapp_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_instance_id` (`instance_id`(255)),
  ADD KEY `idx_team_id` (`team_id`),
  ADD KEY `idx_time_post` (`time_post`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_team_time` (`team_id`,`time_post`),
  ADD KEY `idx_instance_time` (`instance_id`(255),`time_post`);

--
-- Indexes for table `sp_whatsapp_livechat`
--
ALTER TABLE `sp_whatsapp_livechat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_messages`
--
ALTER TABLE `sp_whatsapp_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_instance_id` (`instance_id`(255)),
  ADD KEY `idx_remoteJid` (`remoteJid`(255)),
  ADD KEY `idx_createdAt` (`createdAt`),
  ADD KEY `idx_read` (`read`),
  ADD KEY `idx_fromMe` (`fromMe`),
  ADD KEY `idx_instance_remote_created` (`instance_id`(255),`remoteJid`(255),`createdAt`),
  ADD KEY `idx_instance_read` (`instance_id`(255),`read`);

--
-- Indexes for table `sp_whatsapp_phone_numbers`
--
ALTER TABLE `sp_whatsapp_phone_numbers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_schedules`
--
ALTER TABLE `sp_whatsapp_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_team_id` (`team_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_time_post` (`time_post`),
  ADD KEY `idx_run` (`run`),
  ADD KEY `idx_status_time` (`status`,`time_post`),
  ADD KEY `idx_team_status` (`team_id`,`status`);

--
-- Indexes for table `sp_whatsapp_sessions`
--
ALTER TABLE `sp_whatsapp_sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_sessions_evo`
--
ALTER TABLE `sp_whatsapp_sessions_evo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_stats`
--
ALTER TABLE `sp_whatsapp_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_subscriber`
--
ALTER TABLE `sp_whatsapp_subscriber`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_template`
--
ALTER TABLE `sp_whatsapp_template`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_type` (`type`),
  ADD KEY `idx_team_id` (`team_id`);

--
-- Indexes for table `sp_whatsapp_virtual_number`
--
ALTER TABLE `sp_whatsapp_virtual_number`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sp_whatsapp_webhook`
--
ALTER TABLE `sp_whatsapp_webhook`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `sp_accounts`
--
ALTER TABLE `sp_accounts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `sp_account_sessions`
--
ALTER TABLE `sp_account_sessions`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sp_ai_prompt_categories`
--
ALTER TABLE `sp_ai_prompt_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `sp_ai_prompt_templates`
--
ALTER TABLE `sp_ai_prompt_templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1106;

--
-- AUTO_INCREMENT for table `sp_blogs`
--
ALTER TABLE `sp_blogs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sp_captions`
--
ALTER TABLE `sp_captions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `sp_coinpayments_history`
--
ALTER TABLE `sp_coinpayments_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_faqs`
--
ALTER TABLE `sp_faqs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sp_files`
--
ALTER TABLE `sp_files`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT for table `sp_groups`
--
ALTER TABLE `sp_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sp_language`
--
ALTER TABLE `sp_language`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19732;

--
-- AUTO_INCREMENT for table `sp_language_category`
--
ALTER TABLE `sp_language_category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `sp_midtrans_history`
--
ALTER TABLE `sp_midtrans_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_options`
--
ALTER TABLE `sp_options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=369;

--
-- AUTO_INCREMENT for table `sp_payment_history`
--
ALTER TABLE `sp_payment_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `sp_payment_subscriptions`
--
ALTER TABLE `sp_payment_subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_plans`
--
ALTER TABLE `sp_plans`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `sp_platform`
--
ALTER TABLE `sp_platform`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sp_posts`
--
ALTER TABLE `sp_posts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `sp_proxies`
--
ALTER TABLE `sp_proxies`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sp_purchases`
--
ALTER TABLE `sp_purchases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sp_rss`
--
ALTER TABLE `sp_rss`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_rss_accounts`
--
ALTER TABLE `sp_rss_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_rss_posts`
--
ALTER TABLE `sp_rss_posts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_smtp`
--
ALTER TABLE `sp_smtp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sp_stackpush_audience_filter`
--
ALTER TABLE `sp_stackpush_audience_filter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_campaigns`
--
ALTER TABLE `sp_stackpush_campaigns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_domains`
--
ALTER TABLE `sp_stackpush_domains`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_logs`
--
ALTER TABLE `sp_stackpush_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_map`
--
ALTER TABLE `sp_stackpush_map`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_notification_title_bar`
--
ALTER TABLE `sp_stackpush_notification_title_bar`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_options`
--
ALTER TABLE `sp_stackpush_options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `sp_stackpush_schedules`
--
ALTER TABLE `sp_stackpush_schedules`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sp_stackpush_segmentation`
--
ALTER TABLE `sp_stackpush_segmentation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_segmentation_map`
--
ALTER TABLE `sp_stackpush_segmentation_map`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_stackpush_subscriber`
--
ALTER TABLE `sp_stackpush_subscriber`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_team`
--
ALTER TABLE `sp_team`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `sp_team_member`
--
ALTER TABLE `sp_team_member`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_tiktok_sessions`
--
ALTER TABLE `sp_tiktok_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_tinder_activities`
--
ALTER TABLE `sp_tinder_activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_tinder_activities_log`
--
ALTER TABLE `sp_tinder_activities_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_twitter_analytics`
--
ALTER TABLE `sp_twitter_analytics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_twitter_analytics_stats`
--
ALTER TABLE `sp_twitter_analytics_stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_users`
--
ALTER TABLE `sp_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `sp_user_roles`
--
ALTER TABLE `sp_user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_whatsapp_ai`
--
ALTER TABLE `sp_whatsapp_ai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sp_whatsapp_ar_responses`
--
ALTER TABLE `sp_whatsapp_ar_responses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `sp_whatsapp_autoresponder`
--
ALTER TABLE `sp_whatsapp_autoresponder`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sp_whatsapp_callresponder`
--
ALTER TABLE `sp_whatsapp_callresponder`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sp_whatsapp_chatbot`
--
ALTER TABLE `sp_whatsapp_chatbot`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `sp_whatsapp_contacts`
--
ALTER TABLE `sp_whatsapp_contacts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sp_whatsapp_funnels`
--
ALTER TABLE `sp_whatsapp_funnels`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_whatsapp_history`
--
ALTER TABLE `sp_whatsapp_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=285;

--
-- AUTO_INCREMENT for table `sp_whatsapp_phone_numbers`
--
ALTER TABLE `sp_whatsapp_phone_numbers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sp_whatsapp_schedules`
--
ALTER TABLE `sp_whatsapp_schedules`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sp_whatsapp_sessions`
--
ALTER TABLE `sp_whatsapp_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `sp_whatsapp_sessions_evo`
--
ALTER TABLE `sp_whatsapp_sessions_evo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `sp_whatsapp_stats`
--
ALTER TABLE `sp_whatsapp_stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `sp_whatsapp_subscriber`
--
ALTER TABLE `sp_whatsapp_subscriber`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=284;

--
-- AUTO_INCREMENT for table `sp_whatsapp_template`
--
ALTER TABLE `sp_whatsapp_template`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sp_whatsapp_virtual_number`
--
ALTER TABLE `sp_whatsapp_virtual_number`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sp_whatsapp_webhook`
--
ALTER TABLE `sp_whatsapp_webhook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
