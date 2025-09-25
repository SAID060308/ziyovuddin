<%--
  Created by IntelliJ IDEA.
  User: user
  Date: 4/1/2025
  Time: 9:09 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tasdiqlash Kodingiz</title>
    <!-- Bootstrap CSS ulash -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .error-text {
            color: red;
            font-size: 14px;
            margin-top: 5px;
        }
        body {
            background-color: #f8f9fa;
        }
        .container {
            max-width: 400px;
            margin-top: 100px;
        }
    </style>
</head>
<body>
<%
    String currentPage = request.getParameter("page");
    String first_name = request.getParameter("first_name");
    String last_name = request.getParameter("last_name");
%>
<div class="container text-center">
    <div class="card shadow-lg p-4">
        <h3 class="mb-3">Tasdiqlash kodingizni kiriting</h3>
        <p class="text-muted">Sizning emailingizga kod yuborildi. Iltimos, uni kiriting.</p>


        <form action="/verified" method="post">
            <input type="hidden" name="page" value="<%=currentPage%>">
            <input type="hidden" name="first_name" value= "<%=first_name%>">
            <input type="hidden" name="last_name" value= "<%=last_name%>">
            <div class="mb-3">
                <input type="text" class="form-control text-center" name="verificationCode" placeholder="123456" required>
            </div>
            <% if (request.getParameter("error") != null) { %>
            <div class="mb-3 error-text">
                Kod notogri,qayta kiritib koring
            </div>
            <% } %>
            <button type="submit" class="btn btn-primary w-100">Tasdiqlash</button>
        </form>

    </div>
</div>
</body>
</html>
