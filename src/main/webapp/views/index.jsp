<%@ page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>YUVICARE | Complete Hospital Information Management
	System</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description"
	content="YUVICARE - Complete Hospital Information Management System for OPD, IPD, EMR, Pharmacy, Pathology, Radiology, HR, Accounts and NABH compliance.">

<style>
/* ===== Global Reset & Variables ===== */
:root {
	--primary: #41bfc1;
	--primary-dark: #38a8aa;
	--secondary: #ffd700;
	--accent: #2a8c8e;
	--gradient-primary: linear-gradient(135deg, var(--primary),
		var(--accent));
	--gradient-dark: linear-gradient(135deg, var(--accent), #1a6d6f);
	--light-bg: #f8fcfc;
	--section-bg: #ffffff;
	--card-bg: #ffffff;
	--dark-text: #2c3e50;
	--medium-text: #555555;
	--light-text: #777777;
	--white: #ffffff;
	--shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
	--shadow-heavy: 0 15px 40px rgba(0, 0, 0, 0.12);
	--shadow-light: 0 5px 15px rgba(0, 0, 0, 0.05);
	--transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
	--border-radius: 12px;
	--border-radius-lg: 20px;
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI',
		Roboto, Oxygen, Ubuntu, sans-serif;
	line-height: 1.6;
	color: var(--dark-text);
	background-color: var(--light-bg);
	overflow-x: hidden;
	scroll-behavior: smooth;
}

.container {
	width: 100%;
	max-width: 1200px;
	margin: 0 auto;
	padding: 0 20px;
}

section {
	padding: 100px 0;
}

h1, h2, h3, h4, h5 {
	font-weight: 700;
	line-height: 1.2;
	margin-bottom: 20px;
}

h2 {
	font-size: 2.5rem;
	text-align: center;
	margin-bottom: 60px;
	position: relative;
	color: var(--dark-text);
}

h2::after {
	content: '';
	position: absolute;
	bottom: -15px;
	left: 50%;
	transform: translateX(-50%);
	width: 60px;
	height: 4px;
	background: var(--primary);
	border-radius: 2px;
}

.section-subtitle {
	text-align: center;
	font-size: 1.125rem;
	color: var(--medium-text);
	max-width: 700px;
	margin: 0 auto 50px;
	line-height: 1.8;
}

.btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 10px;
	padding: 16px 36px;
	background: var(--gradient-primary);
	color: var(--white);
	border: none;
	border-radius: 50px;
	font-weight: 600;
	font-size: 1rem;
	text-decoration: none;
	cursor: pointer;
	transition: var(--transition);
	box-shadow: var(--shadow-light);
	position: relative;
	overflow: hidden;
	z-index: 1;
}

.btn::before {
	content: '';
	position: absolute;
	top: 0;
	left: -100%;
	width: 100%;
	height: 100%;
	background: var(--gradient-dark);
	transition: var(--transition);
	z-index: -1;
}

.btn:hover::before {
	left: 0;
}

.btn:hover {
	transform: translateY(-3px);
	box-shadow: var(--shadow-heavy);
}

.btn-secondary {
	background: transparent;
	border: 2px solid var(--primary);
	color: var(--primary);
}

.btn-secondary:hover {
	background: var(--primary);
	color: var(--white);
}

.btn-white {
	background: var(--white);
	color: var(--primary);
}

.btn-white:hover {
	background: var(--primary);
	color: var(--white);
}

.section-header {
	text-align: center;
	margin-bottom: 60px;
}

.section-header .tag {
	display: inline-block;
	background: rgba(65, 191, 193, 0.1);
	color: var(--primary);
	padding: 8px 20px;
	border-radius: 50px;
	font-size: 0.875rem;
	font-weight: 600;
	margin-bottom: 20px;
}

/* ===== Header ===== */
.main-header {
	position: fixed;
	top: 0;
	width: 100%;
	z-index: 1000;
	background: rgba(255, 255, 255, 0.95);
	backdrop-filter: blur(15px);
	-webkit-backdrop-filter: blur(15px);
	border-bottom: 1px solid rgba(65, 191, 193, 0.1);
	transition: all 0.4s ease;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
}

.main-header.scrolled {
	background: rgba(255, 255, 255, 0.98);
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

.header-container {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 20px 0;
}

.main-logo {
	display: flex;
	align-items: center;
	text-decoration: none;
	gap: 15px;
}

.main-logo-img {
	width: 50px;
	height: 50px;
	border-radius: 12px;
	background: var(--gradient-primary);
	display: flex;
	align-items: center;
	justify-content: center;
	color: var(--white);
	font-size: 24px;
	box-shadow: 0 4px 15px rgba(65, 191, 193, 0.3);
}

.main-logo-text h3 {
	font-size: 1.5rem;
	font-weight: 800;
	color: var(--dark-text);
	letter-spacing: 1px;
}

.main-logo-text p {
	font-size: 0.75rem;
	color: var(--medium-text);
	letter-spacing: 0.5px;
}

.main-nav ul {
	display: flex;
	gap: 30px;
	list-style: none;
}

.main-nav ul li a {
	color: var(--dark-text);
	text-decoration: none;
	font-weight: 600;
	font-size: 0.95rem;
	padding: 10px 0;
	position: relative;
	transition: var(--transition);
	display: flex;
	align-items: center;
	gap: 8px;
}

.main-nav ul li a i {
	font-size: 0.9rem;
}

.main-nav ul li a::after {
	content: '';
	position: absolute;
	bottom: 0;
	left: 0;
	width: 0;
	height: 2px;
	background: var(--gradient-primary);
	transition: var(--transition);
}

.main-nav ul li a:hover::after, .main-nav ul li a.active::after {
	width: 100%;
}

.main-nav ul li a:hover, .main-nav ul li a.active {
	color: var(--primary);
}

.mobile-menu-btn {
	display: none;
	background: none;
	border: none;
	color: var(--dark-text);
	font-size: 24px;
	cursor: pointer;
	padding: 8px;
	border-radius: 8px;
	transition: var(--transition);
}

.mobile-menu-btn:hover {
	background: rgba(65, 191, 193, 0.1);
}

/* ===== HERO SECTION WITH PAGINATED IMAGES ===== */
.hero-section {
	position: relative;
	height: 100vh;
	min-height: 700px;
	overflow: hidden;
	background: #000;
	margin-top: 90px;
}

.hero-slideshow {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
}

.hero-slide {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	opacity: 0;
	transform: scale(1.1);
	transition: opacity 1.5s cubic-bezier(0.4, 0, 0.2, 1), transform 8s
		linear;
	z-index: 1;
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	filter: brightness(0.3);
}

.hero-slide.active {
	opacity: 1;
	transform: scale(1);
	z-index: 2;
}

.hero-slide::after {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: linear-gradient(135deg, rgba(65, 191, 193, 0.3) 0%,
		rgba(65, 191, 193, 0.1) 50%, rgba(0, 0, 0, 0.7) 100%);
}

/* ===== HERO SLIDES (LOCAL IMAGES) ===== */

/* Slide 1 */
.slide-1 {
	background-image:
		url('${pageContext.request.contextPath}/views/images/Doctor home page (2).png');
}

/* Slide 2 */
.slide-2 {
	background-image:
		url('${pageContext.request.contextPath}/views/images/ICU team Home page (2).png');
}

/* Slide 3 */
.slide-3 {
	background-image:
		url('${pageContext.request.contextPath}/views/images/Vaccination Home page (2).png');
}

/* Slide 4 */
.slide-4 {
	background-image:
		url('${pageContext.request.contextPath}/views/images/Pharmacy  Home Page (2).png');
}
/* Slide 5 (optional – reuse image or remove slide-5 HTML) */
.slide-5 {
	background-image:
		url('${pageContext.request.contextPath}/views/images/Receptionist home page 1 (2).png');
}

/* ===== HERO CONTENT LEFT ALIGN FIX ===== */
.hero-content {
	position: relative;
	z-index: 2;
	height: 100%;
	width: 100%;
	display: flex;
	align-items: center; /* vertical center */
	justify-content: flex-start; /* LEFT SIDE */
	padding-left: 80px; /* space from left */
}

.hero-text {
	max-width: 700px;
	text-align: left;
	display: flex;
	flex-direction: column;
	justify-content: center;
}

/* text styles (optional fine tune) */
.hero-text h1 {
	font-size: 56px;
	font-weight: 700;
	color: #ffffff;
	line-height: 1.2;
	margin-bottom: 20px;
}

.hero-text p {
	font-size: 18px;
	color: #e6e6e6;
	margin-bottom: 30px;
}

.hero-text h1 span::after {
	content: '';
	position: absolute;
	bottom: 5px;
	left: 0;
	width: 100%;
	height: 8px;
	background: rgba(65, 191, 193, 0.2);
	z-index: -1;
	border-radius: 4px;
}

.hero-description {
	font-size: 1.25rem;
	line-height: 1.8;
	margin-bottom: 2.5rem;
	color: rgba(255, 255, 255, 0.9);
	max-width: 600px;
}

.hero-buttons {
	display: flex;
	gap: 1.5rem;
	margin-bottom: 4rem;
}

.hero-btn {
	display: inline-flex;
	align-items: center;
	gap: 12px;
	padding: 18px 36px;
	border-radius: 50px;
	font-weight: 600;
	font-size: 1rem;
	text-decoration: none;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	position: relative;
	overflow: hidden;
	z-index: 1;
}

.btn-primary {
	background: linear-gradient(135deg, #41bfc1, #2a8c8e);
	color: white;
	box-shadow: 0 8px 30px rgba(65, 191, 193, 0.3);
}

.btn-primary:hover {
	transform: translateY(-3px);
	box-shadow: 0 15px 40px rgba(65, 191, 193, 0.4);
}

.btn-secondary {
	background: transparent;
	border: 2px solid rgba(255, 255, 255, 0.3);
	color: white;
	backdrop-filter: blur(10px);
}

.btn-secondary:hover {
	border-color: #41bfc1;
	background: rgba(65, 191, 193, 0.1);
	transform: translateY(-3px);
}

.hero-stats {
	display: flex;
	gap: 3rem;
	flex-wrap: wrap;
	padding-top: 3rem;
	border-top: none;
}

.stat-item {
	text-align: center;
}

.stat-number {
	font-size: 3rem;
	font-weight: 800;
	color: #41bfc1;
	margin-bottom: 0.5rem;
	line-height: 1;
	display: block;
	text-shadow: 0 2px 10px rgba(65, 191, 193, 0.3);
}

.stat-label {
	font-size: 0.875rem;
	color: rgba(255, 255, 255, 0.7);
	text-transform: uppercase;
	letter-spacing: 1.5px;
	font-weight: 600;
}

/* Pagination Dots */
.slide-pagination {
	position: absolute;
	bottom: 40px;
	left: 0;
	width: 100%;
	z-index: 4;
	display: flex;
	justify-content: center;
	gap: 12px;
}

.slide-dot {
	width: 12px;
	height: 12px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.2);
	cursor: pointer;
	transition: all 0.3s ease;
	border: 2px solid transparent;
}

.slide-dot:hover {
	background: rgba(255, 255, 255, 0.4);
	transform: scale(1.2);
}

.slide-dot.active {
	background: #41bfc1;
	transform: scale(1.2);
	box-shadow: 0 0 20px rgba(65, 191, 193, 0.5);
}

/* Navigation Arrows */
.slide-nav {
	position: absolute;
	top: 50%;
	width: 100%;
	z-index: 4;
	display: flex;
	justify-content: space-between;
	padding: 0 30px;
	transform: translateY(-50%);
	pointer-events: none;
}

.nav-arrow {
	pointer-events: all;
	width: 60px;
	height: 60px;
	background: rgba(0, 0, 0, 0.5);
	border: 2px solid rgba(255, 255, 255, 0.1);
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	color: white;
	font-size: 1.5rem;
	cursor: pointer;
	transition: all 0.3s ease;
	backdrop-filter: blur(10px);
}

.nav-arrow:hover {
	background: rgba(65, 191, 193, 0.8);
	border-color: #41bfc1;
	transform: scale(1.1);
	box-shadow: 0 0 30px rgba(65, 191, 193, 0.3);
}

/* Search Bar */
.hero-search {
	position: absolute;
	top: 30px;
	right: 30px;
	z-index: 4;
	width: 300px;
}

.search-box {
	display: flex;
	background: rgba(255, 255, 255, 0.1);
	backdrop-filter: blur(20px);
	border-radius: 50px;
	padding: 10px;
	border: 1px solid rgba(255, 255, 255, 0.1);
	transition: all 0.3s ease;
}

.search-box:focus-within {
	background: rgba(255, 255, 255, 0.15);
	border-color: rgba(65, 191, 193, 0.5);
	box-shadow: 0 0 30px rgba(65, 191, 193, 0.2);
}

.search-box input {
	flex: 1;
	background: transparent;
	border: none;
	padding: 10px 20px;
	color: white;
	font-size: 0.95rem;
	outline: none;
}

.search-box input::placeholder {
	color: rgba(255, 255, 255, 0.5);
}

.search-box button {
	width: 50px;
	height: 50px;
	border-radius: 50%;
	background: linear-gradient(135deg, #41bfc1, #2a8c8e);
	border: none;
	color: white;
	cursor: pointer;
	transition: all 0.3s ease;
	display: flex;
	align-items: center;
	justify-content: center;
}

.search-box button:hover {
	transform: rotate(90deg) scale(1.1);
	box-shadow: 0 0 20px rgba(65, 191, 193, 0.5);
}

/* ===== Features Section ===== */
.features {
	position: relative;
	overflow: hidden;
}

.features-bg {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: linear-gradient(rgba(255, 255, 255, 0.93),
		rgba(255, 255, 255, 0.97)),
		url('https://images.unsplash.com/photo-1580281657527-47a6e6c0b3b6?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	z-index: -1;
}

.feature-cards {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
	gap: 30px;
}

.feature-card {
	background: var(--card-bg);
	border-radius: var(--border-radius);
	padding: 40px 30px;
	text-align: center;
	box-shadow: var(--shadow);
	transition: var(--transition);
	border: 1px solid rgba(65, 191, 193, 0.1);
	position: relative;
	overflow: hidden;
}

.feature-card::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 4px;
	background: var(--gradient-primary);
	transform: scaleX(0);
	transition: var(--transition);
}

.feature-card:hover::before {
	transform: scaleX(1);
}

.feature-card:hover {
	transform: translateY(-10px);
	box-shadow: var(--shadow-heavy);
}

.feature-icon {
	width: 80px;
	height: 80px;
	background: rgba(65, 191, 193, 0.1);
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0 auto 25px;
	font-size: 32px;
	color: var(--primary);
	transition: var(--transition);
}

.feature-card:hover .feature-icon {
	background: var(--gradient-primary);
	color: var(--white);
	transform: scale(1.1) rotate(5deg);
}

.feature-card h3 {
	font-size: 1.5rem;
	margin-bottom: 15px;
}

.feature-card p {
	color: var(--light-text);
	margin-bottom: 20px;
	line-height: 1.7;
}

.feature-link {
	color: var(--primary);
	text-decoration: none;
	font-weight: 600;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	transition: var(--transition);
}

.feature-link:hover {
	color: var(--accent);
	gap: 12px;
}

/* ===== Modules Section ===== */
.modules {
	background: var(--light-bg);
	position: relative;
	overflow: hidden;
}

.modules-bg {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: linear-gradient(rgba(248, 252, 252, 0.9),
		rgba(248, 252, 252, 0.95)),
		url('https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
	background-size: cover;
	background-position: center;
	z-index: -1;
}

.module-tabs {
	display: flex;
	justify-content: center;
	gap: 10px;
	margin-bottom: 50px;
	flex-wrap: wrap;
}

.module-tab {
	padding: 14px 28px;
	background: var(--white);
	border: 2px solid rgba(65, 191, 193, 0.2);
	border-radius: 50px;
	font-weight: 600;
	cursor: pointer;
	transition: var(--transition);
	color: var(--medium-text);
}

.module-tab:hover {
	border-color: var(--primary);
	color: var(--primary);
}

.module-tab.active {
	background: var(--gradient-primary);
	color: var(--white);
	border-color: transparent;
	transform: translateY(-2px);
	box-shadow: var(--shadow);
}

.module-content {
	display: none;
	animation: fadeIn 0.5s ease;
}

.module-content.active {
	display: block;
}

.module-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
	gap: 25px;
}

.module-item {
	background: var(--white);
	padding: 30px;
	border-radius: var(--border-radius);
	box-shadow: var(--shadow-light);
	display: flex;
	align-items: center;
	gap: 20px;
	transition: var(--transition);
	border-left: 4px solid transparent;
}

.module-item:hover {
	transform: translateY(-5px);
	box-shadow: var(--shadow);
	border-left-color: var(--primary);
}

.module-icon {
	width: 60px;
	height: 60px;
	background: rgba(65, 191, 193, 0.1);
	border-radius: 12px;
	display: flex;
	align-items: center;
	justify-content: center;
	color: var(--primary);
	font-size: 24px;
	flex-shrink: 0;
	transition: var(--transition);
}

.module-item:hover .module-icon {
	background: var(--gradient-primary);
	color: var(--white);
	transform: rotate(10deg);
}

.module-info h4 {
	font-size: 1.125rem;
	margin-bottom: 8px;
}

.module-info p {
	color: var(--light-text);
	font-size: 0.875rem;
	line-height: 1.6;
}

/* ===== Technology Section ===== */
.technology {
	position: relative;
	overflow: hidden;
}

.tech-bg {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: linear-gradient(rgba(255, 255, 255, 0.92),
		rgba(255, 255, 255, 0.96)),
		url('https://images.unsplash.com/photo-1559757148-5c350d0d3c56?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
	z-index: -1;
}

.tech-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
	gap: 30px;
}

.tech-card {
	text-align: center;
	padding: 40px 20px;
	background: var(--card-bg);
	border-radius: var(--border-radius);
	box-shadow: var(--shadow-light);
	transition: var(--transition);
	border: 1px solid rgba(65, 191, 193, 0.1);
}

.tech-card:hover {
	transform: translateY(-5px);
	box-shadow: var(--shadow);
}

.tech-icon {
	font-size: 48px;
	color: var(--primary);
	margin-bottom: 20px;
	height: 80px;
	display: flex;
	align-items: center;
	justify-content: center;
}

/* ===== Process Section ===== */
.process {
	background: var(--light-bg);
	position: relative;
	overflow: hidden;
}

.process-bg {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: linear-gradient(rgba(248, 252, 252, 0.9),
		rgba(248, 252, 252, 0.95)),
		url('https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
	background-size: cover;
	background-position: center;
	z-index: -1;
}

.process-steps {
	display: flex;
	flex-direction: column;
	gap: 40px;
	max-width: 800px;
	margin: 0 auto;
}

.process-step {
	display: flex;
	align-items: center;
	gap: 30px;
	padding: 30px;
	background: var(--white);
	border-radius: var(--border-radius);
	box-shadow: var(--shadow-light);
	transition: var(--transition);
}

.process-step:hover {
	transform: translateX(10px);
	box-shadow: var(--shadow);
}

.step-number {
	width: 60px;
	height: 60px;
	background: var(--gradient-primary);
	color: var(--white);
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 1.5rem;
	font-weight: 700;
	flex-shrink: 0;
}

/* ===== Testimonials Section ===== */
.testimonials {
	background: linear-gradient(135deg, #f8fcfc 0%, #eef9fa 100%);
	position: relative;
	overflow: hidden;
}

.testimonials::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: radial-gradient(circle at 20% 80%, rgba(65, 191, 193, 0.1)
		0%, transparent 50%),
		radial-gradient(circle at 80% 20%, rgba(255, 215, 0, 0.05) 0%,
		transparent 50%);
}

.testimonials-header {
	text-align: center;
	margin-bottom: 80px;
	position: relative;
	padding: 40px 20px;
}

.trusted-badge {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	background: linear-gradient(135deg, var(--primary), var(--accent));
	color: var(--white);
	padding: 12px 28px;
	border-radius: 50px;
	font-size: 0.875rem;
	font-weight: 600;
	margin-bottom: 30px;
	box-shadow: 0 4px 15px rgba(65, 191, 193, 0.3);
	position: relative;
	overflow: hidden;
}

.trusted-badge::before {
	content: '';
	position: absolute;
	top: 0;
	left: -100%;
	width: 100%;
	height: 100%;
	background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3),
		transparent);
	transition: var(--transition);
}

.trusted-badge:hover::before {
	left: 100%;
}

.trusted-badge i {
	color: var(--secondary);
	font-size: 1.2rem;
}

.testimonials-header h2 {
	font-size: 3.2rem;
	margin-bottom: 30px;
	position: relative;
	display: inline-block;
	background: linear-gradient(135deg, var(--dark-text), var(--accent));
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
}

.testimonials-header h2::before {
	content: '';
	position: absolute;
	bottom: -15px;
	left: 50%;
	transform: translateX(-50%);
	width: 100px;
	height: 4px;
	background: linear-gradient(to right, var(--primary), var(--secondary),
		var(--primary));
	border-radius: 2px;
}

.section-tagline {
	font-size: 1.25rem;
	color: var(--medium-text);
	max-width: 600px;
	margin: 0 auto;
	font-weight: 500;
	line-height: 1.8;
	padding: 20px;
	position: relative;
}

.section-tagline::before, .section-tagline::after {
	content: '✦';
	position: absolute;
	color: var(--primary);
	font-size: 1.5rem;
}

.section-tagline::before {
	left: 0;
	top: 0;
}

.section-tagline::after {
	right: 0;
	bottom: 0;
}

.testimonials-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 30px;
	margin-bottom: 80px;
}

