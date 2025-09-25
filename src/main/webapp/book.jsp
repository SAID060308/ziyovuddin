<%@ page import="java.util.List" %>
<%@ page import="com.example.hometasktomcat10.entity.Book" %>
<%@ page import="jakarta.persistence.EntityManager" %>
<%@ page import="static com.example.hometasktomcat10.config.MyListener.EMF" %>
<%@ page import="jakarta.persistence.TypedQuery" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.example.hometasktomcat10.entity.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Kitoblar ro'yxati</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f8f9fa;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 50%;
            text-align: center;
        }
        table {
            margin-top: 20px;
        }
    </style>
</head>
<body>
<div class="container">
    <%
        Integer currentPage = Integer.parseInt(request.getParameter("page"));
        String first_name = request.getParameter("first_name");
        String last_name = request.getParameter("last_name");
        List<Book> books = new ArrayList<>();
        Book currentBook = null;
        User currentUser = null;
        try (EntityManager entityManager = EMF.createEntityManager()) {
            TypedQuery<Book> query = entityManager.createQuery("SELECT b FROM Book b", Book.class);
            books = query.getResultList();
            currentUser = entityManager.find(User.class, Integer.parseInt(request.getParameter("userId")));
            currentBook = currentUser.getBook();
        }
    %>

    <h2 class="mb-4">Kitoblar ro'yxati</h2>

    <% if (currentBook == null) { %>
    <form action="/book" method="post" onsubmit="return validateBookSelection()">
        <input type="hidden" name="page" value="<%=currentPage%>">
        <input type="hidden" name="first_name" value= "<%=first_name%>">
        <input type="hidden" name="last_name" value= "<%=last_name%>">
        <div class="mb-3">
            <select name="book" id="bookSelect" class="form-select" required>
                <option value="" disabled selected>Kitob tanlang</option>
                <% for (Book book : books) { %>
                <option value="<%=book.getId()%>"><%=book.getName()%></option>
                <% } %>
            </select>
        </div>
        <button name="submit" value="<%=request.getParameter("userId")%>" class="btn btn-success w-100">Tanlash</button>
    </form>
    <% } else { %>
    <form action="/bookTake" method="post">
        <input type="hidden" name="page" value="<%=currentPage%>">
        <input type="hidden" name="first_name" value= "<%=first_name%>">
        <input type="hidden" name="last_name" value= "<%=last_name%>">
        <table class="table table-bordered">
            <thead class="table-dark">
            <tr>
                <th scope="col">Kitob nomi</th>
                <th scope="col">Harakat</th>
            </tr>
            </thead>
            <tbody>
            <tr>
                <td><%=currentBook.getName()%></td>
                <td>
                    <button name="take" value="<%=currentUser.getId()%>" class="btn btn-primary">Olish</button>
                </td>
            </tr>
            </tbody>
        </table>
    </form>
    <% } %>

    <a href="users.jsp?page=<%=currentPage%>&first_name=<%=first_name%>&last_name=<%=last_name%>" class="btn btn-secondary mt-3">Orqaga</a>
</div>
<script>
    function validateBookSelection() {
        const select = document.getElementById('bookSelect');
        if (select.value === "") {
            alert("Iltimos, kitob tanlang!");
            return false;
        }
        return true;
    }
</script>
</body>
</html>
