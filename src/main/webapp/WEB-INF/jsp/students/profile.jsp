<%-- <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" isELIgnored="false"%>
    
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Page</title>
    <jsp:include page="../modules/header.jsp" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #fff8f4;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .profile-container {
            max-width: 600px; /* Adjusted max-width */
            width: 100%;
            padding: 30px; /* Adjusted padding */
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            height: auto; /* Let the height adjust based on content */
            overflow: hidden; /* Remove scrolling */
            box-sizing: border-box;
            text-align: center; /* Center align the container */
        }
        .profile-header {
            margin-bottom: 20px; /* Increased bottom margin */
        }
        .profile-header h2 {
            margin: 0;
            font-size: 1.5rem;
        }
        .profile-content {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: center; /* Center align items */
        }
        .profile-item {
            flex: 1;
            min-width: 250px; /* Adjusted minimum width */
            text-align: left; /* Align text left within items */
        }
        .profile-item label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px; /* Increased bottom margin */
        }
        .profile-item input,
        .profile-item p {
            width: 100%;
            margin-bottom: 10px;
            padding: 10px;
            background-color: #f9f9f9;
            border-radius: 5px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }
        .profile-item p {
            margin: 0; /* Reset margin for paragraphs */
            padding: 8px 10px; /* Adjusted padding for paragraphs */
        }
        .form-actions {
            text-align: center;
            margin-top: 20px; /* Increased top margin */
        }
        .form-actions button {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            background-color: #007bff;
            color: white;
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <div class="profile-header">
            <h2>Profile Page</h2>
        </div>
        <form action="/students/update" method="post">
            <div class="profile-content">
                <div class="profile-item">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" value="${student.name}" required>
                </div>
                <div class="profile-item">
                    <label for="contact">Contact:</label>
                    <input type="text" id="contact" name="contact" value="${student.contact}" required>
                </div>
                <div class="profile-item">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="${student.email}" required>
                </div>
                <div class="profile-item">
                    <label for="address">Address:</label>
                    <input type="text" id="address" name="address" value="${student.address}" required>
                </div>
                <div class="profile-item">
                    <label for="gender">Gender:</label>
                    <p>${student.gender}</p>
                </div>
                <div class="profile-item">
                    <label for="birth_date">Birth Date:</label>
                    <input type="date" id="birth_date" name="birthDate" value="${student.birthDate}" required>
                </div>
                <div class="profile-item">
                    <label for="joining_date">Joining Date:</label>
                    <input type="date" id="joining_date" name="joiningDate" value="${student.joiningDate}" required>
                </div>
                <div class="profile-item">
                    <label for="qualification">Qualification:</label>
                    <input type="text" id="qualification" name="qualification" value="${student.qualification}" required>
                </div>
                <div class="profile-item">
                    <label for="batch">Batch:</label>
                    <input type="number" id="batch" name="batch" value="${student.batch}" required>
                </div>
                <div class="profile-item">
                    <label for="course_id">Course Id:</label>
                    <input type="number" id="course_id" name="courseId" value="${student.courseId}" required>
                </div>
                <div class="profile-item">
                    <label for="status">Status:</label>
                    <input type="text" id="status" name="status" value="${student.status}" required>
                </div>
            </div>
            <div class="form-actions">
                <button type="submit">Save</button>
            </div>
        </form>
    </div>
</body>
</html>
 --%>