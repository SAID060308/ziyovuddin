<%@ page import="java.util.List" %>
<%@ page import="com.example.hometasktomcat10.entity.User" %>
<%@ page import="java.util.Objects" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="jakarta.persistence.EntityManager" %>
<%@ page import="static com.example.hometasktomcat10.config.MyListener.EMF" %>
<%@ page import="jakarta.persistence.TypedQuery" %>
<%@ page import="com.example.hometasktomcat10.entity.Status" %><%--
  Created by IntelliJ IDEA.
  User: user
  Date: 4/2/2025
  Time: 7:51 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        .text-danger {
            font-size: 14px;
            margin-top: 5px;
            color: #dc3545;
            font-weight: bold;
            animation: fadeIn 0.3s;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        body {
            background-color: #f8f9fa;
        }

        .container {
            margin-top: 30px;
        }

        h2 {
            font-weight: bold;
            text-align: center;
            margin-bottom: 20px;
        }

        .form-control, .form-select {
            margin-bottom: 10px;
        }

        table {
            border-radius: 10px;
            overflow: hidden;
        }

        th {
            background-color: #343a40;
            color: white;
            text-align: center;
        }

        td {
            text-align: center;
            vertical-align: middle;
        }

        tr:hover {
            background-color: #e9ecef;
            transition: 0.3s;
        }
    </style>
</head>
<body>
<%
    Integer currentPage;
    String first_name = Objects.requireNonNullElse(request.getParameter("first_name"), "");
    String last_name = Objects.requireNonNullElse(request.getParameter("last_name"), "");
    String added = request.getParameter("added");
    long totalPage = 0;
    List<User> users = new ArrayList<>();
    try (EntityManager entityManager = EMF.createEntityManager()) {
        String baseQuery = "SELECT u FROM User u WHERE u.role != 'ADMIN' AND u.firstName ILIKE CONCAT(:first_name, '%') AND u.lastName ILIKE CONCAT(:last_name, '%') order by id";
        String countQuery = "SELECT COUNT(u) FROM User u WHERE u.role != 'ADMIN' AND  u.firstName ILIKE CONCAT(:first_name, '%') AND u.lastName ILIKE CONCAT(:last_name, '%')";

        TypedQuery<Long> typedQuery1 = entityManager.createQuery(countQuery, Long.class);
        typedQuery1.setParameter("first_name", first_name);
        typedQuery1.setParameter("last_name", last_name);

        totalPage = (long) Math.ceil(typedQuery1.getSingleResult() / 3.0);
        currentPage = Integer.parseInt(Objects.requireNonNullElse(request.getParameter("page"), "1"));
        if (totalPage!=0&currentPage>totalPage){
            currentPage = (int) totalPage;
        }
        if (added!=null&&currentPage<totalPage){
            currentPage = (int)totalPage;
        }
        TypedQuery<User> typedQuery = entityManager.createQuery(baseQuery, User.class);
        typedQuery.setParameter("first_name", first_name);
        typedQuery.setParameter("last_name", last_name);

        typedQuery.setFirstResult((currentPage - 1) * 3);
        typedQuery.setMaxResults(3);
        users = typedQuery.getResultList();


    }
%>

<div class="container">
    <h2>Foydalanuvchilar Ro‘yxati</h2>
    <div class="table-responsive">
        <div class="container">
            <div class="row">
                <div class="col-md-12">
                    <div class="card p-3">
                        <div class="row">
                            <!-- Input va Filter button -->
                            <div class="col-md-5">
                                <form action="?">
                                    <div class="row">
                                        <div class="col">
                                            <input class="form-control" placeholder="First Name" type="text"
                                                   name="first_name" value="<%=first_name%>">
                                        </div>
                                        <div class="col">
                                            <input class="form-control" placeholder="Last Name" type="text"
                                                   name="last_name" value="<%=last_name%>">
                                        </div>
                                        <div class="col-auto">
                                            <button class="btn btn-info">Filter</button>
                                        </div>
                                    </div>
                                </form>
                            </div>

                            <!-- Register button -->
                            <div class="col-md-7 text-end">
                                <form action="register.jsp">
                                    <input type="hidden" name="page" value="<%=currentPage%>">
                                    <input type="hidden" name="first_name" value= "<%=first_name%>">
                                    <input type="hidden" name="last_name" value= "<%=last_name%>">
                                    <button class="btn btn-success">Register</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <form></form>
        <table class="table table-hover table-bordered">
            <thead>
            <tr>
                <th>Ism</th>
                <th>Familiya</th>
                <th>Kitoblari</th>
                <th>Status</th>
                <th>Action</th>

            </tr>
            </thead>
            <tbody>
            <% for (User user : users) { %>
            <tr>
                <td><%= user.getFirstName() %>
                </td>
                <td><%= user.getLastName() %>
                </td>
                <td style="position: relative;">
                    <form id="bookForm_<%=user.getId()%>" action="book.jsp" method="POST">
                        <input type="hidden" name="page" value="<%=currentPage%>">
                        <input type="hidden" name="first_name" value= "<%=first_name%>">
                        <input type="hidden" name="last_name" value= "<%=last_name%>">
                        <input type="hidden" name="userId" value="<%=user.getId()%>">
                        <button
                                type="button"
                                onclick="checkStatus(<%=user.getId()%>, <%=Objects.equals(user.getStatus(), Status.IN)%>)"
                                class="btn btn-<%=user.getBook()==null?"secondary":"success"%> form-control">
                            book
                        </button>
                        <div id="errorMsg_<%=user.getId()%>" class="text-danger" style="display: none;"></div>
                    </form>
                </td>
                <td>
                    <form action="/inout" method="post">
                        <input type="hidden" name="page" value="<%=currentPage%>">
                        <input type="hidden" name="first_name" value= "<%=first_name%>">
                        <input type="hidden" name="last_name" value= "<%=last_name%>">
                        <button name="in" value="<%=user.getId()%>"
                                class="btn btn-<%=(user.getStatus() != null&&user.getStatus() == Status.IN)?"success":"secondary"%>">
                            In
                        </button>
                        <button name="out" value="<%=user.getId()%>"
                                onclick="return checkBook(<%=user.getBook() != null%>,<%=user.getId()%>)"
                                class="btn btn-<%=(user.getStatus() != null&&user.getStatus() == Status.OUT)?"success":"secondary"%>">
                            Out
                        </button>
                    </form>
                    <div id="bookWarning_<%=user.getId()%>" class="text-danger" style="display: none;">
                        ⚠️ Kitobni qaytaring!
                    </div>
                </td>
                <td>
                    <form action="/deleteUser" method="post" onsubmit="return kitobBorliginiTekshirish(<%=user.getBook() != null%>, <%=user.getId()%>)">
                        <input type="hidden" name="page" value="<%=currentPage%>">
                        <input type="hidden" name="first_name" value= "<%=first_name%>">
                        <input type="hidden" name="last_name" value= "<%=last_name%>">
                        <button class="btn btn-danger form-control" name="delete" value="<%=user.getId()%>">O'chirish</button>
                    </form>
                    <div id="deleteXabari_<%=user.getId()%>" class="text-danger" style="display: none;">
                        ⚠️ Kiitobni qaytaring!
                    </div>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
        <%for (int i = 1; i <= totalPage; i++) {%>
        <a class="btn btn-<%= currentPage == i ? "success" : "dark" %> m-1"
           href="?page=<%=i%>&first_name=<%=first_name%>&last_name=<%=last_name%>"><%=i%>
        </a>
        <%}%>
    </div>
</div>
<script>
    function checkStatus(userId, isIn) {
        var errorMsg = document.getElementById("errorMsg_" + userId);

        if (!isIn) {
            errorMsg.textContent = "⚠️IN ga oting!";
            errorMsg.style.display = "block";

            setTimeout(function() {
                errorMsg.style.display = "none";
            }, 3000);
        } else {
            // Aniq formani submit qilish
            document.getElementById("bookForm_" + userId).submit();
        }
    }
    function checkBook(hasBook,userId) {
        if (hasBook) {
            // Xabarni ko'rsatish
            event.preventDefault(); // Formni yubormaslik
            const warningDiv = document.getElementById("bookWarning_" + userId);
            warningDiv.style.display = "block";

            // 3 soniyadan keyin xabarni yashirish
            setTimeout(() => {
                warningDiv.style.display = "none";
            }, 3000);
            return false;
        }
        return true; // Agar kitob bo'lmasa, formni yuborish
    }
    function kitobBorliginiTekshirish(kitobBor, foydalanuvchiId) {
        if (kitobBor) {
            // Xabarni ko'rsatish
            event.preventDefault(); // Formni yubormaslik
            const xabarDiv = document.getElementById("deleteXabari_" + foydalanuvchiId);
            xabarDiv.style.display = "block";

            setTimeout(() => {
                xabarDiv.style.display = "none";
            }, 3000);
            return false;
        }
        return true;
    }
</script>
</body>
</html>
