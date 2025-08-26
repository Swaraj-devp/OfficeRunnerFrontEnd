<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Error</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f2f2f2;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .error-container {
        background-color: #fff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        text-align: center;
    }
    .error-message {
        color: #e74c3c;
        font-size: 1.5em;
        margin-bottom: 20px;
    }
    .error-icon {
        color: #e74c3c;
        margin-right: 10px;
    }
    .back-link {
        display: inline-block;
        padding: 10px 20px;
        background-color: #e74c3c;
        color: white;
        text-decoration: none;
        border-radius: 5px;
        transition: background-color 0.3s;
    }
    .back-link:hover {
        background-color: #c0392b;
    }
</style>
</head>
<body>
<div class="error-container">
    <div class="error-message">
        <i class="fas fa-exclamation-circle error-icon"></i>
        <span>${errorMsg}</span>
    </div>
    <a href="/" class="back-link">Go to Login Page</a>
</div>

</body>
</html>
