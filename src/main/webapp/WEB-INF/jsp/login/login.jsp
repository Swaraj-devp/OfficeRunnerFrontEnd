<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en" dir="ltr" data-nav-layout="vertical" data-vertical-style="overlay" data-theme-mode="light" data-header-styles="light" data-menu-styles="light" data-toggled="close">
    <head>
        <meta charset="UTF-8">
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="Description" content="Laravel Bootstrap Responsive Admin Web Dashboard Template">
        <meta name="Author" content="Spruko Technologies Private Limited">
        <meta name="keywords" content="admin template,admin dashboard,template dashboard,admin panel,bootstrap admin,admin,dashboard,html,admin dashboard template,html template,bootstrap template,admin panel template,bootstrap admin template,bootstrap 5 admin template,html and css">

        <title>Office Runner</title>

        <link rel="modulepreload" href="https://laravelui.spruko.com/synto/build/assets/authentication-main-DGw6GqpV.js" />
        <script type="module" src="https://laravelui.spruko.com/synto/build/assets/authentication-main-DGw6GqpV.js"></script>
        
        <link rel="icon" href="https://laravelui.spruko.com/synto/build/assets/img/brand-logos/favicon.ico" type="image/x-icon">

        <link href="<c:url value='/resources/assets/css/custom.css' />" rel="stylesheet">

        <link id="style" href="https://laravelui.spruko.com/synto/build/assets/libs/bootstrap/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://laravelui.spruko.com/synto/build/assets/icon-fonts/icons.css" rel="stylesheet">
        <link rel="preload" as="style" href="https://laravelui.spruko.com/synto/build/assets/app-C3rLMrk5.css" />
        <link rel="stylesheet" href="https://laravelui.spruko.com/synto/build/assets/app-C3rLMrk5.css" />


        <style>
            .error-message {
                color: red;
                display: none;
                text-align: center;
                margin-bottom: 10px;
            }

            .form-label {
                font-size: 1.1rem;
                font-weight: bold;
            }

            .form-label:hover {
                color: #0056b3;
            }

            .form-control {
                border-radius: 0.5rem;
            }

            .btn-primary {
                font-size: 1.1rem;
                font-weight: bold;
                border-radius: 0.5rem;
            }

            .btn-primary:hover {
                font-size: 1rem;
                font-weight: bolder;
            }

            .card {
                border-radius: 2rem;
            }

            .reset-password-link {
                font-size: 0.9rem; /* Reduce font size */
                text-decoration: none; /* Remove underline */
                color: #28a745; /* Green color */
                transition: color 0.3s ease; /* Smooth color transition on hover */
            }

            .reset-password-link:hover {
                color: #218838; /* Darker green color on hover */
            }
        </style>
    </head>

    <body class="login-page">
        <div class="container-lg">
            <div class="row justify-content-center align-items-center authentication authentication-basic h-100">
                <div class="col-xxl-4 col-xl-5 col-lg-5 col-md-6 col-sm-8 col-12">
                    <div class="my-4 d-flex justify-content-center">
                        <a href="#">
                            <h1 style="font-family: cursive;">Office Runner</h1>
                        </a>
                    </div>
                    
                    <c:if test="${not empty errorMsg}">
                        <div class="error-message">
                            <c:out value="${errorMsg}"/>
                        </div>
                    </c:if>
                    
                    <div class="card custom-card">
                        <div class="card-body">
                            <div class="authentication-cover">
                                <div class="authentication-cover-content">
                                    <p class="h4 fw-bold mb-2 text-center">Sign up</p>
                                    <div class="row gy-3">
                                        <form action="/validateLogin" method="post" novalidate>
                                            <div class="col-xl-12 mb-3">
                                                <label for="signup-Email" class="form-label text-default">Username</label>
                                                <input type="text" class="form-control form-control-lg" id="signup-Email" name="username" placeholder="Username" required>
                                            </div>
                                            <div class="col-xl-12 mb-3">
                                                <label class="form-label text-default d-block">Password
                                                    <a href="${pageContext.request.contextPath}/change" class="float-end text-success reset-password-link">Reset password?</a>
                                                </label>
                                                <div class="input-group">
                                                    <input type="password" class="form-control form-control-lg" id="signup-password" name="password" placeholder="Password" required>
                                                </div>
                                            </div>
                                            <div class="col-xl-12 d-grid mt-2">
                                                <button type="submit" class="btn btn-lg btn-primary">Sign Up</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
       <script src="https://laravelui.spruko.com/synto/build/assets/libs/bootstrap/js/bootstrap.bundle.min.js"></script>
        <script>
            window.onload = function() {
                var errorMsg = document.querySelector('.error-message');
                if (errorMsg && errorMsg.innerHTML.trim() !== '') {
                    errorMsg.style.display = 'block';
                    setTimeout(function() {
                        errorMsg.style.display = 'none';
                    }, 2000);
                }
            };
        </script>
    </body>
</html>
