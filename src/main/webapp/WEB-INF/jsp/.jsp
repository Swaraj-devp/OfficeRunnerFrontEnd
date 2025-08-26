<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Message Page</title>
    <!-- Include Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" integrity="sha512-N1L6V+Kf0t7mrY9cFqKxZ10uakDk3FpM/0Ee8T0a1XttcDKw0SgWObO5l8T5oJHN5px1hEdGdW9fNiIbRwGpJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        .successMessage {
            color: green;
        }
        .errorMessage {
            color: red;
        }
    </style>
</head>
<body>
    <div id="messageContainer">
        <!-- Success message with icon -->
        <p th:if="${not #strings.isEmpty(successMsg)}" class="successMessage">
            <i class="fas fa-check-circle"></i> <span th:text="${successMsg}"></span>
        </p>
        <!-- Error message with icon -->
        <p th:if="${not #strings.isEmpty(errorMsg)}" class="errorMessage">
            <i class="fas fa-times-circle"></i> <span th:text="${errorMsg}"></span>
        </p>
    </div>

    <script>
        // Timeout function to redirect after 2 seconds
        setTimeout(function() {
            window.location.href = "/another-page"; // Replace with your actual redirect URL
        }, 2000); // 2000 milliseconds = 2 seconds
    </script>
</body>
</html>
