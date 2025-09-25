<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .error-text {
            color: red;
            font-size: 14px;
            margin-top: 5px;
        }
    </style>
</head>
<body class="d-flex justify-content-center align-items-center vh-100 bg-light">
<div class="card shadow-lg p-4" style="width: 350px;">
    <h3 class="text-center mb-3">Login</h3>

    <form action="/login" method="post">
        <!-- Email Input -->
        <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="email" id="email" name="email" class="form-control" required>
        </div>

        <!-- Password Input -->
        <div class="mb-3">
            <label for="password" class="form-label">Parol</label>
            <input type="password" id="password" name="password" class="form-control" required>
        </div>

        <!-- Bitta umumiy xato xabari (inputlar ostida) -->
        <% if (request.getParameter("error") != null) { %>
        <div class="error-text">
            Email yoki parol noto‘g‘ri!
        </div>
        <% } %>

        <button type="submit" class="btn btn-primary w-100 mt-3">Kirish</button>
    </form>
</div>
</body>
</html>