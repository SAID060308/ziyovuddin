<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Foydalanuvchi Ro'yxatdan O'tish</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .container {
            max-width: 400px;
            margin-top: 50px;
        }
        .card {
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
        }
        .error-message {
            color: #dc3545;
            font-size: 0.875rem;
            margin-top: 0.25rem;
            display: none;
        }
    </style>
</head>
<body>
<%
    String currentPage = request.getParameter("page");
    String first_name = request.getParameter("first_name");
    String last_name = request.getParameter("last_name");
%>
<div class="container">
    <div class="card shadow-lg p-4">
        <h2 class="text-center text-primary mb-4">Foydalanuvchi Ro'yxatdan O'tish</h2>
        <form action="/verify" method="post" onsubmit="return validateForm()">
            <input type="hidden" name="page" value="<%=currentPage%>">
            <input type="hidden" name="first_name" value="<%=first_name%>">
            <input type="hidden" name="last_name" value="<%=last_name%>">

            <div class="mb-3">
                <label for="firstName" class="form-label">Ism:</label>
                <input type="text" id="firstName" name="firstName" class="form-control" required>
            </div>

            <div class="mb-3">
                <label for="lastName" class="form-label">Familiya:</label>
                <input type="text" id="lastName" name="lastName" class="form-control" required>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email manzil:</label>
                <input type="email" id="email" name="email" class="form-control" required>
                <div id="emailError" class="error-message">Emailni togri kiriting!</div>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Parol:</label>
                <input type="password" id="password" name="password" class="form-control" required minlength="4">
                <div id="passwordError" class="error-message">Parol kamida 4 belgidan iborat bo'lishi kerak!</div>
            </div>

            <div class="mb-3">
                <label for="password_repeat" class="form-label">Parolni takrorlang:</label>
                <input type="password" id="password_repeat" name="password_repeat" class="form-control" required>
                <div id="passwordMatchError" class="error-message">Parollar mos kelmadi!</div>
            </div>

            <button type="submit" class="btn btn-primary w-100 py-2">Ro'yxatdan o'tish</button>
        </form>
    </div>
</div>

<script>
    function validateForm() {
        const email = document.getElementById("email").value;
        const emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

        if (!emailRegex.test(email)) {
            document.getElementById("emailError").style.display = "block";
            return false;
        } else {
            document.getElementById("emailError").style.display = "none";
        }

        const password = document.getElementById("password").value;
        if (password.length < 4) {
            document.getElementById("passwordError").style.display = "block";
            return false;
        } else {
            document.getElementById("passwordError").style.display = "none";
        }

        const confirmPassword = document.getElementById("password_repeat").value;
        if (password !== confirmPassword) {
            document.getElementById("passwordMatchError").style.display = "block";
            return false;
        } else {
            document.getElementById("passwordMatchError").style.display = "none";
        }

        return true;
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>