@media ( max-width : 992px) {
	.testimonials-grid {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 768px) {
	.testimonials-grid {
		grid-template-columns: 1fr;
	}
}

.testimonial-card {
	background: var(--white);
	border-radius: var(--border-radius-lg);
	padding: 40px;
	position: relative;
	box-shadow: var(--shadow);
	transition: var(--transition);
	border: 1px solid rgba(65, 191, 193, 0.1);
	height: 100%;
	display: flex;
	flex-direction: column;
	overflow: hidden;
}

.testimonial-card::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 5px;
	height: 100%;
	background: linear-gradient(to bottom, var(--primary), var(--secondary));
	transition: var(--transition);
}

.testimonial-card:hover::before {
	width: 8px;
}

.testimonial-card::after {
	content: '"';
	position: absolute;
	top: 20px;
	right: 30px;
	font-size: 100px;
	color: var(--primary);
	opacity: 0.1;
	font-family: serif;
	line-height: 1;
	transition: var(--transition);
}

.testimonial-card:hover::after {
	opacity: 0.2;
	transform: scale(1.1);
}

.testimonial-card:hover {
	transform: translateY(-15px);
	box-shadow: var(--shadow-heavy);
	border-color: var(--primary);
}

.testimonial-rating {
	display: flex;
	gap: 5px;
	margin-bottom: 25px;
}

.testimonial-rating i {
	color: var(--secondary);
	font-size: 1.2rem;
	text-shadow: 0 2px 5px rgba(255, 215, 0, 0.3);
}

.testimonial-text {
	font-size: 1.125rem;
	line-height: 1.8;
	color: var(--medium-text);
	margin-bottom: 30px;
	flex-grow: 1;
	font-style: italic;
	position: relative;
	z-index: 1;
	padding-right: 20px;
}

.testimonial-author {
	display: flex;
	align-items: center;
	gap: 20px;
	padding-top: 25px;
	border-top: 1px solid rgba(65, 191, 193, 0.1);
}

.author-avatar {
	width: 70px;
	height: 70px;
	border-radius: 50%;
	background: linear-gradient(135deg, var(--primary), var(--accent));
	display: flex;
	align-items: center;
	justify-content: center;
	color: var(--white);
	font-size: 1.5rem;
	font-weight: 600;
	flex-shrink: 0;
	border: 3px solid var(--white);
	box-shadow: 0 5px 15px rgba(65, 191, 193, 0.2);
	transition: var(--transition);
}

.testimonial-card:hover .author-avatar {
	transform: scale(1.1);
	box-shadow: 0 8px 20px rgba(65, 191, 193, 0.3);
}

.author-info {
	flex-grow: 1;
}

.author-info h4 {
	font-size: 1.25rem;
	margin-bottom: 5px;
	color: var(--dark-text);
	font-weight: 600;
}

.author-title {
	color: var(--primary);
	font-weight: 600;
	margin-bottom: 8px;
	font-size: 0.95rem;
	display: flex;
	align-items: center;
	gap: 8px;
}

.author-title::before {
	content: '';
	width: 10px;
	height: 2px;
	background: var(--primary);
	display: inline-block;
}

.author-hospital {
	color: var(--light-text);
	font-size: 0.875rem;
	display: flex;
	align-items: center;
	gap: 5px;
}

.author-hospital i {
	color: var(--primary);
	font-size: 0.75rem;
}

.impressive-stats {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 30px;
	margin: 80px auto;
	max-width: 1000px;
}

@media ( max-width : 768px) {
	.impressive-stats {
		grid-template-columns: repeat(2, 1fr);
		gap: 20px;
	}
}

@media ( max-width : 480px) {
	.impressive-stats {
		grid-template-columns: 1fr;
	}
}

.stat-card {
	background: linear-gradient(135deg, var(--white), #f8fcfc);
	border-radius: var(--border-radius);
	padding: 40px 20px;
	text-align: center;
	box-shadow: var(--shadow);
	transition: var(--transition);
	border: 1px solid rgba(65, 191, 193, 0.1);
	position: relative;
	overflow: hidden;
}

.stat-card::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 4px;
	background: linear-gradient(to right, var(--primary), var(--secondary));
	transform: scaleX(0);
	transition: var(--transition);
	transform-origin: left;
}

.stat-card:hover::before {
	transform: scaleX(1);
}

.stat-card:hover {
	transform: translateY(-10px);
	box-shadow: var(--shadow-heavy);
}

.stat-icon {
	font-size: 2.5rem;
	color: var(--primary);
	margin-bottom: 20px;
	height: 60px;
	display: flex;
	align-items: center;
	justify-content: center;
	transition: var(--transition);
}

.stat-card:hover .stat-icon {
	transform: scale(1.2) rotate(5deg);
	color: var(--accent);
}

.stat-number {
	font-size: 3rem;
	font-weight: 800;
	background: linear-gradient(135deg, var(--primary), var(--accent));
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
	margin-bottom: 10px;
	line-height: 1;
}

.stat-label {
	color: var(--medium-text);
	font-size: 1rem;
	font-weight: 500;
}

.featured-hospitals {
	background: var(--white);
	padding: 60px;
	border-radius: var(--border-radius-lg);
	box-shadow: var(--shadow);
	margin-top: 80px;
	position: relative;
	overflow: hidden;
}

.featured-hospitals::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 5px;
	background: linear-gradient(to right, var(--primary), var(--secondary),
		var(--primary));
}

.hospitals-header {
	text-align: center;
	margin-bottom: 50px;
}

.hospitals-header h3 {
	font-size: 2rem;
	color: var(--dark-text);
	margin-bottom: 15px;
	position: relative;
	display: inline-block;
}

.hospitals-header h3::after {
	content: '';
	position: absolute;
	bottom: -10px;
	left: 50%;
	transform: translateX(-50%);
	width: 60px;
	height: 3px;
	background: var(--primary);
}

.hospitals-header p {
	color: var(--medium-text);
	font-size: 1.125rem;
	max-width: 600px;
	margin: 0 auto;
}

.hospital-logos {
	display: flex;
	justify-content: center;
	align-items: center;
	flex-wrap: wrap;
	gap: 40px;
	padding: 20px;
}

.hospital-logo {
	width: 160px;
	height: 80px;
	background: var(--white);
	border-radius: 12px;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 15px;
	border: 2px solid rgba(65, 191, 193, 0.1);
	transition: var(--transition);
	position: relative;
	overflow: hidden;
}

.hospital-logo::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background: linear-gradient(135deg, rgba(65, 191, 193, 0.1),
		rgba(255, 215, 0, 0.05));
	opacity: 0;
	transition: var(--transition);
}

.hospital-logo:hover::before {
	opacity: 1;
}

.hospital-logo:hover {
	transform: translateY(-8px) scale(1.05);
	border-color: var(--primary);
	box-shadow: var(--shadow);
}

.hospital-name {
	font-size: 1.3rem;
	font-weight: 700;
	background: linear-gradient(135deg, var(--dark-text), var(--primary));
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
	transition: var(--transition);
}

.hospital-logo:hover .hospital-name {
	background: linear-gradient(135deg, var(--primary), var(--accent));
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	background-clip: text;
}

.featured-ceo-testimonial {
	background: linear-gradient(135deg, var(--primary), var(--accent));
	color: var(--white);
	border-radius: var(--border-radius-lg);
	padding: 60px;
	margin-top: 80px;
	position: relative;
	overflow: hidden;
	text-align: center;
}

.featured-ceo-testimonial::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background:
		url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.1' fill-rule='evenodd'/%3E%3C/svg%3E");
	opacity: 0.3;
}

.ceo-content {
	position: relative;
	z-index: 1;
	max-width: 800px;
	margin: 0 auto;
}

.ceo-quote {
	font-size: 1.5rem;
	line-height: 1.8;
	margin-bottom: 40px;
	font-weight: 500;
	position: relative;
	padding: 0 40px;
}

.ceo-quote::before, .ceo-quote::after {
	content: '"';
	position: absolute;
	font-size: 80px;
	color: rgba(255, 255, 255, 0.3);
	font-family: serif;
	line-height: 1;
}

.ceo-quote::before {
	top: -20px;
	left: 0;
}

.ceo-quote::after {
	bottom: -60px;
	right: 0;
}

.ceo-info {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 20px;
	margin-top: 40px;
}

.ceo-avatar {
	width: 80px;
	height: 80px;
	border-radius: 50%;
	background: var(--white);
	display: flex;
	align-items: center;
	justify-content: center;
	color: var(--primary);
	font-size: 2rem;
	font-weight: 700;
	border: 3px solid var(--secondary);
}

