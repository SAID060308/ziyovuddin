<%@ page import="static com.example.hometasktomcat10.config.MyListener.EMF" %>
<%@ page import="jakarta.persistence.EntityManager" %>
<%@ page import="com.example.hometasktomcat10.entity.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="jakarta.persistence.TypedQuery" %>
<%@ page import="java.util.Objects" %>
<%@ page import="com.example.hometasktomcat10.entity.Region" %>
<%@ page import="com.example.hometasktomcat10.entity.Gender" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Foydalanuvchilar Ro‘yxati</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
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
    List<Region> regions = new ArrayList<>();
    Integer currentPage = Integer.parseInt(Objects.requireNonNullElse(request.getParameter("page"),"1"));
    String first_name = Objects.requireNonNullElse(request.getParameter("first_name"),"");
    String last_name = Objects.requireNonNullElse(request.getParameter("last_name"),"");
    String age = request.getParameter("age");
    String exp = request.getParameter("experience");
    String gender = request.getParameter("gender");
    String region = request.getParameter("region");
    long totalPage = 0;
    List<User> users = new ArrayList<>();
    try (EntityManager entityManager = EMF.createEntityManager()){
        regions = entityManager.createQuery("select r from Region r").getResultList();
        String baseQuery = "SELECT u FROM User u WHERE u.firstName ILIKE CONCAT(:first_name, '%') AND u.lastName ILIKE CONCAT(:last_name, '%')";
        String countQuery = "SELECT COUNT(u) FROM User u WHERE   u.firstName ILIKE CONCAT(:first_name, '%') AND u.lastName ILIKE CONCAT(:last_name, '%')";

        if (age != null && !age.isEmpty()&&!age.equals("null")) {
            baseQuery += " AND u.age = :age";
            countQuery += " AND u.age = :age";
        }
        if (exp != null && !exp.isEmpty()&&!exp.equals("null")){
            baseQuery += " AND u.jobExperience = :exper";
            countQuery += " AND u.jobExperience = :exper";
        }
        if (gender != null && !gender.isEmpty()&&!gender.equals("null")){
            baseQuery += " AND u.gender = :gender";
            countQuery += " AND u.gender = :gender";
        }
        if (region != null && !region.isEmpty()&&!region.equals("null")) {
            baseQuery += " AND u.address.region.name = :region";
            countQuery += " AND u.address.region.name = :region";
        }
        TypedQuery<User> typedQuery = entityManager.createQuery(baseQuery, User.class);
        typedQuery.setParameter("first_name", first_name);
        typedQuery.setParameter("last_name", last_name);

        System.out.println(age);

        if (age != null && !age.isEmpty() && !age.equals("null")) {
            typedQuery.setParameter("age", age);
        }
        if (exp != null && !exp.isEmpty() &&!exp.equals("null")){
            typedQuery.setParameter("exper",exp);
        }
        if (gender != null && !gender.isEmpty() && !gender.equals("null")){
            Gender gender1 = Gender.valueOf(gender);
            typedQuery.setParameter("gender",gender1);
        }
        if (region != null && !region.isEmpty()&&!region.equals("null")) {
            typedQuery.setParameter("region", region);
        }


        typedQuery.setFirstResult((currentPage - 1) * 10);
        typedQuery.setMaxResults(10);
        users = typedQuery.getResultList();

        TypedQuery<Long> typedQuery1 = entityManager.createQuery(countQuery, Long.class);
        typedQuery1.setParameter("first_name", first_name);
        typedQuery1.setParameter("last_name", last_name);

        if (age != null && !age.isEmpty() && !age.equals("null")) {
            typedQuery1.setParameter("age", age);
        }
        if (exp != null && !exp.isEmpty() && !exp.equals("null")){
            typedQuery1.setParameter("exper",exp);
        }
        if (gender != null && !gender.isEmpty()&&!gender.equals("null")){
            Gender gender1 = Gender.valueOf(gender);
            typedQuery1.setParameter("gender",gender1);
        }
        if (region != null && !region.isEmpty()&&!region.equals("null")) {
            typedQuery1.setParameter("region", region);
        }

        totalPage = (long) Math.ceil(typedQuery1.getSingleResult() / 10.0);
    }
%>
<div class="container">
    <h2>Foydalanuvchilar Ro‘yxati</h2>
    <div class="card p-4 shadow-sm">
        <form class="row g-2" action="?">
            <div class="col-md-3">
                <input type="text" class="form-control" placeholder="First Name" name="first_name" value="<%=first_name%>">
            </div>
            <div class="col-md-3">
                <input type="text" class="form-control" placeholder="Last Name" name="last_name" value="<%=last_name%>">
            </div>
            <div class="col-md-2">
                <input type="number" class="form-control" placeholder="Age" name="age" value="<%=age%>">
            </div>
            <div class="col-md-2">
                <input type="number" class="form-control" placeholder="Experience" name="experience" value="<%=exp%>">
            </div>
            <div class="col-md-2 d-flex align-items-center">
                <div class="form-check me-2">
                    <input class="form-check-input" type="radio" name="gender" value="MALE" id="male" <%= ("MALE".equals(request.getParameter("gender"))) ? "checked" : "" %>>
                    <label class="form-check-label" for="male">Male</label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="gender" value="FEMALE" id="female" <%= ("FEMALE".equals(request.getParameter("gender"))) ? "checked" : "" %>>
                    <label class="form-check-label" for="female">Female</label>
                </div>
            </div>
            <div class="col-md-3">
                <select class="form-select" name="region">
                    <option disabled selected>Region</option>
                    <% for (Region r : regions) { %>
                    <option value="<%= r.getName() %>" <%= (r.getName().equals(region)) ? "selected" : "" %>><%= r.getName() %></option>
                    <% } %>
                </select>
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-dark w-100">Filter</button>
            </div>
        </form>
    </div>

    <div class="table-responsive mt-3">
        <table class="table table-hover table-bordered">
            <thead>
            <tr>
                <th>Ism</th>
                <th>Familiya</th>
                <th>Yoshi</th>
                <th>Jinsi</th>
                <th>Ish Tajribasi (yil)</th>
                <th>Hudud</th>
            </tr>
            </thead>
            <tbody>
            <% for (User user : users) { %>
            <tr>
                <td><%= user.getFirstName() %></td>
                <td><%= user.getLastName() %></td>
                <td><%= user.getAge() %></td>
                <td><%= user.getGender() %></td>
                <td><%= user.getJobExperience() %></td>
                <td><%= user.getAddress().getRegion().getName() %></td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <div class="d-flex justify-content-center mt-3">
        <% for (int i = 1; i <= totalPage; i++) { %>
        <a class="btn btn-<%= currentPage == i ? "success" : "secondary" %> mx-1" href="?page=<%=i%>&first_name=<%=first_name%>&last_name=<%=last_name%>&age=<%=age%>&experience=<%=exp%>&gender=<%=gender%>&region=<%=region%>"><%=i%></a>
        <% } %>
    </div>
</div>
</body>
</html>
