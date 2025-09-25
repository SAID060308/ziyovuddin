package com.example.hometasktomcat10.servlets;

import com.example.hometasktomcat10.utils.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/bookTake")
public class BookTake extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String page = req.getParameter("page");
        String first_name = req.getParameter("first_name");
        String last_name = req.getParameter("last_name");
        String userId = req.getParameter("take");
        UserService.BookTake(Integer.parseInt(userId));
        resp.sendRedirect("users.jsp?page=" + page + "&first_name=" + first_name + "&last_name=" + last_name);
    }
}