.ceo-details h4 {
	color: var(--white);
	margin-bottom: 5px;
	font-size: 1.5rem;
}

.ceo-details p {
	color: rgba(255, 255, 255, 0.9);
	font-size: 1rem;
}

/* ===== CTA Section ===== */
.cta-section {
	background: var(--gradient-primary);
	color: var(--white);
	text-align: center;
	padding: 100px 0;
	position: relative;
	overflow: hidden;
}

.cta-section::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background:
		url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.1' fill-rule='evenodd'/%3E%3C/svg%3E");
	opacity: 0.3;
}

.cta-section h2 {
	color: var(--white);
	position: relative;
}

.cta-section h2::after {
	background: var(--secondary);
}

.cta-section p {
	max-width: 700px;
	margin: 0 auto 40px;
	font-size: 1.125rem;
	opacity: 0.9;
	line-height: 1.8;
	position: relative;
}

.cta-buttons {
	display: flex;
	gap: 20px;
	justify-content: center;
	flex-wrap: wrap;
}

/* ===== Footer ===== */
footer {
	background: #1a1a1a;
	color: var(--white);
	padding: 80px 0 30px;
	position: relative;
}

footer::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 4px;
	background: var(--gradient-primary);
}

.footer-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
	gap: 40px;
	margin-bottom: 50px;
}

.footer-col h3 {
	font-size: 1.25rem;
	margin-bottom: 25px;
	color: var(--white);
	position: relative;
	padding-bottom: 15px;
}

.footer-col h3::after {
	content: '';
	position: absolute;
	bottom: 0;
	left: 0;
	width: 40px;
	height: 3px;
	background: var(--primary);
}

.footer-links {
	list-style: none;
}

.footer-links li {
	margin-bottom: 12px;
}

.footer-links a {
	color: #bbb;
	text-decoration: none;
	transition: var(--transition);
	display: flex;
	align-items: center;
	gap: 10px;
}

.footer-links a:hover {
	color: var(--primary);
	padding-left: 5px;
}

.contact-info {
	list-style: none;
}

.contact-info li {
	display: flex;
	align-items: flex-start;
	gap: 15px;
	margin-bottom: 20px;
	color: #bbb;
}

.contact-info i {
	color: var(--primary);
	margin-top: 5px;
	font-size: 18px;
}

.social-links {
	display: flex;
	gap: 15px;
	margin-top: 25px;
}

.social-links a {
	width: 40px;
	height: 40px;
	background: rgba(255, 255, 255, 0.1);
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	color: var(--white);
	text-decoration: none;
	transition: var(--transition);
}

.social-links a:hover {
	background: var(--primary);
	transform: translateY(-3px);
}

.newsletter {
	margin-top: 20px;
}

.newsletter input {
	width: 100%;
	padding: 12px 20px;
	border: none;
	border-radius: 50px;
	background: rgba(255, 255, 255, 0.1);
	color: var(--white);
	margin-bottom: 10px;
}

.newsletter input::placeholder {
	color: rgba(255, 255, 255, 0.5);
}

.newsletter .btn {
	width: 100%;
	padding: 12px;
}

.copyright {
	text-align: center;
	padding-top: 30px;
	border-top: 1px solid #333;
	color: #888;
	font-size: 0.875rem;
}

/* ===== Scroll to Top ===== */
.scroll-top {
	position: fixed;
	bottom: 30px;
	right: 30px;
	width: 50px;
	height: 50px;
	background: var(--gradient-primary);
	color: var(--white);
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	transition: var(--transition);
	opacity: 0;
	visibility: hidden;
	z-index: 999;
	box-shadow: var(--shadow);
}

.scroll-top.show {
	opacity: 1;
	visibility: visible;
}

.scroll-top:hover {
	transform: translateY(-5px);
	box-shadow: var(--shadow-heavy);
}

