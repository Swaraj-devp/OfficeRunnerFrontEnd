<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Message</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .message-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            flex-direction: column;
        }
        
        
        
        .message {
            font-size: 1.5rem;
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        .success-message {
            color: green;
        }
        .error-message {
            color: red;
        }
        .message-icon {
            font-size: 2rem;
            margin-right: 10px;
        }
    </style>
    <script>
        setTimeout(function() {
            window.location.href = "/"; 
        }, 2000);
    </script>
</head>
<body>

    <div class="message-container">
        <c:choose>
            <c:when test="${not empty successMsg}">
                <div class="message success-message">
                    <span class="message-icon">&#10003;</span>
                    ${successMsg}
                </div>
            </c:when>
            <c:when test="${not empty errorMsg}">
                <div class="message error-message">
                    <span class="message-icon">&#x2717;</span>
                    ${errorMsg}
                </div>
            </c:when>
        </c:choose>
    </div>

</body>
</html>
