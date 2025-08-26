<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en" dir="ltr" data-nav-layout="vertical"
	data-theme-mode="light" data-header-styles="light"
	data-menu-styles="dark" data-toggled="close">

<!-- Added by HTTrack -->
<meta http-equiv="content-type" content="text/html;charset=UTF-8" />
<!-- /Added by HTTrack -->
<head>

<!-- Meta Data -->
<meta charset="UTF-8">
<meta name='viewport' content='width=device-width, initial-scale=1.0'>
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="Description"
	content="Laravel Bootstrap Responsive Admin Web Dashboard Template">
<meta name="Author" content="Spruko Technologies Private Limited">
<meta name="keywords"
	content="laravel admin panel, admin template, admin dashboard, admin, admin panel, laravel template, laravel admin, dashboard, admin dashboard template, admin panel template, template dashboard, bootstrap dashboard, bootstrap admin template, laravel dashboard, dashboard bootstrap 5">

<!-- TITLE -->
<title>Office Runner</title>

<!-- Favicon -->
<link rel="icon"
	href="<c:url value="/resources/assets/img/brand-logos/favicon.ico"/>"
	type="image/x-icon">

<!-- ICONS CSS -->
<link href="<c:url value="/resources/assets/icon-fonts/icons.css"/>"
	rel="stylesheet">

<link href="<c:url value="/resources/assets/css/custom.css"/>"
	rel="stylesheet">

<!-- Choices JS -->
<script
	src="<c:url value="/resources/assets/libs/choices.js/public/assets/scripts/choices.min.js"/>"></script>

<!-- Bootstrap Css -->
<link id="style"
	href="<c:url value="/resources/assets/libs/bootstrap/css/bootstrap.min.css"/>"
	rel="stylesheet">

<!-- Node Waves Css -->
<link
	href="<c:url value="/resources/assets/libs/node-waves/waves.min.css"/>"
	rel="stylesheet">

<!-- Simplebar Css -->
<link
	href="<c:url value="/resources/assets/libs/simplebar/simplebar.min.css"/>"
	rel="stylesheet">

<!-- Color Picker Css -->
<link rel="stylesheet"
	href="<c:url value="/resources/assets/libs/flatpickr/flatpickr.min.css"/>">
<link rel="stylesheet"
	href="<c:url value="/resources/assets/libs/%40simonwep/pickr/themes/nano.min.css"/>">

<!-- Choices Css -->
<link rel="stylesheet"
	href="<c:url value="/resources/assets/libs/choices.js/public/assets/styles/choices.min.css"/>">
<!-- APP CSS & APP SCSS -->
<link rel="preload" as="style"
	href="<c:url value="/resources/assets/app-C3rLMrk5.css"/>" />
<link rel="stylesheet"
	href="<c:url value="/resources/assets/app-C3rLMrk5.css"/>" />
<!-- Main Theme Js -->
<script src="<c:url value="/resources/assets/main.js"/>"></script>


<link rel="stylesheet"
	href="<c:url value="/resources/assets/libs/jsvectormap/css/jsvectormap.min.css"/>">
<link rel="stylesheet"
	href="<c:url value="/resources/assets/libs/swiper/swiper-bundle.min.css"/>">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<!-- Delete SweetAlert  -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<!-- End Delete SweetAlert -->


<style>
.dropdown {
	position: relative;
	display: inline-block;
}

.dropdown img {
	cursor: pointer;
}

.dropdown-content {
	display: none;
	position: absolute;
	background-color: #f1f1f1;
	min-width: 100px;
	box-shadow: 0px 8px 16px 0px rgba(0, 0, 0, 0.2);
	z-index: 1;
	border-radius: 5px;
	overflow: hidden;
}

.dropdown-content form, .dropdown-content div {
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 5px;
}

.dropdown-content button {
	background: none;
	border: none;
	color: #333;
	padding: 10px 15px;
	text-align: center;
	text-decoration: none;
	display: inline-block;
	font-size: 16px;
	transition: background-color 0.3s ease;
}

.dropdown-content button:hover {
	background-color: #ddd;
}

.dropdown-content i {
	font-size: 18px;
	color: #333;
}

.dropdown-content button:focus {
	outline: none;
}
</style>