/* ===== Animations ===== */
@
keyframes fadeInUp {from { opacity:0;
	transform: translateY(30px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes fadeIn {from { opacity:0;
	
}

to {
	opacity: 1;
}

}
@
keyframes pulse { 0%, 100% {
	transform: scale(1);
}

50
%
{
transform
:
scale(
1.05
);
}
}
.animate-fade-in-up {
	animation: fadeInUp 0.6s ease-out;
}

.animate-delay-1 {
	animation-delay: 0.2s;
	animation-fill-mode: both;
}

.animate-delay-2 {
	animation-delay: 0.4s;
	animation-fill-mode: both;
}

.pulse-animation {
	animation: pulse 2s infinite;
}

/* ===== Responsive ===== */
@media ( max-width : 1200px) {
	h2 {
		font-size: 2.25rem;
	}
	.testimonials-header h2 {
		font-size: 2.8rem;
	}
}

@media ( max-width : 992px) {
	.hero-text h1 {
		font-size: 3rem;
	}
	.feature-cards {
		grid-template-columns: repeat(2, 1fr);
	}
	.process-step {
		flex-direction: column;
		text-align: center;
	}
	.testimonials-header h2 {
		font-size: 2.5rem;
	}
	.hospital-logos {
		gap: 30px;
	}
	.hospital-logo {
		width: 140px;
		height: 70px;
	}
	.featured-ceo-testimonial {
		padding: 40px 30px;
	}
	.ceo-quote {
		font-size: 1.25rem;
		padding: 0 20px;
	}
	.slide-nav {
		padding: 0 20px;
	}
	.nav-arrow {
		width: 50px;
		height: 50px;
	}
}

@media ( max-width : 768px) {
	.mobile-menu-btn {
		display: block;
	}
	.main-nav {
		position: fixed;
		top: 90px;
		left: 0;
		width: 100%;
		background: var(--white);
		padding: 20px;
		box-shadow: var(--shadow-heavy);
		transform: translateY(-100%);
		opacity: 0;
		visibility: hidden;
		transition: var(--transition);
		border-radius: 0 0 var(--border-radius) var(--border-radius);
	}
	.main-nav.active {
		transform: translateY(0);
		opacity: 1;
		visibility: visible;
	}
	.main-nav ul {
		flex-direction: column;
		gap: 0;
	}
	.main-nav ul li {
		width: 100%;
	}
	.main-nav ul li a {
		padding: 15px;
		border-bottom: 1px solid rgba(65, 191, 193, 0.1);
		justify-content: center;
	}
	.main-nav ul li a::after {
		display: none;
	}
	.hero-section {
		min-height: 600px;
	}
	.hero-text h1 {
		font-size: 2.25rem;
	}
	.hero-description {
		font-size: 1.125rem;
	}
	.hero-stats {
		justify-content: center;
	}
	.feature-cards, .module-grid, .tech-grid {
		grid-template-columns: 1fr;
	}
	.cta-buttons {
		flex-direction: column;
		align-items: center;
	}
	section {
		padding: 80px 0;
	}
	.testimonials-header h2 {
		font-size: 2.2rem;
	}
	.section-tagline {
		font-size: 1.125rem;
		padding: 20px 40px;
	}
	.impressive-stats {
		grid-template-columns: repeat(2, 1fr);
		gap: 20px;
	}
	.stat-number {
		font-size: 2.5rem;
	}
	.hospital-logos {
		gap: 20px;
	}
	.hospital-logo {
		width: 120px;
		height: 60px;
	}
	.featured-hospitals {
		padding: 40px 20px;
	}
	.nav-arrow {
		display: none;
	}
	.hero-search {
		position: relative;
		top: auto;
		right: auto;
		width: 100%;
		margin-top: 2rem;
	}
	.hero-buttons {
		flex-direction: column;
		align-items: flex-start;
	}
}

@media ( max-width : 576px) {
	.hero-text h1 {
		font-size: 2rem;
	}
	.hero-description {
		font-size: 1rem;
	}
	.hero-stats {
		flex-direction: column;
		gap: 1.5rem;
	}
	.hero-btn {
		padding: 15px 30px;
		font-size: 0.9rem;
	}
	.module-tabs {
		flex-direction: column;
		align-items: center;
	}
	.module-tab {
		width: 100%;
		text-align: center;
	}
	.testimonials-header h2 {
		font-size: 1.8rem;
	}
	.trusted-badge {
		padding: 10px 20px;
		font-size: 0.75rem;
	}
	.testimonial-card {
		padding: 25px;
	}
	.testimonial-text {
		font-size: 1rem;
	}
	.impressive-stats {
		grid-template-columns: 1fr;
	}
	.stat-number {
		font-size: 2.5rem;
	}
	.hospital-logo {
		width: 100px;
		height: 50px;
	}
	.hospital-name {
		font-size: 1rem;
	}
}
/* Common dropdown parent */
.main-nav li.has-submenu {
	position: relative;
}

/* First dropdown: Product Overview */
.main-nav>ul>li.has-submenu>ul.submenu {
	display: none;
	position: absolute;
	top: 100%;
	left: 0;
	min-width: 260px;
	background: #fff;
	padding: 8px 0;
	margin: 0;
	list-style: none;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .15);
	border-radius: 6px;
	z-index: 9999;
}

/* Second dropdown: OPD submenu */
.main-nav ul.submenu li.has-submenu>ul.submenu {
	display: none;
	position: absolute;
	top: 0;
	left: 100%;
	min-width: 230px;
	background: #fff;
	padding: 8px 0;
	margin: 0;
	list-style: none;
	box-shadow: 0 5px 15px rgba(0, 0, 0, .15);
	border-radius: 6px;
	z-index: 10000;
}

/* Open dropdown only when clicked */
.main-nav li.has-submenu.active>ul.submenu {
	display: block !important;
}

/* Dropdown links */
.main-nav ul.submenu li {
	display: block;
	width: 100%;
}

.main-nav ul.submenu li a {
	display: block;
	padding: 10px 15px;
	color: #333;
	white-space: nowrap;
	text-decoration: none;
}

.main-nav ul.submenu li a:hover {
	background: #e0f2f1;
	color: #008b8b;
}

/* Prevent dropdown clipping */
.main-header, .header-container, .main-nav {
	overflow: visible;
}

.main .page {
	scroll-margin-top: 100px;
}

.submenu a.selected-menu {
	background: #e8f3ff !important;
	color: #0877c9 !important;
	font-weight: 700;
}

/* ===== MAIN CONTENT ===== */
.main {
    min-height: 10;
    height: auto;
    padding: 0;
    margin: 0;
    background: #f4f7fb;
    box-sizing: border-box;
}

/* ===== PAGE CONTAINER ===== */
.main .page {
	display: none;
	max-width: 1450px;
	margin: 0 auto;
	animation: fadeIn 0.35s ease-in-out;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(10px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* ===== PAGE TITLE ===== */
.page-title {
	font-size: 27px;
	font-weight: 700;
	color: #183b65;
	margin: 0 0 28px;
	padding: 0 0 15px;
	border-bottom: 2px solid #e2eaf3;
	position: relative;
}

.page-title:after {
	content: "";
	position: absolute;
	bottom: -2px;
	left: 0;
	width: 65px;
	height: 3px;
	background: #1685d4;
	border-radius: 5px;
}

/* ===== FEATURE SECTION CARD ===== */
.main .section {
	background: #ffffff;
	border: 1px solid #e5ebf2;
	border-radius: 12px;
	margin-bottom: 25px;
	overflow: hidden;
	box-shadow: 0 3px 12px rgba(30, 60, 90, 0.06);
	transition: box-shadow 0.25s ease, transform 0.25s ease;
}

.main .section:hover {
	box-shadow: 0 7px 20px rgba(30, 60, 90, 0.10);
	transform: translateY(-2px);
}

/* ===== SECTION HEADER ===== */
.section-header {
	background: #edf5fc;
	color: #174d7a;
	font-size: 17px;
	font-weight: 700;
	padding: 16px 22px;
	border-bottom: 1px solid #dce9f5;
	border-left: 4px solid #1685d4;
}

/* ===== SECTION DESCRIPTION ===== */
.section-list {
	padding: 15px 25px 5px 45px;
	margin: 0;
	color: #526477;
	font-size: 14px;
	line-height: 1.7;
}

.section-list li {
	padding-left: 5px;
	margin-bottom: 5px;
}

/* ===== IMAGE CONTENT ===== */
.section-content {
	padding: 22px;
	background: #ffffff;
}

.section-content.text-center {
	text-align: center;
}

.section-content img {
	display: block;
	max-width: 100%;
	height: auto;
	margin: 0 auto;
	border: 1px solid #e4eaf1;
	border-radius: 8px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

/* ===== DIVIDER ===== */
.main .divider {
	height: 1px;
	background: #e5ebf2;
	margin: 25px 5px;
}

/* ===== RESPONSIVE DESIGN ===== */
@media ( max-width : 768px) {
	.main {
		padding: 18px 12px;
	}
	.page-title {
		font-size: 22px;
	}
	.section-header {
		font-size: 15px;
		padding: 13px 15px;
	}
	.section-content {
		padding: 12px;
	}
	.section-list {
		padding-left: 35px;
		padding-right: 15px;
	}
}

.main-nav li.has-submenu {
	position: relative;
}

.main-nav li.has-submenu>.submenu {
	display: none;
}

.main-nav li.has-submenu.active>.submenu {
	display: block !important;
}




/* IPD PAGE */
.ipd-page {
    padding: 25px;
    background: #f3fafa;
    border-radius: 12px;
}

/* HEADER */
.ipd-page-header {
    display: flex;
    align-items: center;
    gap: 18px;
    padding: 25px;
    margin-bottom: 22px;
    background: #40E0D0;
    border-radius: 12px;
    color: #003B5C;
}

.ipd-header-icon {
    width: 65px;
    height: 65px;
    min-width: 65px;
    background: rgba(255,255,255,0.65);
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 30px;
}

.ipd-page-header h2 {
    margin: 0 0 7px;
    font-size: 25px;
    font-weight: 700;
}

.ipd-page-header p {
    margin: 0;
    font-size: 14px;
    line-height: 1.6;
}

/* INTRO CARD */
.ipd-intro-card {
    background: #ffffff;
    padding: 22px;
    border-radius: 12px;
    border: 1px solid #e0eeee;
    margin-bottom: 22px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.04);
}

.ipd-intro-heading {
    display: flex;
    align-items: center;
    gap: 10px;
    color: #087d85;
}

.ipd-intro-heading i {
    font-size: 21px;
}

.ipd-intro-heading h3 {
    margin: 0;
    font-size: 18px;
}

.ipd-intro-card p {
    color: #607080;
    font-size: 14px;
    line-height: 1.8;
    margin: 12px 0 0;
}

/* SECTION CARD */
.ipd-section-card {
    background: #ffffff;
    border-radius: 12px;
    padding: 22px;
    margin-bottom: 22px;
    border: 1px solid #e1ebed;
    box-shadow: 0 3px 12px rgba(0,0,0,0.045);
    transition: transform 0.25s ease, box-shadow 0.25s ease;
}

.ipd-section-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 7px 20px rgba(0,0,0,0.09);
}

/* SECTION HEADING */
.ipd-section-heading {
    display: flex;
    align-items: center;
    gap: 15px;
    padding-bottom: 15px;
    border-bottom: 1px solid #e8eeee;
}

.ipd-number {
    width: 42px;
    height: 42px;
    min-width: 42px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #40E0D0;
    color: #003B5C;
    border-radius: 10px;
    font-weight: 700;
    font-size: 14px;
}

.ipd-section-heading h3 {
    margin: 0;
    color: #174765;
    font-size: 18px;
    font-weight: 700;
}

.ipd-section-heading h3 i {
    color: #079c9c;
    margin-right: 7px;
}

.ipd-section-heading p {
    margin: 5px 0 0;
    color: #82909d;
    font-size: 13px;
}

/* FEATURE LIST */
.ipd-feature-list {
    margin: 15px 0;
    padding-left: 25px;
    color: #526575;
    font-size: 14px;
    line-height: 1.9;
}

.ipd-feature-list li {
    padding-left: 5px;
    margin-bottom: 4px;
}

.ipd-feature-list li::marker {
    color: #079c9c;
}

/* IMAGE */
.ipd-image-container {
    margin-top: 18px;
    padding: 15px;
    background: #f7fbfb;
    border: 1px solid #e5eeee;
    border-radius: 10px;
    text-align: center;
}

.ipd-image-container img {
    display: block;
    max-width: 100%;
    width: auto;
    height: auto;
    max-height: 650px;
    margin: 0 auto;
    object-fit: contain;
    border-radius: 6px;
}

/* FOOTER */
.ipd-footer {
    text-align: center;
    padding: 22px 10px;
    margin-top: 25px;
    color: #7a8b94;
    font-size: 12px;
    border-top: 1px solid #dce9e9;
}

/* MOBILE */
@media (max-width: 768px) {
    .ipd-page {
        padding: 12px;
    }

    .ipd-page-header {
        padding: 18px;
        gap: 12px;
    }

    .ipd-header-icon {
        width: 48px;
        height: 48px;
        min-width: 48px;
        font-size: 23px;
    }

    .ipd-page-header h2 {
        font-size: 20px;
    }

    .ipd-page-header p {
        font-size: 12px;
    }

    .ipd-section-card {
        padding: 15px;
    }

    .ipd-section-heading h3 {
        font-size: 16px;
    }

    .ipd-image-container {
        padding: 8px;
    }
}




/* ==============================
   OT PAGE
============================== */

.ot-page {
    background: #f3fafa;
    padding: 25px;
    border-radius: 12px;
}

/* Page Header */
.ot-page-header {
    display: flex;
    align-items: center;
    gap: 18px;
    background: #40E0D0;
    padding: 25px 30px;
    border-radius: 12px;
    margin-bottom: 25px;
    color: #003B5C;
}

.ot-header-icon {
    width: 60px;
    height: 60px;
    min-width: 60px;
    border-radius: 50%;
    background: #ffffff;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 27px;
    color: #003B5C;
}

.ot-page-header h2 {
    margin: 0;
    font-size: 25px;
    font-weight: 700;
}

.ot-page-header p {
    margin: 6px 0 0;
    font-size: 14px;
}

/* Introduction Card */
.ot-intro-card {
    background: #ffffff;
    padding: 22px 25px;
    border-radius: 12px;
    margin-bottom: 25px;
    border-left: 5px solid #40E0D0;
    box-shadow: 0 3px 12px rgba(0, 59, 92, 0.07);
}

.ot-intro-heading {
    color: #003B5C;
    font-size: 19px;
    margin: 0 0 12px;
}

.ot-intro-heading i {
    margin-right: 8px;
    color: #009f9a;
}

.ot-intro-card p {
    color: #596b75;
    font-size: 15px;
    line-height: 1.7;
    margin: 0;
}

/* Feature Section Cards */
.ot-section-card {
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    margin-bottom: 25px;
    box-shadow: 0 3px 14px rgba(0, 59, 92, 0.07);
    border: 1px solid #e5eeee;
    transition: transform 0.25s ease, box-shadow 0.25s ease;
}

.ot-section-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 7px 20px rgba(0, 59, 92, 0.12);
}

/* Section Heading */
.ot-section-heading {
    display: flex;
    align-items: center;
    gap: 13px;
    margin-bottom: 15px;
}

.ot-number {
    width: 42px;
    height: 42px;
    min-width: 42px;
    border-radius: 10px;
    background: #40E0D0;
    color: #003B5C;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 15px;
    font-weight: 700;
}

.ot-section-heading h3 {
    color: #003B5C;
    font-size: 19px;
    margin: 0;
    font-weight: 700;
}

.ot-section-heading h3 i {
    color: #009f9a;
    margin-right: 7px;
}

/* Feature List */
.ot-feature-list {
    padding-left: 25px;
    margin: 12px 0 20px;
    color: #596b75;
    line-height: 1.9;
    font-size: 15px;
}

.ot-feature-list li {
    padding-left: 5px;
}

/* Image Container */
.ot-image-container {
    width: 100%;
    background: #f8fbfb;
    padding: 15px;
    border-radius: 10px;
    border: 1px solid #e5eeee;
    text-align: center;
    overflow: hidden;
}

.ot-image-container img {
    max-width: 100%;
    max-height: 650px;
    height: auto;
    object-fit: contain;
    border-radius: 6px;
    display: block;
    margin: 0 auto;
}

/* Footer */
.ot-footer {
    text-align: center;
    font-size: 11px;
    color: #71818a;
    margin-top: 35px;
    padding: 20px;
}

/* Responsive */
@media (max-width: 768px) {
    .ot-page {
        padding: 12px;
    }

    .ot-page-header {
        padding: 18px;
    }

    .ot-page-header h2 {
        font-size: 20px;
    }

    .ot-section-card {
        padding: 17px;
    }

    .ot-section-heading h3 {
        font-size: 16px;
    }

    .ot-image-container {
        padding: 8px;
    }
}


</style>



</head>

<body>
	<!-- ===== Main Header ===== -->
	<header class="main-header" id="mainHeader">
		<div class="container header-container">
			<a href="#home" class="main-logo">

				<div class="main-logo-text">
					<img src="views/images/Manas_Yuvicare_Teal_Logo.png" height="50"
						width="150" style="background-color: white;">
				</div>
			</a>

			<button class="mobile-menu-btn" id="mobileMenuBtn">
				<i class="fas fa-bars"></i>
			</button>

			<nav class="main-nav" id="mainNav">
				<ul>
					<li><a href="${pageContext.request.contextPath}/home"
						class="active"> <i class="fas fa-home"></i> HOME
					</a></li>
					<li><a href="${pageContext.request.contextPath}/aboutus">
							<i class="fas fa-cogs"></i> ABOUT US
					</a></li>
					<li><a href="${pageContext.request.contextPath}/aboutproduct">
							<i class="fas fa-th-large"></i> ABOUT PRODUCT
					</a></li>


				
<!-- Product Overview -->
<li class="has-submenu">
    <a href="#" onclick="toggleSubmenu(event, this)">
        <i class="fas fa-th-large"></i>
        PRODUCT OVERVIEW
        <i class="fa fa-chevron-down"></i>
    </a>

    <!-- Product Overview Dropdown -->
    <ul class="submenu">
         <li><a href="#" onclick="showPage('main-dashboard'); return false;" >Main Dashboard</a>
        <!-- OPD Dropdown -->
        <li class="has-submenu">
            <a href="#" onclick="toggleSubmenu(event, this)">
                OPD (Out-Patient Department)
                <i class="fa fa-chevron-down"></i>
            </a>

            <ul class="submenu">
                <li><a href="#" onclick="showPage('opd-dashboard'); return false;">OPD</a></li>
                <li><a href="#" onclick="showPage('appointment'); return false;">Appointment Finder</a></li>
                <li><a href="#" onclick="showPage('vaccination'); return false;">Vaccination</a></li>
                <li><a href="#" onclick="showPage('prescription'); return false;">Prescription</a></li>
                <li><a href="#" onclick="showPage('emr'); return false;">EMR</a></li>
                <li><a href="#" onclick="showPage('tele-medicine'); return false;">Tele-Medicine</a></li>
            </ul>
        </li>

<!-- IPD Dropdown -->
<li class="has-submenu">
    <a href="#" onclick="toggleSubmenu(event, this)">
        IPD (In-Patient Department)
        <i class="fa fa-chevron-down"></i>
    </a>

    <ul class="submenu">
        <li>
            <a href="#" onclick="showPage('ipd-dashboard'); return false;">
                IPD Dashboard
            </a>
        </li>

        <li>
            <a href="#" onclick="showPage('operation-theatre'); return false;">
                OT (Operation Theatre)
            </a>
        </li>

        <li>
            <a href="#" onclick="showPage('casualty'); return false;">
                Casualty
            </a>
        </li>

        <li>
            <a href="#" onclick="showPage('visiting-consultant'); return false;">
                Visiting Consultant
            </a>
        </li>

        <li>
            <a href="#" onclick="showPage('ipd-emr'); return false;">
                EMR
            </a>
        </li>

        <li>
            <a href="#" onclick="showPage('discharge'); return false;">
                Discharge
            </a>
        </li>
    </ul>
</li>


<li class="has-submenu">
    <a href="#" onclick="toggleSubmenu(event, this)">
        Investigation
        <i class="fa fa-chevron-down"></i>
    </a>

    <ul class="submenu">
        <li>
            <a href="#" onclick="showPage('investigation'); return false;">
                <i class="fa fa-flask"></i>
                Investigation
            </a>
        </li>
        <li>
            <a href="#" onclick="showPage('analytics'); return false;">
                <i class="fa fa-chart-line"></i>
                Analytics
            </a>
        </li>
        <li>
            <a href="#" onclick="showPage('pacs'); return false;">
                <i class="fa fa-x-ray"></i>
                PACS
            </a>
        </li>
    </ul>
</li>



<li class="has-submenu">
    <a href="javascript:void(0);" onclick="toggleSubmenu(event, this)">
        <span>
            <!-- <i class="fas fa-clinic-medical"></i> -->
            Store & Pharmacy
        </span>
        <i class="fa fa-chevron-down submenu-arrow"></i>
    </a>

    <ul class="submenu">
        <li>
            <a href="javascript:void(0);" onclick="showPage('inventory')">
                <i class="fas fa-boxes"></i>
                Inventory
            </a>
        </li>

        <li>
            <a href="javascript:void(0);" onclick="showPage('pharmacy')">
                <i class="fas fa-pills"></i>
                Pharmacy
            </a>
        </li>

        <li>
            <a href="javascript:void(0);" onclick="showPage('indent')">
                <i class="fas fa-file-invoice"></i>
                Indent Management
            </a>
        </li>
    </ul>
</li>


<!-- Account Section -->
<li class="has-submenu">
    <a href="javascript:void(0)" onclick="toggleSubmenu(event, this)">
       <!--  <i class="fas fa-wallet"></i> -->
        <span>Account</span>
        <i class="fa fa-chevron-down submenu-arrow"></i>
    </a>

    <ul class="submenu">
        <li>
            <a href="javascript:void(0)" onclick="showPage('account')">
                <i class="fas fa-chart-pie"></i>
                Account
            </a>
        </li>

        <li>
            <a href="javascript:void(0)" onclick="showPage('refund_request')">
                <i class="fas fa-undo-alt"></i>
                Refund Request Dashboard
            </a>
        </li>

        <li>
            <a href="javascript:void(0)" onclick="showPage('discount_request')">
                <i class="fas fa-tags"></i>
                Discount Request Dashboard
            </a>
        </li>

        <li>
            <a href="javascript:void(0)" onclick="showPage('tpa')">
                <i class="fas fa-handshake"></i>
                TPA Management
            </a>
        </li>
    </ul>
</li>

    </ul>
</li>


					<li><a href="${pageContext.request.contextPath}/contactus">
							<i class="fas fa-users"></i>CONTACT US
					</a></li>
				</ul>
			</nav>
		</div>
	</header>

	<!-- ===== Hero Section with Paginated Images ===== -->
	<section class="hero-section" id="home">
		<!-- Search Bar -->
		<div class="hero-search">
			<div class="search-box">
				<input type="text" placeholder="Search features, modules, help...">
				<button>
					<i class="fas fa-search"></i>
				</button>
			</div>
		</div>

		<!-- Slideshow Images -->
		<div class="hero-slideshow">
			<div class="hero-slide slide-1 active"></div>
			<div class="hero-slide slide-2"></div>
			<div class="hero-slide slide-3"></div>
			<div class="hero-slide slide-4"></div>
			<div class="hero-slide slide-5"></div>
		</div>

		<!-- Navigation Arrows -->
		<div class="slide-nav">
			<button class="nav-arrow prev-arrow">
				<i class="fas fa-chevron-left"></i>
			</button>
			<button class="nav-arrow next-arrow">
				<i class="fas fa-chevron-right"></i>
			</button>
		</div>

		<!-- Content -->
		<div class="container">
			<div class="hero-content">
				<div class="hero-text">
					<h1>
						Complete Hospital <span>Information Management</span> System
					</h1>

					<p class="hero-description">YUVICARE is a comprehensive HIMS
						solution that integrates all hospital operations - from patient
						registration to billing, pharmacy to lab, and everything in
						between. Streamline your healthcare delivery with our
						state-of-the-art platform.</p>

					<div class="hero-buttons">
						<a href="#contact" class="hero-btn btn-primary pulse-animation">
							<i class="fas fa-play-circle"></i> Request Free Demo
						</a> <a href="#features" class="hero-btn btn-secondary"> <i
							class="fas fa-search"></i> Explore Features
						</a>
					</div>

					<div class="hero-stats">
						<div class="stat-item">
							<span class="stat-number">500+</span> <span class="stat-label">Hospitals</span>
						</div>
						<div class="stat-item">
							<span class="stat-number">40+</span> <span class="stat-label">Modules</span>
						</div>
						<div class="stat-item">
							<span class="stat-number">99.9%</span> <span class="stat-label">Uptime</span>
						</div>
						<div class="stat-item">
							<span class="stat-number">24/7</span> <span class="stat-label">Support</span>
						</div>
					</div>
				</div>
			</div>
		</div>

		<!-- Pagination Dots -->
		<div class="slide-pagination">
			<div class="slide-dot active" data-slide="0"></div>
			<div class="slide-dot" data-slide="1"></div>
			<div class="slide-dot" data-slide="2"></div>
			<div class="slide-dot" data-slide="3"></div>
			<div class="slide-dot" data-slide="4"></div>
		</div>
	</section>

	<!-- ===== Features Section ===== -->
	<section class="features" id="features">
		<div class="features-bg"></div>
		<div class="container">
			<div class="section-header">
				<span class="tag">Why Choose Manas-Yuvicare</span>
				<h2>Enterprise-Grade Hospital Management</h2>
				<p class="section-subtitle">Our platform is designed to handle
					the complexity of modern healthcare institutions while maintaining
					simplicity of use.</p>
			</div>

			<div class="feature-cards">
				<div class="feature-card animate-fade-in-up">
					<div class="feature-icon">
						<i class="fas fa-shield-alt"></i>
					</div>
					<h3>NABH Compliant</h3>
					<p>Built-in workflows and documentation tools to help you
						achieve and maintain NABH accreditation with ease.</p>
					<a href="#" class="feature-link">Learn more <i
						class="fas fa-arrow-right"></i></a>
				</div>

				<div class="feature-card animate-fade-in-up animate-delay-1">
					<div class="feature-icon">
						<i class="fas fa-brain"></i>
					</div>
					<h3>AI-Powered Analytics</h3>
					<p>Predictive analytics and intelligent insights to optimize
						bed utilization, staff allocation, and resource planning.</p>
					<a href="#" class="feature-link">Learn more <i
						class="fas fa-arrow-right"></i></a>
				</div>

				<div class="feature-card animate-fade-in-up animate-delay-2">
					<div class="feature-icon">
						<i class="fas fa-mobile-alt"></i>
					</div>
					<h3>Mobile First Design</h3>
					<p>Access patient records, manage schedules, and monitor
						operations from any device, anywhere with our responsive design.</p>
					<a href="#" class="feature-link">Learn more <i
						class="fas fa-arrow-right"></i></a>
				</div>

				<div class="feature-card animate-fade-in-up">
					<div class="feature-icon">
						<i class="fas fa-bolt"></i>
					</div>
					<h3>Seamless Integration</h3>
					<p>All modules work together seamlessly, eliminating data silos
						and ensuring smooth information flow across departments.</p>
					<a href="#" class="feature-link">Learn more <i
						class="fas fa-arrow-right"></i></a>
				</div>

				<div class="feature-card animate-fade-in-up animate-delay-1">
					<div class="feature-icon">
						<i class="fas fa-cloud"></i>
					</div>
					<h3>Cloud & On-Premise</h3>
					<p>Flexible deployment options - secure cloud hosting or
						on-premise installation based on your hospital's needs.</p>
					<a href="#" class="feature-link">Learn more <i
						class="fas fa-arrow-right"></i></a>
				</div>

				<div class="feature-card animate-fade-in-up animate-delay-2">
					<div class="feature-icon">
						<i class="fas fa-lock"></i>
					</div>
					<h3>Military-Grade Security</h3>
					<p>HIPAA compliant with end-to-end encryption, audit trails,
						and role-based access control to protect sensitive data.</p>
					<a href="#" class="feature-link">Learn more <i
						class="fas fa-arrow-right"></i></a>
				</div>
			</div>
		</div>
	</section>

	<!-- ===== Modules Section ===== -->
	<section class="modules" id="modules">
		<div class="modules-bg"></div>
		<div class="container">
			<div class="section-header">
				<span class="tag">Complete Solution</span>
				<h2>40+ Integrated Modules</h2>
				<p class="section-subtitle">Comprehensive coverage of all
					hospital departments and functions in one unified platform.</p>
			</div>

			<div class="module-tabs">
				<div class="module-tab active" data-tab="clinical">Clinical
					Management</div>
				<div class="module-tab" data-tab="administrative">Administrative</div>
				<div class="module-tab" data-tab="financial">Financial &
					Billing</div>
				<div class="module-tab" data-tab="ancillary">Ancillary
					Services</div>
			</div>

			<div id="clinical" class="module-content active">
				<div class="module-grid">
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-user-md"></i>
						</div>
						<div class="module-info">
							<h4>OPD Management</h4>
							<p>Appointment scheduling, patient registration, queue
								management, and doctor consultation</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-procedures"></i>
						</div>
						<div class="module-info">
							<h4>IPD Management</h4>
							<p>Bed management, admission, discharge, transfer workflows,
								and inpatient care</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-file-medical-alt"></i>
						</div>
						<div class="module-info">
							<h4>Electronic Medical Records</h4>
							<p>Complete patient history, digital records, clinical
								documentation, and e-prescription</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-video"></i>
						</div>
						<div class="module-info">
							<h4>Tele-Consultation</h4>
							<p>Virtual appointments, remote monitoring, video
								consultations, and digital prescriptions</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-user-nurse"></i>
						</div>
						<div class="module-info">
							<h4>Nursing Module</h4>
							<p>Nursing care plans, medication administration, vital
								tracking, and shift management</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-prescription"></i>
						</div>
						<div class="module-info">
							<h4>e-Prescription</h4>
							<p>Digital prescriptions, drug interaction alerts, pharmacy
								integration, and refill management</p>
						</div>
					</div>
				</div>
			</div>

			<div id="administrative" class="module-content">
				<div class="module-grid">
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-users-cog"></i>
						</div>
						<div class="module-info">
							<h4>HR & Payroll</h4>
							<p>Staff management, attendance, payroll, performance
								tracking, and training records</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-warehouse"></i>
						</div>
						<div class="module-info">
							<h4>Inventory Management</h4>
							<p>Stock control, purchase orders, suppliers, expiry
								tracking, and consumption analysis</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-ambulance"></i>
						</div>
						<div class="module-info">
							<h4>Asset Management</h4>
							<p>Medical equipment tracking, maintenance schedules,
								calibration records, and depreciation</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-tasks"></i>
						</div>
						<div class="module-info">
							<h4>Quality Management</h4>
							<p>NABH compliance, audits, quality indicators, incident
								reporting, and corrective actions</p>
						</div>
					</div>
				</div>
			</div>

			<div id="financial" class="module-content">
				<div class="module-grid">
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-money-bill-wave"></i>
						</div>
						<div class="module-info">
							<h4>Billing & Invoicing</h4>
							<p>Patient billing, insurance claims, TPA integration,
								package management, and discounts</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-chart-pie"></i>
						</div>
						<div class="module-info">
							<h4>Financial Accounting</h4>
							<p>General ledger, accounts payable/receivable, financial
								reporting, and budget management</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-file-invoice-dollar"></i>
						</div>
						<div class="module-info">
							<h4>Cost Analysis</h4>
							<p>Departmental costing, profitability analysis, revenue
								cycle management, and KPI tracking</p>
						</div>
					</div>
				</div>
			</div>

			<div id="ancillary" class="module-content">
				<div class="module-grid">
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-pills"></i>
						</div>
						<div class="module-info">
							<h4>Pharmacy</h4>
							<p>Inventory management, dispensing, billing, drug
								interaction alerts, and prescription tracking</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-flask"></i>
						</div>
						<div class="module-info">
							<h4>Laboratory</h4>
							<p>LIS integration, test management, results reporting, QC,
								and sample tracking</p>
						</div>
					</div>
					<div class="module-item">
						<div class="module-icon">
							<i class="fas fa-x-ray"></i>
						</div>
						<div class="module-info">
							<h4>Radiology</h4>
							<p>RIS/PACS integration, image management, reporting, and
								diagnostic workflow</p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- ===== Technology Section ===== -->
	<section class="technology" id="technology">
		<div class="tech-bg"></div>
		<div class="container">
			<div class="section-header">
				<span class="tag">Technology Stack</span>
				<h2>Built on Modern Technology</h2>
				<p class="section-subtitle">Our platform leverages cutting-edge
					technologies to deliver performance, security, and scalability.</p>
			</div>

			<div class="tech-grid">
				<div class="tech-card animate-fade-in-up">
					<div class="tech-icon">
						<i class="fas fa-cloud"></i>
					</div>
					<h3>Cloud Architecture</h3>
					<p>AWS & Azure powered cloud infrastructure with auto-scaling
						and 99.9% uptime SLA</p>
				</div>

				<div class="tech-card animate-fade-in-up animate-delay-1">
					<div class="tech-icon">
						<i class="fas fa-database"></i>
					</div>
					<h3>Advanced Database</h3>
					<p>PostgreSQL with Redis caching for high performance and data
						integrity</p>
				</div>

				<div class="tech-card animate-fade-in-up animate-delay-2">
					<div class="tech-icon">
						<i class="fas fa-shield-alt"></i>
					</div>
					<h3>Bank-Level Security</h3>
					<p>End-to-end encryption, HIPAA compliance, and regular
						security audits</p>
				</div>

				<div class="tech-card animate-fade-in-up">
					<div class="tech-icon">
						<i class="fas fa-robot"></i>
					</div>
					<h3>AI & ML Integration</h3>
					<p>Predictive analytics for bed management, patient flow, and
						resource optimization</p>
				</div>
			</div>
		</div>
	</section>

	<!-- ===== Process Section ===== -->
	<section class="process" id="process">
		<div class="process-bg"></div>
		<div class="container">
			<div class="section-header">
				<span class="tag">Implementation</span>
				<h2>Seamless Implementation Process</h2>
				<p class="section-subtitle">Our structured implementation
					approach ensures smooth transition and minimal disruption to your
					hospital operations.</p>
			</div>

			<div class="process-steps">
				<div class="process-step animate-fade-in-up">
					<div class="step-number">1</div>
					<div>
						<h3>Needs Assessment</h3>
						<p>Comprehensive analysis of your hospital's workflow,
							requirements, and customization needs</p>
					</div>
				</div>

				<div class="process-step animate-fade-in-up animate-delay-1">
					<div class="step-number">2</div>
					<div>
						<h3>Customization</h3>
						<p>Tailoring the system to match your hospital's specific
							processes, workflows, and branding</p>
					</div>
				</div>

				<div class="process-step animate-fade-in-up animate-delay-2">
					<div class="step-number">3</div>
					<div>
						<h3>Training & Onboarding</h3>
						<p>Comprehensive training for all staff members, departments,
							and administrators</p>
					</div>
				</div>

				<div class="process-step animate-fade-in-up">
					<div class="step-number">4</div>
					<div>
						<h3>Go-Live Support</h3>
						<p>24/7 support during implementation and dedicated assistance
							for post-deployment</p>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- ===== Testimonials Section ===== -->
	<section class="testimonials" id="testimonials" hidden="hidden">
		<div class="container">
			<div class="testimonials-header animate-fade-in-up">
				<div class="trusted-badge pulse-animation">
					<i class="fas fa-award"></i> TRUSTED BY HEALTHCARE LEADERS
					NATIONWIDE
				</div>

				<h2>Trusted by Healthcare Leaders</h2>

				<p class="section-tagline">Join 500+ premier hospitals and
					healthcare institutions across India that have revolutionized their
					operations with YUVICARE's intelligent hospital management
					platform.</p>
			</div>

			<div class="testimonials-grid">
				<div class="testimonial-card animate-fade-in-up">
					<div class="testimonial-rating">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>

					<p class="testimonial-text">"YUVICARE transformed our
						hospital's efficiency by 60%. The seamless integration between
						departments and real-time analytics dashboard gave us
						unprecedented control over operations and patient care."</p>

					<div class="testimonial-author">
						<div class="author-avatar">DR</div>
						<div class="author-info">
							<h4>Dr. Rajesh Verma</h4>
							<div class="author-title">Medical Director</div>
							<div class="author-hospital">
								<i class="fas fa-hospital"></i> City General Hospital, Delhi
							</div>
						</div>
					</div>
				</div>

				<div class="testimonial-card animate-fade-in-up animate-delay-1">
					<div class="testimonial-rating">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>

					<p class="testimonial-text">"The NABH compliance module alone
						saved us 200+ hours of manual work. Our accreditation process was
						smoother than ever, and patient satisfaction scores improved by
						45% within 6 months."</p>

					<div class="testimonial-author">
						<div class="author-avatar">AS</div>
						<div class="author-info">
							<h4>Anita Sharma</h4>
							<div class="author-title">Hospital Administrator</div>
							<div class="author-hospital">
								<i class="fas fa-clinic-medical"></i> Sunshine Medical Center,
								Mumbai
							</div>
						</div>
					</div>
				</div>

				<div class="testimonial-card animate-fade-in-up animate-delay-2">
					<div class="testimonial-rating">
						<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i> <i class="fas fa-star"></i> <i
							class="fas fa-star"></i>
					</div>

					<p class="testimonial-text">"As a multi-specialty hospital, we
						needed a system that could handle complexity. YUVICARE delivered
						beyond expectations. Their 24/7 support team is exceptional."</p>

					<div class="testimonial-author">
						<div class="author-avatar">PK</div>
						<div class="author-info">
							<h4>Prof. Kumar</h4>
							<div class="author-title">CEO & Chief Surgeon</div>
							<div class="author-hospital">
								<i class="fas fa-heartbeat"></i> Metro Heart Institute,
								Bangalore
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="impressive-stats">
				<div class="stat-card animate-fade-in-up">
					<div class="stat-icon">
						<i class="fas fa-hospital"></i>
					</div>
					<div class="stat-number" data-target="500">0+</div>
					<div class="stat-label">Hospitals Trust Us</div>
				</div>

				<div class="stat-card animate-fade-in-up animate-delay-1">
					<div class="stat-icon">
						<i class="fas fa-user-md"></i>
					</div>
					<div class="stat-number" data-target="99.8">0%</div>
					<div class="stat-label">Client Satisfaction</div>
				</div>

				<div class="stat-card animate-fade-in-up animate-delay-2">
					<div class="stat-icon">
						<i class="fas fa-chart-line"></i>
					</div>
					<div class="stat-number" data-target="60">0%</div>
					<div class="stat-label">Avg. Efficiency Gain</div>
				</div>

				<div class="stat-card animate-fade-in-up">
					<div class="stat-icon">
						<i class="fas fa-clock"></i>
					</div>
					<div class="stat-number" data-target="24">0/7</div>
					<div class="stat-label">Support Availability</div>
				</div>
			</div>

			<div class="featured-hospitals animate-fade-in-up">
				<div class="hospitals-header">
					<h3>Trusted by India's Leading Hospitals</h3>
					<p>Join the growing network of premier healthcare institutions
						that rely on YUVICARE</p>
				</div>

				<div class="hospital-logos">
					<div class="hospital-logo">
						<div class="hospital-name">APOLLO</div>
					</div>
					<div class="hospital-logo">
						<div class="hospital-name">FORTIS</div>
					</div>
					<div class="hospital-logo">
						<div class="hospital-name">MAX</div>
					</div>
					<div class="hospital-logo">
						<div class="hospital-name">AIIMS</div>
					</div>
					<div class="hospital-logo">
						<div class="hospital-name">NARAYANA</div>
					</div>
					<div class="hospital-logo">
						<div class="hospital-name">KOKILABEN</div>
					</div>
				</div>
			</div>

			<div class="featured-ceo-testimonial animate-fade-in-up">
				<div class="ceo-content">
					<p class="ceo-quote">"YUVICARE isn't just software - it's a
						strategic partner in our journey towards healthcare excellence.
						Their platform reduced our patient wait times by 40% and increased
						operational efficiency by 65%. The ROI was evident within the
						first quarter."</p>

					<div class="ceo-info">
						<div class="ceo-avatar">SK</div>
						<div class="ceo-details">
							<h4>Dr. Sanjay Kapoor</h4>
							<p>Director, National Healthcare Group | Managing 12
								hospitals across India</p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- ===== CTA Section ===== -->
	<section class="cta-section" id="contact">
		<div class="container">
			<h2>Ready to Transform Your Hospital?</h2>
			<p>Join hundreds of healthcare institutions that have streamlined
				their operations with YUVICARE. Schedule a personalized demo to see
				how our platform can work for your hospital.</p>
			<div class="cta-buttons">
				<a href="#" class="btn btn-white pulse-animation">Request a
					Personalized Demo <i class="fas fa-calendar-alt"></i>
				</a> <a href="tel:+919876543210" class="btn btn-secondary"> <i
					class="fas fa-phone"></i> Call Us: +91 9156248809
				</a>
			</div>
		</div>
	</section>


	<!-- MAIN CONTENT -->
	<div class="main">
	
	
	<!--Main Dashboard  -->
	
			<div class="page" id="main-dashboard" style="display: none;">
			<h1 class="page-title">Main Dashboard</h1>

			<!-- 1. OPD Dashboard -->
			<div class="section">
				<div class="section-header">Login</div>
				
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/login.png"
						alt="Main Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- 2. Book Appointment -->
			<div class="section">
				<div class="section-header">Main Dashobard</div>
				<ul class="section-list">
				    <li>This is the first page where user lands after logging in the system.</li>
					<li>It displays the icons of various modules.</li>
					<li>The user can see  icons for only those modules to which he has an access.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/maindashboard.png"
						alt="Book Appointment" />
				</div>
			</div>


		</div>
	
	
		<!-- OPD Dashboard -->
		<div class="page" id="opd-dashboard" style="display: none;">
			<h1 class="page-title">OPD Overview</h1>

			<!-- 1. OPD Dashboard -->
			<div class="section">
				<div class="section-header">OPD Dashboard</div>
				<ul class="section-list">
					<li>Overview of Out-Patient Department activities.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/opd.png"
						alt="OPD Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- 2. Book Appointment -->
			<div class="section">
				<div class="section-header">Book Appointment</div>
				<ul class="section-list">
					<li>Schedule new appointments for patients.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/book.png"
						alt="Book Appointment" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- 3. Receipt Entry -->
			<div class="section">
				<div class="section-header">Receipt Entry</div>
				<ul class="section-list">
					<li>Manage payments and receipts.</li>
				</ul>
				<div class="section-content text-center">
					<img
						src="${pageContext.request.contextPath}/views/images/payment.png"
						alt="Receipt Entry" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- 4. OPD Invoice -->
			<div class="section">
				<div class="section-header">OPD Invoice</div>
				<ul class="section-list">
					<li>Generate and view invoices.</li>
				</ul>
				<div class="section-content text-center">
					<img
						src="${pageContext.request.contextPath}/views/images/invoice.png"
						alt="OPD Invoice" />
				</div>
			</div>
		</div>

		<!-- Appointment Finder -->
		<div class="page" id="appointment" style="display: none;">
			<h1 class="page-title">Appointment Finder</h1>

			<div class="section">
				<div class="section-header">Appointment Finder Dashboard</div>
				<ul class="section-list">
					<li>View and search booked appointments.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/ap.png"
						alt="Appointment Finder">
				</div>
			</div>
		</div>

		<!-- Vaccination -->
		<div class="page" id="vaccination" style="display: none;">
			<h1 class="page-title">Vaccination</h1>

			<div class="section">
				<div class="section-header">Vaccination Dashboard</div>
				<ul class="section-list">
					<li>Manage vaccination schedules and records.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/vd.png"
						alt="Vaccination Dashboard">
				</div>
			</div>

			<div class="divider"></div>

			<div class="section">
				<div class="section-header">Vaccination Table</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/vt.png"
						alt="Vaccination Table">
				</div>
			</div>
		</div>

		<!-- Prescription -->
		<div class="page" id="prescription" style="display: none;">
			<h1 class="page-title">Prescription</h1>

			<!-- Prescription Dashboard -->
			<div class="section">
				<div class="section-header">Prescription Dashboard</div>
				<ul class="section-list">
					<li>Overview of prescriptions.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/dp.png"
						alt="Prescription Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Prescription Details -->
			<div class="section">
				<div class="section-header">Prescription Details</div>
				<ul class="section-list">
					<li>Detailed view of prescriptions.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/id.png"
						alt="Prescription Details" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Prescription Note -->
			<div class="section">
				<div class="section-header">Prescription Note</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/np.png"
						alt="Prescription Note" />
				</div>
			</div>
		</div>

		<!-- EMR (Electronic Medical Records) -->
		<div class="page" id="emr" style="display: none;">
			<h1 class="page-title">EMR (Electronic Medical Records)</h1>

			<!-- Dashboard -->
			<div class="section">
				<div class="section-header">EMR Dashboard</div>
				<ul class="section-list">
					<li>Electronic Medical Records overview.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/ed.png"
						alt="EMR Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Update Notes -->
			<div class="section">
				<div class="section-header">Update Notes</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/ppp.png"
						alt="Update Notes" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Consultation Note -->
			<div class="section">
				<div class="section-header">Consultation Note</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/p4.png"
						alt="Consultation Note" />
				</div>
			</div>
		</div>

		<!-- Tele-Medicine -->
		<div class="page" id="tele-medicine" style="display: none;">
			<h1 class="page-title">Tele-Medicine</h1>

			<!-- Dashboard -->
			<div class="section">
				<div class="section-header">Tele-Medicine Dashboard</div>
				<ul class="section-list">
					<li>Remote consultation overview.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/td.png"
						alt="Tele-Medicine Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Tele Consultation Note -->
			<div class="section">
				<div class="section-header">Tele Consultation Note</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/tn.png"
						alt="Tele Consultation Note" />
				</div>
			</div>
		</div>

		<!-- Investigation -->
		<div class="page" id="investigation" style="display: none;">
			<h1 class="page-title">Investigation</h1>

			<!-- Investigation Dashboard -->
			<div class="section">
				<div class="section-header">Investigation Dashboard</div>
				<ul class="section-list">
					<li>To prepare/save Investigation for patient.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/id.png"
						alt="Investigation Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Add New Patient -->
			<div class="section">
				<div class="section-header">Add New Patient</div>
				<ul class="section-list">
					<li>Register new patient for investigation.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/an.png"
						alt="Add New Patient" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Update Report Investigation (Observation Values) -->
			<div class="section">
				<div class="section-header">Update Report Investigation
					(Observation Values)</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/up.png"
						alt="Update Report Investigation" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Update Report Investigation (Description) -->
			<div class="section">
				<div class="section-header">Update Report Investigation
					(Description)</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/upi.png"
						alt="Update Report Description" />
				</div>
			</div>
		</div>

		<!-- Analytics -->
		<div class="page" id="analytics" style="display: none;">
			<h1 class="page-title">Analytics</h1>

			<div class="section">
				<div class="section-header">Analytics Dashboard</div>
				<ul class="section-list">
					<li>Analytics Filters</li>
					<li>Analytics Results</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/ana.png"
						alt="Analytics Dashboard" />
				</div>
			</div>
		</div>

		<!-- PACS -->
		<div class="page" id="pacs" style="display: none;">
			<h1 class="page-title">PACS</h1>

			<div class="section">
				<div class="section-header">PACS Dashboard</div>
				<ul class="section-list">
					<li>Picture Archiving and Communication System.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/pac.png"
						alt="PACS Dashboard" />
				</div>
			</div>
		</div>

		<!-- Inventory -->
		<div class="page" id="inventory" style="display: none;">
			<h1 class="page-title">Inventory</h1>

			<!-- Procurement Dashboard -->
			<div class="section">
				<div class="section-header">Procurement Dashboard</div>
				<ul class="section-list">
					<li>Manage procurement and stock.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/pi.png"
						alt="Procurement Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- GRN with PO -->
			<div class="section">
				<div class="section-header">GRN with PO</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/po.png"
						alt="GRN with PO" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Good Received -->
			<div class="section">
				<div class="section-header">Good Received</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/gn.png"
						alt="Good Received" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Good Receipt Note -->
			<div class="section">
				<div class="section-header">Good Receipt Note</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/gr.png"
						alt="Good Receipt Note" />
				</div>
			</div>
		</div>

		<!-- Pharmacy -->
		<div class="page" id="pharmacy" style="display: none;">
			<h1 class="page-title">Pharmacy</h1>

			<!-- Request Prescription Dashboard -->
			<div class="section">
				<div class="section-header">Request Prescription Dashboard</div>
				<ul class="section-list">
					<li>View and manage prescription requests.</li>
				</ul>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/pi.png"
						alt="Request Prescription Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Pharmacy Sale -->
			<div class="section">
				<div class="section-header">Pharmacy Sale</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/pr.png"
						alt="Pharmacy Sale" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Pharmacy Dashboard -->
			<div class="section">
				<div class="section-header">Pharmacy Dashboard</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/pd.png"
						alt="Pharmacy Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Pharmacy Invoice -->
			<div class="section">
				<div class="section-header">Pharmacy Invoice</div>
				<div class="section-content text-center">
					<img src="${pageContext.request.contextPath}/views/images/pi2.png"
						alt="Pharmacy Invoice" />
				</div>
			</div>
		</div>

		<!-- Indent -->
		<div class="page" id="indent" style="display: none;">
			<h1 class="page-title">Indent</h1>

			<!-- Indent Dashboard -->
			<div class="section">
				<div class="section-header">Indent Dashboard</div>
				<ul class="section-list">
					<li>Manage indent requests and approvals.</li>
				</ul>
				<div class="section-content text-center">
					<img
						src="${pageContext.request.contextPath}/views/images/indent 1.png"
						alt="Indent Dashboard" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Indent Popup -->
			<div class="section">
				<div class="section-header">Indent Popup</div>
				<div class="section-content text-center">
					<img
						src="${pageContext.request.contextPath}/views/images/indent2.png"
						alt="Indent Popup" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Indent Approval -->
			<div class="section">
				<div class="section-header">Indent Approval</div>
				<div class="section-content text-center">
					<img
						src="${pageContext.request.contextPath}/views/images/indent3.png"
						alt="Indent Approval" />
				</div>
			</div>

			<div class="divider"></div>

			<!-- Indent Approval / Rejection Note -->
			<div class="section">
				<div class="section-header">Indent Approval / Rejection Note</div>
				<div class="section-content text-center">
					<img
						src="${pageContext.request.contextPath}/views/images/indent4.png"
						alt="Indent Approval / Rejection Note" />
				</div>
			</div>
		</div>
	
	<!-- End Main -->
	
	
	
	
	
	        <!-- MAIN CONTENT -->
          
<!-- IPD DASHBOARD PAGE -->
<div class="page ipd-page" id="ipd-dashboard" style="display:none;">

    <!-- IPD PAGE HEADER -->
    <div class="ipd-page-header">
        <div class="ipd-header-icon">
            <i class="fas fa-procedures"></i>
        </div>

        <div>
            <h2>IPD Management</h2>
            <p>
                In-Patient Department – Manage admissions, beds,
                patient care and discharge procedures.
            </p>
        </div>
    </div>

    <!-- IPD OVERVIEW -->
    <div class="ipd-intro-card">
        <div class="ipd-intro-heading">
            <i class="fas fa-hospital"></i>
            <h3>In-Patient Department Overview</h3>
        </div>

        <p>
            Manage comprehensive in-patient services, bed availability,
            patient admissions, prescriptions, investigations and
            discharge procedures through an integrated system.
        </p>
    </div>

    <!-- 1. IPD DASHBOARD -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">01</span>
            <div>
                <h3><i class="fas fa-columns"></i> IPD Dashboard</h3>
                <p>Complete overview of hospital IPD activities.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>Get a categorized, at-a-glance view of hospital IPD.</li>
            <li>Monitor occupied beds and vacant beds.</li>
            <li>Manage general, insured and third-party patients.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/1 12.png"
                 alt="IPD Dashboard Overview" loading="lazy">
        </div>
    </div>

    <!-- 2. BED STATUS -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">02</span>
            <div>
                <h3><i class="fas fa-bed"></i> Bed Status</h3>
                <p>Monitor bed occupancy and availability.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>View information about occupied beds.</li>
            <li>Access important medical and administrative functions with a single click on the relevant icon.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/2 11.png"
                 alt="Bed Status Overview" loading="lazy">
        </div>
    </div>

    <!-- 3. IPD PATIENT DASHBOARD -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">03</span>
            <div>
                <h3><i class="fas fa-user-injured"></i> IPD Patient Dashboard</h3>
                <p>Access and manage IPD patient functionalities.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>View all the IPD functionalities.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/3 7.png"
                 alt="IPD Patient Dashboard Overview" loading="lazy">
        </div>
    </div>

    <!-- 4. PATIENT ADMISSION -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">04</span>
            <div>
                <h3><i class="fas fa-file-medical-alt"></i> Patient Admission Form</h3>
                <p>Manage patient information during IPD admission.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>Manage patient information required for IPD admission.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/4 5.png"
                 alt="Patient Admission Overview" loading="lazy">
        </div>
    </div>

    <!-- 5. PRESCRIPTION -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">05</span>
            <div>
                <h3><i class="fas fa-prescription"></i> Prescription</h3>
                <p>Manage patient prescriptions.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>Prepare and save prescriptions for patients.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/5 5.png"
                 alt="Prescription Overview" loading="lazy">
        </div>
    </div>

    <!-- 6. INVESTIGATION -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">06</span>
            <div>
                <h3><i class="fas fa-microscope"></i> Investigation</h3>
                <p>Manage patient investigations.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>Prepare and save investigations for patients.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/6 3.png"
                 alt="Investigation Overview" loading="lazy">
        </div>
    </div>

    <!-- 7. AUTO CHARGES -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">07</span>
            <div>
                <h3><i class="fas fa-file-invoice-dollar"></i> Auto Charges</h3>
                <p>Automated calculation of recurring service charges.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>Define fixed charges for services provided on a per-day basis and have them charged automatically.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/7 2.png"
                 alt="Auto Charges Overview" loading="lazy">
        </div>
    </div>

    <!-- 8. DISCHARGE STATUS -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">08</span>
            <div>
                <h3><i class="fas fa-door-open"></i> Discharge Status</h3>
                <p>Track patient discharge progress.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>Check and view the discharge status of patients.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/8 2.png"
                 alt="Discharge Status Overview" loading="lazy">
        </div>
    </div>

    <!-- 9. DISCHARGE FORM -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">09</span>
            <div>
                <h3><i class="fas fa-file-signature"></i> Discharge Form</h3>
                <p>Manage patient discharge information.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>Enter the information required to initiate patient discharge.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/9 2.png"
                 alt="Discharge Form Overview" loading="lazy">
        </div>
    </div>

    <!-- 10. DECLARATION FORM -->
    <div class="ipd-section-card">
        <div class="ipd-section-heading">
            <span class="ipd-number">10</span>
            <div>
                <h3><i class="fas fa-file-contract"></i> Declaration Form</h3>
                <p>Patient consent and declaration management.</p>
            </div>
        </div>

        <ul class="ipd-feature-list">
            <li>View the requisite forms for recording patient consent before a medical procedure.</li>
        </ul>

        <div class="ipd-image-container">
            <img src="${pageContext.request.contextPath}/views/images/10 2.png"
                 alt="Declaration Form Overview" loading="lazy">
        </div>
    </div>

    <!-- FOOTER -->
    <div class="ipd-footer">
        Copyright © 2021. All Rights Reserved by
        Manas Agro Industries and Infrastructure Limited
    </div>

</div>
<!-- END IPD DASHBOARD PAGE -->




<!-- OT (Operation Theatre) Page -->
<div class="page ot-page" id="operation-theatre" style="display:none;">

    <!-- Page Header -->
    <div class="ot-page-header">
        <div class="ot-header-icon">
            <i class="fas fa-procedures"></i>
        </div>
        <div>
            <h2>OT (Operation Theatre)</h2>
            <p>Operation Theatre Management</p>
        </div>
    </div>

    <!-- Introduction Card -->
    <div class="ot-intro-card">
        <h3 class="ot-intro-heading">
            <i class="fas fa-hospital"></i>
            Operation Theatre Overview
        </h3>
        <p>
            Manage Operation Theatre schedules, bookings, patient details,
            surgical notes, and procedure-related activities efficiently
            through the OT Management module.
        </p>
    </div>

    <!-- 01. OT Dashboard -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">01</span>
            <h3><i class="fas fa-tachometer-alt"></i> OT Dashboard</h3>
        </div>

        <ul class="ot-feature-list">
            <li>View OT booking schedule.</li>
            <li>Initiate booking.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/ot dashboard.png"
                 alt="OT Dashboard Overview">
        </div>
    </div>

    <!-- 02. Book Appointment -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">02</span>
            <h3><i class="fas fa-calendar-plus"></i> Book Appointment</h3>
        </div>

        <ul class="ot-feature-list">
            <li>Enter information for booking the OT.</li>
            <li>Book OT for a patient.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/ot book appointment.png"
                 alt="OT Booking Overview">
        </div>
    </div>

    <!-- 03. OT Patient Dashboard -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">03</span>
            <h3><i class="fas fa-user-injured"></i> OT Patient Dashboard</h3>
        </div>

        <ul class="ot-feature-list">
            <li>View OT-related details for a patient.</li>
            <li>Manage OT functions and workflow.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/ot patient dashboard.png"
                 alt="OT Patient Dashboard Overview">
        </div>
    </div>

    <!-- 04. Operation Notes -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">04</span>
            <h3><i class="fas fa-clipboard-list"></i> Operation Notes</h3>
        </div>

        <ul class="ot-feature-list">
            <li>Maintain OT surgical notes and procedure details.</li>
            <li>Upload OT images and capture procedure videos.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/operation notes.png"
                 alt="Operation Notes Overview">
        </div>
    </div>

    <!-- Footer -->
    <div class="ot-footer">
        Copyright © 2021. All Rights Reserved by Manas Agro Industries
        and Infrastructure Limited
    </div>

</div>



<!-- Casualty Page -->
<div class="page ot-page" id="casualty" style="display:none;">

    <!-- Page Header -->
    <div class="ot-page-header">
        <div class="ot-header-icon">
            <i class="fas fa-ambulance"></i>
        </div>
        <div>
            <h2>Casualty</h2>
            <p>Emergency and Casualty Management</p>
        </div>
    </div>

    <!-- Introduction Card -->
    <div class="ot-intro-card">
        <h3 class="ot-intro-heading">
            <i class="fas fa-heartbeat"></i>
            Casualty Management Overview
        </h3>
        <p>
            Manage emergency admissions, patient shifts, and casualty services.
            Monitor bed availability, manage casualty patients, and transfer
            patients from casualty to the IPD department.
        </p>
    </div>

    <!-- 01. Casualty Dashboard -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">01</span>
            <h3>
                <i class="fas fa-heartbeat"></i>
                Casualty Dashboard
            </h3>
        </div>

        <ul class="ot-feature-list">
            <li>Get categorized, at-a-glance view of beds.</li>
            <li>View occupied beds and vacant beds.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/casuality dashboard.png"
                 alt="Casualty Dashboard Overview">
        </div>
    </div>

    <!-- 02. Casualty Patient Dashboard -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">02</span>
            <h3>
                <i class="fas fa-procedures"></i>
                Casualty Patient Dashboard
            </h3>
        </div>

        <ul class="ot-feature-list">
            <li>Manage casualty patient services.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/casuality patient dashboard.png"
                 alt="Casualty Patient Dashboard Overview">
        </div>
    </div>

    <!-- 03. Shift Patient Popup -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">03</span>
            <h3>
                <i class="fas fa-exchange-alt"></i>
                Shift Patient Popup
            </h3>
        </div>

        <ul class="ot-feature-list">
            <li>Shift patient from casualty to IPD.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/casuality patient popup.png"
                 alt="Shift Patient Overview">
        </div>
    </div>

    <!-- Footer -->
    <div class="ot-footer">
        Copyright © 2021. All Rights Reserved by Manas Agro Industries
        and Infrastructure Limited
    </div>

</div>



<!-- Visiting Consultant Page -->
<div class="page ot-page" id="visiting-consultant" style="display:none;">

    <!-- Page Header -->
    <div class="ot-page-header">
        <div class="ot-header-icon">
            <i class="fas fa-user-md"></i>
        </div>
        <div>
            <h2>Visiting Consultant</h2>
            <p>Visiting Consultant Management</p>
        </div>
    </div>

    <!-- Introduction Card -->
    <div class="ot-intro-card">
        <h3 class="ot-intro-heading">
            <i class="fas fa-user-md"></i>
            Visiting Consultant Overview
        </h3>
        <p>
            Manage visiting consultants, their schedules, and profiles.
            Maintain consultant information and access the complete list
            of visiting consultants through this module.
        </p>
    </div>

    <!-- 01. Visiting Consultant Dashboard -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">01</span>
            <h3>
                <i class="fas fa-users-cog"></i>
                Visiting Consultant Dashboard
            </h3>
        </div>

        <ul class="ot-feature-list">
            <li>View complete list of visiting consultants.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/visting consultant dashboard.png"
                 alt="Visiting Consultant Dashboard">
        </div>
    </div>

    <!-- 02. Add Visiting Consultant -->
    <div class="ot-section-card">
        <div class="ot-section-heading">
            <span class="ot-number">02</span>
            <h3>
                <i class="fas fa-user-plus"></i>
                Add Visiting Consultant
            </h3>
        </div>

        <ul class="ot-feature-list">
            <li>Add and manage consultant details.</li>
        </ul>

        <div class="ot-image-container">
            <img src="${pageContext.request.contextPath}/views/images/visiting consultant dashboard2.png"
                 alt="Add Visiting Consultant">
        </div>
    </div>

    <!-- Footer -->
    <div class="ot-footer">
        Copyright © 2021. All Rights Reserved by Manas Agro Industries
        and Infrastructure Limited
    </div>

</div>


<!-- EMR Page -->
<div class="page opd-page" id="ipd-emr" style="display: none;">

    <!-- Title Section -->
    <div class="section">
        <h2 class="section-title">
            <i class="fas fa-notes-medical"></i>
            EMR (Electronic Medical Records)
        </h2>

        <p style="color: var(--medium-text); font-size: 16px; margin-top: 10px; line-height: 1.6;">
            Digital access to patient records, diagnosis, and treatment history.
        </p>
    </div>

    <div class="section-divider"></div>

    <!-- 1. EMR Dashboard -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-chart-bar"></i>
            EMR Dashboard
        </h3>

        <div class="section-description">
            <ul>
                <li>View complete patient visit history.</li>
                <li>Manage treatment records in one place.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/EMR dashboard.png"
                 alt="EMR Dashboard Overview" />
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 2. Update Notes -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-edit"></i>
            Update Notes
        </h3>

        <div class="section-description">
            <ul>
                <li>Record doctor consultation notes.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/EMR diagnosis.png"
                 alt="Update Notes Overview" />
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 3. Consultation Notes -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-history"></i>
            Consultation Notes
        </h3>

        <div class="section-description">
            <ul>
                <li>View and print consultation history.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/EMR Demo.png"
                 alt="Consultation Notes Overview" />
        </div>
    </div>

    <!-- Footer -->
    <div style="text-align: center; font-size: 11px; color: var(--medium-text); margin-top: 40px; padding: 20px;">
        Copyright © 2021. All Rights Reserved by Manas Agro Industries and Infrastructure Limited
    </div>

</div>



<!-- DISCHARGE MANAGEMENT PAGE -->
<div class="page" id="discharge" style="display:none;">

    <!-- Page Header -->
    <div class="section">
        <h2 class="section-title">
            <i class="fas fa-door-open"></i>
            Discharge Management
        </h2>

        <p style="color: var(--medium-text); font-size: 16px; margin-top: 10px; line-height: 1.6;">
            Handle patient discharges, manage discharge information
            and generate comprehensive discharge summaries.
        </p>
    </div>

    <div class="section-divider"></div>

    <!-- 01. Discharge Dashboard -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-chart-line"></i>
            Discharge Dashboard
        </h3>

        <div class="section-description">
            <ul>
                <li>View patients who are ready for discharge.</li>
                <li>Monitor and update patient discharge details.</li>
                <li>Track the discharge process and patient status.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/Discharge dashboard.png"
                alt="Discharge Dashboard Overview"
                loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 02. Discharge Summary -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-file-alt"></i>
            Discharge Summary
        </h3>

        <div class="section-description">
            <ul>
                <li>Generate comprehensive patient discharge summaries.</li>
                <li>View and print discharge summaries for patient records.</li>
                <li>Maintain discharge documentation and treatment details.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/Discharge summary.png"
                alt="Discharge Summary Overview"
                loading="lazy">
        </div>
    </div>

    <!-- Footer -->
    <div style="text-align: center; font-size: 11px; color: var(--medium-text); margin-top: 40px; padding: 20px;">
        Copyright © 2021. All Rights Reserved by
        Manas Agro Industries and Infrastructure Limited
    </div>

</div>
<!-- END DISCHARGE MANAGEMENT PAGE -->



<!-- ACCOUNT DASHBOARD PAGE -->
<div class="page" style="display:none;" id="account">

    <!-- PAGE HEADER -->
    <div class="section">
        <h2 class="section-title">
            <i class="fas fa-calculator"></i>
            Account Management
        </h2>

        <p style="color: var(--medium-text); font-size: 16px; margin-top: 10px; line-height: 1.6;">
            Manage accounting operations, financial transactions,
            ledgers, vouchers and account reports through the
            integrated accounting module.
        </p>
    </div>

    <div class="section-divider"></div>

    <!-- 1. ACCOUNT DASHBOARD -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-chart-line"></i>
            Account Dashboard
        </h3>

        <div class="section-description">
            <ul>
                <li>Manage day-to-day accounting activities.</li>
                <li>View financial transactions based on date.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/account ledger.png"
                 alt="Account Dashboard Overview" loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 2. PAYMENT VOUCHER -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-file-invoice-dollar"></i>
            Payment Voucher
        </h3>

        <div class="section-description">
            <ul>
                <li>Create and manage payment vouchers.</li>
                <li>Record payments received and maintain transaction details.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/Account payment voucher.png"
                 alt="Payment Voucher Overview" loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 3. LEDGER DASHBOARD -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-book-open"></i>
            Ledger Dashboard
        </h3>

        <div class="section-description">
            <ul>
                <li>View account-wise transaction details.</li>
                <li>Apply filters to search and track financial entries.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/Account ledger dashboard.png"
                 alt="Ledger Dashboard Overview" loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 4. CREATE NEW LEDGER -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-plus-circle"></i>
            Create New Ledger
        </h3>

        <div class="section-description">
            <ul>
                <li>Create new account ledgers.</li>
                <li>Update and maintain existing ledger details.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/Account payment voucher.png"
                 alt="Create New Ledger Overview" loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 5. CREATE NEW LEDGER HEAD -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-folder-plus"></i>
            Create New Ledger Head
        </h3>

        <div class="section-description">
            <ul>
                <li>Create and manage account groups.</li>
                <li>Edit existing ledger head information.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/account create ledger head.png"
                 alt="Create New Ledger Head Overview" loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- 6. TRIAL BALANCE -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-balance-scale"></i>
            Trial Balance
        </h3>

        <div class="section-description">
            <ul>
                <li>View the trial balance of all accounts.</li>
                <li>Review debit and credit balances for financial verification.</li>
            </ul>
        </div>

        <div class="image-container">
            <img src="${pageContext.request.contextPath}/views/images/Account Trial balance.png"
                 alt="Trial Balance Overview" loading="lazy">
        </div>
    </div>

    <!-- FOOTER -->
    <div style="text-align: center; font-size: 11px; color: var(--medium-text); margin-top: 30px; padding: 15px;">
        Copyright © 2021. All Rights Reserved by
        Manas Agro Industries and Infrastructure Limited
    </div>

</div>
<!-- END ACCOUNT DASHBOARD -->



<div class="page"  style="display:none;" id="refund_request">

    <!-- Refund Request Dashboard Header -->
    <div class="section">
        <h2 class="section-title">
            <i class="fas fa-undo"></i>
            Refund Request Dashboard
        </h2>

        <p class="section-description">
            View and manage customer refund requests efficiently.
            Authorized users can review, approve, or reject refund requests.
        </p>
    </div>

    <div class="section-divider"></div>

    <!-- Refund Dashboard -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-history"></i>
            Refund Dashboard
        </h3>

        <div class="section-description">
            <ul>
                <li>View all refund requests received from customers.</li>
                <li>Authorized users can review and approve or reject refund requests.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/Refund request dashboard.png"
                alt="Refund Request Dashboard Overview"
                loading="lazy"
            />
        </div>
    </div>

    <!-- Footer -->
    <div style="text-align: center; font-size: 11px; color: var(--medium-text); margin-top: 20px; padding: 10px;">
        Copyright © 2021. All Rights Reserved by Manas Agro Industries and Infrastructure Limited
    </div>

</div>


<!-- DISCOUNT REQUEST DASHBOARD -->
<div class="page"  style="display:none;" id="discount_request">

    <!-- PAGE HEADER -->
    <div class="section">
        <h2 class="section-title">
            <i class="fas fa-percent"></i>
            Discount Request Dashboard
        </h2>

        <p class="page-description">
            View and manage customer discount requests.
        </p>
    </div>

    <div class="section-divider"></div>

    <!-- DISCOUNT DASHBOARD -->
    <div class="section">

        <h3 class="section-subtitle">
            <i class="fas fa-tags"></i>
            Discount Dashboard
        </h3>

        <div class="section-description">
            <ul>
                <li>View all discount requests received.</li>
                <li>Authorized personnel can approve or reject discount requests.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/Account Discount dashboard.png"
                alt="Discount Request Dashboard Overview"
                loading="lazy">
        </div>

    </div>

    <!-- FOOTER -->
    <div class="page-footer">
        Copyright © 2021. All Rights Reserved by
        Manas Agro Industries and Infrastructure Limited
    </div>

</div>
<!-- END DISCOUNT REQUEST DASHBOARD -->




<!-- MAIN CONTENT -->
<div class="page"  style="display:none;" id="tpa">

    <!-- Title Section -->
    <div class="section">
        <h2 class="section-title">
            <i class="fas fa-hand-holding-usd"></i>
            TPA Dashboard
        </h2>
        <p class="page-description">
            Third Party Administration management.
        </p>
    </div>

    <div class="section-divider"></div>

    <!-- TPA Dashboard -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-tachometer-alt"></i>
            TPA Dashboard
        </h3>

        <div class="section-description">
            <ul>
                <li>View the list of all third party patients treated in the hospital.</li>
                <li>View the status of the reimbursement process.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/TPA dashboard.png"
                alt="TPA Dashboard Overview"
                loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- View Third Party Payer Organizations -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-building"></i>
            View Third Party Payer Organizations
        </h3>

        <div class="section-description">
            <ul>
                <li>View the list of third parties who have empaneled the hospital.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/TPA third party.png"
                alt="TPA Third Party Overview"
                loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- Add New Third Party Payer -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-plus-square"></i>
            Add New Third Party Payer
        </h3>

        <div class="section-description">
            <ul>
                <li>Add or maintain the details of a new third party payer.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/TPA add new third party.png"
                alt="Add New TPA Overview"
                loading="lazy">
        </div>
    </div>

    <div class="section-divider"></div>

    <!-- Schedule for TPP Charges -->
    <div class="section">
        <h3 class="section-subtitle">
            <i class="fas fa-calendar-alt"></i>
            Schedule for TPP Charges
        </h3>

        <div class="section-description">
            <ul>
                <li>Add or edit the third party charges schedule.</li>
            </ul>
        </div>

        <div class="image-container">
            <img
                src="${pageContext.request.contextPath}/views/images/TPA add TP charges.png"
                alt="TPP Charges Schedule Overview"
                loading="lazy">
        </div>
    </div>

    <!-- Footer -->
    <div class="page-footer">
        Copyright © 2021. All Rights Reserved by
        Manas Agro Industries and Infrastructure Limited
    </div>

</div>


</div>
	<!-- ===== Footer ===== -->
	<footer>
		<div class="container">
			<div class="footer-grid">
				<div class="footer-col">
					<div class="main-logo-text">
					<img src="views/images/Manas_Yuvicare_Teal_Logo.png" height="50"
						width="150" style="background-color: white;">
				</div>
					<p style="color: #bbb; margin-bottom: 20px; line-height: 1.7;">Complete
						Hospital Information Management System.</p>
						
					<p><i class="fas fa-clock"></i>
							
								<strong>Support Hours</strong><br>
								24/7 Support Available
							
					</p>
					<div class="social-links">
						<a href="https://www.facebook.com/share/1G5y5J3xwt/" target="_blank"><i
							class="fab fa-facebook-f"></i></a> 
						<!-- <a href="#"><i class="fab fa-twitter"></i></a>  -->
						<a href="https://www.linkedin.com/company/manas-yuvicare-hims" target="_blank"><i class="fab fa-linkedin-in"></i></a> 
						<a href="https://youtube.com/@manasyuvicarehims2819?si=AiCugI-_20pVzbxJ" target="_blank"><i class="fab fa-youtube"></i></a>
					    <a href="https://www.instagram.com/invites/contact/?utm_source=ig_contact_invite&utm_medium=copy_link&utm_content=yoy7qna" target="_blank"><i class="fab fa-instagram"></i></a>
					</div>
				</div>

				<div class="footer-col">
					<h3>Quick Links</h3>
					<ul class="footer-links">
						<li><a href="#home"><i class="fas fa-chevron-right"></i>
								Home</a></li>
						<li><a href="${pageContext.request.contextPath}/aboutus"><i class="fas fa-chevron-right"></i>
								About Us</a></li>
						<li><a href="${pageContext.request.contextPath}/aboutproduct"><i class="fas fa-chevron-right"></i>
								About Product</a></li>
						<li><a href="${pageContext.request.contextPath}/contactus"><i class="fas fa-chevron-right"></i>
								Contact Us</a></li>
					    <li><i class="fas fa-envelope"></i>
							
								<strong>Email</strong>
								<p>yuvicare.hims@manasindustry.com</p>
							
						</li>
						<!-- <li><a href="#contact"><i class="fas fa-chevron-right"></i>
								Contact</a></li> -->
					</ul>
				</div>

				<div class="footer-col">
					<h3>Our Products</h3>
					<ul class="footer-links">
						<!-- <li><i class="fas fa-chevron-right"></i>
								YUVICARE HIMS Pro</li> -->
						<li><i class="fas fa-chevron-right"></i>
								YUVICARE Clinic</li>
						<li><i class="fas fa-chevron-right"></i>
								YUVICARE Diagnostics</li>
						<li><i class="fas fa-chevron-right"></i>
								YUVICARE Pharmacy</li>
						<li><i class="fas fa-chevron-right"></i>
								YUVICARE Telemedicine</li>
								
					    <li>
                           <i class="fa-solid fa-tty"></i>
                            
                                <strong>Phone</strong>
                                <p>0712 2557474, 0712 2557575</p>
                           
                        </li>
						
					</ul>
				</div>

				<div class="footer-col">
					<h3>Contact Us</h3>
					<ul class="contact-info">
						<li><i class="fas fa-map-marker-alt"></i>
							<div>
								<strong>Head Office</strong>
								<p>4th Floor, Gupta Tower, Science college Road, Civil
									Lines, Nagpur – 440001 (MS) INDIA</p>
							</div></li>
						<li><i class="fas fa-phone"></i>
							<div>
								<strong>Mobile</strong>
								<p>9156248809, 9699836133</p>
							</div></li>
							
							
						
					</ul>
				</div>
			</div>

			<div class="copyright">
				<p>
					© 2020 YUVICARE Hospital Information Management System. All rights
					reserved.
				</p>
			</div>
		</div>
	</footer>

	<!-- ===== Scroll to Top Button ===== -->
	<div class="scroll-top" id="scrollTop">
		<i class="fas fa-chevron-up"></i>
	</div>

	<script>
        // Mobile Menu Toggle
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const mainNav = document.getElementById('mainNav');
        
        mobileMenuBtn.addEventListener('click', () => {
            mainNav.classList.toggle('active');
            mobileMenuBtn.innerHTML = mainNav.classList.contains('active') 
                ? '<i class="fas fa-times"></i>' 
                : '<i class="fas fa-bars"></i>';
        });
        
        // Close mobile menu when clicking a link
        document.querySelectorAll('#mainNav a').forEach(link => {
            link.addEventListener('click', () => {
                mainNav.classList.remove('active');
                mobileMenuBtn.innerHTML = '<i class="fas fa-bars"></i>';
            });
        });
        
        // Module Tabs
        const moduleTabs = document.querySelectorAll('.module-tab');
        const moduleContents = document.querySelectorAll('.module-content');
        
        moduleTabs.forEach(tab => {
            tab.addEventListener('click', () => {
                // Remove active class from all tabs and contents
                moduleTabs.forEach(t => t.classList.remove('active'));
                moduleContents.forEach(c => c.classList.remove('active'));
                
                // Add active class to clicked tab
                tab.classList.add('active');
                
                // Show corresponding content
                const tabId = tab.getAttribute('data-tab');
                document.getElementById(tabId).classList.add('active');
            });
        });
        
        // Header scroll effect
        window.addEventListener('scroll', () => {
            const header = document.getElementById('mainHeader');
            const scrollTop = document.getElementById('scrollTop');
            
            if (window.scrollY > 100) {
                header.classList.add('scrolled');
            } else {
                header.classList.remove('scrolled');
            }
            
            // Scroll to top button
            if (window.scrollY > 500) {
                scrollTop.classList.add('show');
            } else {
                scrollTop.classList.remove('show');
            }
        });
        
        // Scroll to top functionality
        document.getElementById('scrollTop').addEventListener('click', () => {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });
        
        // Smooth scrolling for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                const targetId = this.getAttribute('href');
                if(targetId === '#') return;
                
                const targetElement = document.querySelector(targetId);
                if(targetElement) {
                    e.preventDefault();
                    window.scrollTo({
                        top: targetElement.offsetTop - 100,
                        behavior: 'smooth'
                    });
                }
            });
        });
        
        // ===== Hero Slideshow =====
        class HeroSlideshow {
            constructor() {
                this.slides = document.querySelectorAll('.hero-slide');
                this.dots = document.querySelectorAll('.slide-dot');
                this.prevBtn = document.querySelector('.prev-arrow');
                this.nextBtn = document.querySelector('.next-arrow');
                this.currentSlide = 0;
                this.totalSlides = this.slides.length;
                this.autoSlideInterval = null;
                this.slideDuration = 5000; // 5 seconds per slide
                
                this.init();
            }
            
            init() {
                // Initialize first slide
                this.showSlide(this.currentSlide);
                
                // Event listeners
                this.prevBtn.addEventListener('click', () => this.prevSlide());
                this.nextBtn.addEventListener('click', () => this.nextSlide());
                
                // Dot click events
                this.dots.forEach((dot, index) => {
                    dot.addEventListener('click', () => this.goToSlide(index));
                });
                
                // Start auto slideshow
                this.startAutoSlide();
                
                // Pause on hover
                const slideshow = document.querySelector('.hero-section');
                slideshow.addEventListener('mouseenter', () => this.pauseAutoSlide());
                slideshow.addEventListener('mouseleave', () => this.startAutoSlide());
            }
            
            showSlide(index) {
                // Hide all slides
                this.slides.forEach(slide => {
                    slide.classList.remove('active');
                });
                
                // Remove active class from all dots
                this.dots.forEach(dot => {
                    dot.classList.remove('active');
                });
                
                // Show current slide
                this.slides[index].classList.add('active');
                this.dots[index].classList.add('active');
                
                // Update current slide index
                this.currentSlide = index;
            }
            
            nextSlide() {
                const nextIndex = (this.currentSlide + 1) % this.totalSlides;
                this.showSlide(nextIndex);
                this.resetAutoSlide();
            }
            
            prevSlide() {
                const prevIndex = (this.currentSlide - 1 + this.totalSlides) % this.totalSlides;
                this.showSlide(prevIndex);
                this.resetAutoSlide();
            }
            
            goToSlide(index) {
                this.showSlide(index);
                this.resetAutoSlide();
            }
            
            startAutoSlide() {
                this.autoSlideInterval = setInterval(() => {
                    this.nextSlide();
                }, this.slideDuration);
            }
            
            pauseAutoSlide() {
                if (this.autoSlideInterval) {
                    clearInterval(this.autoSlideInterval);
                    this.autoSlideInterval = null;
                }
            }
            
            resetAutoSlide() {
                this.pauseAutoSlide();
                this.startAutoSlide();
            }
        }
        
        // ===== Initialize Everything =====
        document.addEventListener('DOMContentLoaded', () => {
            // Initialize slideshow
            const heroSlideshow = new HeroSlideshow();
            
            // Animate hero stats numbers
            const heroStatNumbers = document.querySelectorAll('.hero-stats .stat-number');
            const heroStatsObserver = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        heroStatNumbers.forEach(stat => {
                            const target = parseInt(stat.textContent);
                            const suffix = stat.textContent.includes('%') ? '%' : 
                                          stat.textContent.includes('/') ? '/7' : '+';
                            let current = 0;
                            const increment = target / 50;
                            
                            const timer = setInterval(() => {
                                current += increment;
                                if (current >= target) {
                                    current = target;
                                    clearInterval(timer);
                                }
                                
                                if (suffix === '%') {
                                    stat.textContent = current.toFixed(1) + suffix;
                                } else if (suffix === '/7') {
                                    stat.textContent = Math.floor(current) + suffix;
                                } else {
                                    stat.textContent = Math.floor(current) + suffix;
                                }
                            }, 30);
                        });
                        heroStatsObserver.disconnect();
                    }
                });
            }, { threshold: 0.5 });
            
            heroStatsObserver.observe(document.querySelector('.hero-stats'));
            
            // Animate testimonial stats numbers
            const testimonialStats = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        const statNumbers = document.querySelectorAll('.impressive-stats .stat-number');
                        
                        statNumbers.forEach(stat => {
                            const target = parseFloat(stat.getAttribute('data-target'));
                            const suffix = stat.textContent.includes('%') ? '%' : 
                                          stat.textContent.includes('/') ? '/7' : '+';
                            let current = 0;
                            const increment = target / 50;
                            
                            const timer = setInterval(() => {
                                current += increment;
                                if (current >= target) {
                                    current = target;
                                    clearInterval(timer);
                                }
                                
                                if (suffix === '%') {
                                    stat.textContent = current.toFixed(1) + suffix;
                                } else if (suffix === '/7') {
                                    stat.textContent = Math.floor(current) + suffix;
                                } else {
                                    stat.textContent = Math.floor(current) + suffix;
                                }
                            }, 30);
                        });
                        
                        testimonialStats.disconnect();
                    }
                });
            }, { threshold: 0.5 });
            
            testimonialStats.observe(document.querySelector('.impressive-stats'));
            
            // Search functionality
            const searchInput = document.querySelector('.search-box input');
            const searchButton = document.querySelector('.search-box button');
            
            searchButton.addEventListener('click', () => {
                if (searchInput.value.trim()) {
                    alert(`Searching for: "${searchInput.value}"`);
                    searchInput.value = '';
                }
            });
            
            searchInput.addEventListener('keypress', (e) => {
                if (e.key === 'Enter') {
                    searchButton.click();
                }
            });
            
            // Animate elements on scroll
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };

            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('animate-fade-in-up');
                        observer.unobserve(entry.target);
                    }
                });
            }, observerOptions);

            // Observe all elements that should animate
            document.querySelectorAll('.feature-card, .tech-card, .process-step, .testimonial-card, .stat-card, .featured-hospitals, .featured-ceo-testimonial').forEach(el => {
                observer.observe(el);
            });
        });
        
        
        function toggleSubmenu(event, element) {
            event.preventDefault();
            event.stopPropagation();

            var parentLi = element.closest("li.has-submenu");

            // Close other open sibling dropdowns
            var siblings = parentLi.parentElement.children;

            Array.from(siblings).forEach(function(sibling) {
                if (sibling !== parentLi) {
                    sibling.classList.remove("active");

                    sibling.querySelectorAll("li.has-submenu").forEach(function(child) {
                        child.classList.remove("active");
                    });
                }
            });

            // Toggle current dropdown
            parentLi.classList.toggle("active");
        }


        // Close dropdown when clicking anywhere outside it
        document.addEventListener("click", function(event) {

            var productMenu = document.querySelector(".main-nav li.has-submenu");

            if (productMenu && !productMenu.contains(event.target)) {
                productMenu.classList.remove("active");

                productMenu.querySelectorAll("li.has-submenu").forEach(function(child) {
                    child.classList.remove("active");
                });
            }
        });
        


        function showPage(pageId) {

            // 1. Hide all module pages
            document.querySelectorAll(".main .page").forEach(function(page) {
                page.style.display = "none";
            });

            // 2. Remove previous active menu highlighting
            document.querySelectorAll(".submenu a").forEach(function(link) {
                link.classList.remove("selected-menu");
            });

            // 3. Display selected page
            var selectedPage = document.getElementById(pageId);

            if (selectedPage) {

                selectedPage.style.display = "block";

                // 4. Highlight clicked menu item
                var clickedLink = document.querySelector(
                    '.submenu a[onclick*="' + pageId + '"]'
                );

                if (clickedLink) {
                    clickedLink.classList.add("selected-menu");
                }

                // 5. Close all open dropdown menus
                document.querySelectorAll(".has-submenu").forEach(function(menu) {
                    menu.classList.remove("active");
                });

                // 6. Scroll to selected page
                window.scrollTo({
                    top: selectedPage.getBoundingClientRect().top +
                         window.pageYOffset - 100,
                    behavior: "smooth"
                });
            }
        }


    </script>
</body>
</html>