package com.example.hometasktomcat10.servlets;

import com.example.hometasktomcat10.utils.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/book")
public class BookServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int currentPage = Integer.parseInt(req.getParameter("page"));
        String book = req.getParameter("book");
        String first_name = req.getParameter("first_name");
        String last_name = req.getParameter("last_name");
        String userId = req.getParameter("submit");
        UserService.setBook(Integer.parseInt(book),Integer.parseInt(userId));
        resp.sendRedirect("/users.jsp?page="+currentPage + "&first_name="+first_name + "&last_name="+last_name);
    }
}