<style type="text/css">
.logout-button {
	transition: all 0.3s ease;
	/
	Smooth
	transition
	for
	hover
	effect
	/
}

.logout-button:hover {
	background-color: #dc3545;
	/
	Change
	background
	color
	on
	hover
	/
	border-color
	:
	#dc3545;
	/
	Change
	border
	color
	on
	hover
	/
}

.sub-menu {
	display: none;
	padding-left: 20px;
}

.sub-menu.show {
	display: block;
}

.page {
	min-height: 55vh !important;
	margin-right: 30px;
}

.table.table-striped>tbody>tr:nth-of-type(odd)>* {
	--bs-table-bg-type: rgb(241 245 249/ 0%);
	color: var(--default-text-color) !important;
}
</style>


</head>

<body class="">


	<div id="loader">
		<img src="<c:url value="/resources/assets/img/media/loader.svg"/>"
			alt="">
	</div>
	<!-- Loader -->



	<div class="page">
		<!-- Main-Header -->
		<header class="app-header">

			<!-- Start::main-header-container -->
			<div class="main-header-container container-fluid">

				<!-- Start::header-content-left -->
				<div class="header-content-left">

					<!-- Start::header-element -->

					<div class="header-element">


						<div class="horizontal-logo">
							<a href="index.html" class="header-logo"> <img
								src="<c:url value="/resources/assets/img/brand-logos/desktop-logo.png"/>"
								alt="logo" class="desktop-logo"> <img
								src="<c:url value="/resources/assets/img/brand-logos/toggle-logo.png"/>"
								alt="logo" class="toggle-logo"> <img
								src="<c:url value="/resources/assets/img/brand-logos/desktop-dark.png"/>"
								alt="logo" class="desktop-dark"> <img
								src="<c:url value="/resources/assets/img/brand-logos/toggle-dark.png"/>"
								alt="logo" class="toggle-dark"> <img
								src="<c:url value="/resources/assets/img/brand-logos/desktop-white.png"/>"
								alt="logo" class="desktop-white"> <img
								src="<c:url value="/resources/assets/img/brand-logos/toggle-white.png"/>"
								alt="logo" class="toggle-white">
							</a>
						</div>
					</div>
					<!-- End::header-element -->

					<!-- Start::header-element -->
					<div class="header-element">
						<!-- Start::header-link -->
						<div class="">
							<a class="sidebar-toggle sidemenu-toggle header-link"
								data-bs-toggle="sidebar" href="javascript:void(0);"> <span
								class="sr-only">Toggle Navigation</span> <i
								class="ri-arrow-right-circle-line header-icon"></i>
							</a>
						</div>
						<!-- <a aria-label="Hide Sidebar" class="sidemenu-toggle header-link animated-arrow hor-toggle horizontal-navtoggle" data-bs-toggle="sidebar" href="javascript:void(0);"><span></span></a> -->
						<!-- End::header-link -->
					</div>
					<!-- End::header-element -->

				</div>
				<div class="header-content-right">


					<!-- Start::header-element -->
					<div class="header-element">

						<!-- End::search-bar -->
					</div>
					<!-- End::header-element -->

					<!-- Start::header-element -->
					<div class="header-element">
						<!-- Start::header-link|dropdown-toggle -->
						<a href="javascript:void(0);" class="header-link dropdown-toggle"
							id="mainHeaderProfile" data-bs-toggle="dropdown"
							data-bs-auto-close="outside" aria-expanded="false"> </a>
						<!-- Start::header-element -->
						<div class="header-element">
							<form class="d-flex align-items-center" action="search">

								<input type="text" id="searchInput" name="name"
									class="form-control" placeholder="Search..."
									onkeyup="searchByName()" aria-label="Search">
								<button type="button" class="btn btn-primary ml-2">Search</button>
							</form>
						</div>
						<!-- Start::header-content-right -->
						<div class="header-content-right">

							<!-- Start::header-element -->
							<div class="header-element">

								<!-- End::search-bar -->
							</div>
							<!-- End::header-element -->

							<!-- Start::header-element -->
							<div class="header-element">
								<!-- Start::header-link|dropdown-toggle -->
								<a href="javascript:void(0);"
									class="header-link dropdown-toggle" id="mainHeaderProfile"
									data-bs-toggle="dropdown" data-bs-auto-close="outside"
									aria-expanded="false">
									<div class="d-flex align-items-center">


										<div class="dropdown">
											<img src="/resources/assets/img/users/1.jpg" alt="img"
												width="30" height="30" class="rounded-circle"
												id="dropdownMenuButton">
											<div class="dropdown-content" id="dropdownMenu">
												<form action="#">
													<button type="submit">
														<i class="fas fa-cog"></i>
													</button>
												</form>
												<form action="<c:url value='/logout' />" method="post">
													<button type="submit">
														<i class="fas fa-sign-out-alt"></i>
													</button>
												</form>
											</div>
										</div>
									</div>
							</div>
							</a>
						</div>
						<!-- End::header-element -->


					</div>
					<!-- End::header-content-right -->

				</div>
				<!-- End::main-header-container -->
		</header>
		<!-- End Main-Header -->

		<!--Main-Sidebar-->
		<aside class="app-sidebar" id="sidebar">

			<!-- Start::main-sidebar-header -->
			<div class="main-sidebar-header">
				<a href="/home" class="header-logo"> <img
					src='<c:url value="/resources/assets/img/logos/logo.png"/>'
					width="120px" alt="logo">
				</a>
			</div>
			<!-- End::main-sidebar-header -->

			<!-- Start::main-sidebar -->
			<div class="main-sidebar " id="sidebar-scroll">

				<!-- Start::nav -->
				<nav class="main-menu-container nav nav-pills flex-column sub-open">
					<div class="slide-left" id="slide-left"></div>
					<ul class="main-menu">
						<!-- Start::slide__category -->
						<li class="slide__category"><span class="category-name">Riyality
								Softwares</span></li>
						<!-- End::slide__category -->

						<!-- Start::slide -->

						<li class="slide has-sub"><a href="/students/index"
							class="side-menu__item"> <i
								class="ri-home-8-line side-menu__icon"></i> <span
								class="side-menu__label">Dashboard</span>
						</a></li>



						<!-- End::slide -->

						<!-- Start::slide__category -->
						<li class="slide__category"><span class="category-name">Measurements</span></li>
						<!-- End::slide__category -->


						<!-- Start::slide -->
						<li class="slide has-sub"><a href="javascript:void(0);"
							class="side-menu__item"> <i
								class="ri-inbox-line side-menu__icon"></i> <span
								class="side-menu__label">Students</span> <i
								class="ri ri-arrow-right-s-line side-menu__angle"></i>
						</a>
							<ul class="sub-menu">

								<li><a href="/students/add-student-form"
									class="side-menu__item"><i
										class="ri-inbox-line side-menu__icon"></i>Add Student</a></li>
								<li><a href="/students/all-student-form"
									class="side-menu__item"><i
										class="ri-inbox-line side-menu__icon"></i>All Students</a></li>
							</ul></li>




						<li class="slide has-sub"><a href="javascript:void(0);"
							class="side-menu__item"> <i
								class="ri-inbox-line side-menu__icon"></i> <span
								class="side-menu__label">Batch</span> <i
								class="ri ri-arrow-right-s-line side-menu__angle"></i>
						</a>
							<ul class="sub-menu">

								<li><a href="/batches/add-batch-form"
									class="side-menu__item"><i
										class="ri-inbox-line side-menu__icon"></i>Add Batch</a></li>

								<li><a href="/batches/all-batch" class="side-menu__item"><i
										class="ri-inbox-line side-menu__icon"></i>All Batches</a></li>
							</ul></li>




						<li class="slide has-sub"><a href="javascript:void(0);"
							class="side-menu__item"> <i
								class="ri-inbox-line side-menu__icon"></i> <span
								class="side-menu__label">Courses</span> <i
								class="ri ri-arrow-right-s-line side-menu__angle"></i>
						</a>
							<ul class="sub-menu">

								<li class="slide has-sub"><a
									href="/courses/add-course-form" class="side-menu__item"> <i
										class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">Add Course</span>
								</a></li>
								<li class="slide has-sub"><a
									href="/courses/all-course-form" class="side-menu__item"> <i
										class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">All Courses</span>
								</a></li>
							</ul></li>



						<li class="slide has-sub"><a href="javascript:void(0);"
							class="side-menu__item"> <i
								class="ri-inbox-line side-menu__icon"></i> <span
								class="side-menu__label">Exams</span> <i
								class="ri ri-arrow-right-s-line side-menu__angle"></i>
						</a>

							<ul class="sub-menu">

								<li><a href="/exams/add-exam-form" class="side-menu__item"><i
										class="ri-inbox-line side-menu__icon"></i>Add Exam</a></li>

								<li class="slide has-sub"><a href="/exams/get-all-exams"
									class="side-menu__item"> <i
										class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">All Exams</span>
								</a></li>

							</ul></li>



						<li class="slide has-sub"><a href="javascript:void(0);"
							class="side-menu__item"> <i
								class="ri-inbox-line side-menu__icon"></i> <span
								class="side-menu__label">Teachers</span> <i
								class="ri ri-arrow-right-s-line side-menu__angle"></i>
						</a>

							<ul class="sub-menu">

								<li class="slide has-sub"><a
									href="/teachers/add-Teacher-Form" class="side-menu__item">
										<i class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">Add teacher</span>
								</a></li>
								<li class="slide has-sub"><a href="/teachers/TeacherList"
									class="side-menu__item"> <i
										class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">Teachers List</span>
								</a></li>

							</ul></li>

						<li class="slide has-sub"><a href="javascript:void(0);"
							class="side-menu__item"> <i
								class="ri-inbox-line side-menu__icon"></i> <span
								class="side-menu__label">Assignments</span> <i
								class="ri ri-arrow-right-s-line side-menu__angle"></i>
						</a>

							<ul class="sub-menu">

								<li class="slide has-sub"><a
									href="/assignment/add-assignment-Form" class="side-menu__item">
										<i class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">Add assignment</span>
								</a></li>

								<li class="slide has-sub"><a href="/mock/mockassignment"
									class="side-menu__item"> <i
										class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">Add mock</span>
								</a></li>


							</ul></li>


						<li class="slide has-sub"><a href="javascript:void(0);"
							class="side-menu__item"> <i
								class="ri-inbox-line side-menu__icon"></i> <span
								class="side-menu__label">Subjects</span> <i
								class="ri ri-arrow-right-s-line side-menu__angle"></i>
						</a>
							<ul class="sub-menu">

								<li class="slide has-sub"><a
									href="/subjects/add-Subject-page" class="side-menu__item">
										<i class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">Add subjects</span>
								</a></li>
								<li class="slide has-sub"><a
									href="/subjects/all-subject-form" class="side-menu__item">
										<i class="ri-inbox-line side-menu__icon"></i> <span
										class="side-menu__label">All subjects</span>
								</a></li>

							</ul></li>
		</aside>


		<script type="text/javascript">
			document
					.addEventListener(
							'DOMContentLoaded',
							function() {
								const dropdownButton = document
										.getElementById('dropdownMenuButton');
								const dropdownMenu = document
										.getElementById('dropdownMenu');

								dropdownButton
										.addEventListener(
												'click',
												function() {
													dropdownMenu.style.display = dropdownMenu.style.display === 'block' ? 'none'
															: 'block';
												});

								window
										.addEventListener(
												'click',
												function(event) {
													if (!event.target
															.matches('#dropdownMenuButton')) {
														if (dropdownMenu.style.display === 'block') {
															dropdownMenu.style.display = 'none';
														}
													}
												});
							});
		</script>




		<script type="text/javascript">
			function searchByName() {
				var input, filter, table, tr, td, i, txtValue;
				input = document.getElementById("searchInput");
				filter = input.value.toUpperCase();
				table = document.querySelector(".table");
				tr = table.querySelectorAll("tbody tr");

				tr.forEach(function(row) {
					td = row.getElementsByTagName("td")[0];
					if (td) {
						txtValue = td.textContent || td.innerText;
						if (txtValue.toUpperCase().indexOf(filter) > -1) {
							row.style.display = "";
						} else {
							row.style.display = "none";
						}
					}
				});
			}

			document.addEventListener("DOMContentLoaded", function() {
				const subMenus = document.querySelectorAll('.has-sub');
				subMenus.forEach(function(menu) {
					const subMenu = menu.querySelector('.sub-menu');
					menu.addEventListener('click', function() {
						subMenu.classList.toggle('show');
					});
				});
			});
		</script>