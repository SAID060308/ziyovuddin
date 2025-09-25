package com.example.hometasktomcat10.servlets;

import com.example.hometasktomcat10.entity.User;
import com.example.hometasktomcat10.utils.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/login")
public class Login extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User admin = UserService.findUserByEmail(email);

        if (admin == null || !password.equals(admin.getPassword())) {
            resp.sendRedirect("login.jsp?error=1");
        } else {
            req.getSession().setAttribute("user", admin);
            resp.sendRedirect("users.jsp");
        }
    }
}
