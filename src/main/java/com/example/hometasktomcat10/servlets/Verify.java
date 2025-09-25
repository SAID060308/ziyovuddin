package com.example.hometasktomcat10.servlets;

import com.example.hometasktomcat10.entity.UserDTO;
import com.example.hometasktomcat10.utils.EmailSender;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/verify")
public class Verify extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String page = req.getParameter("page");
        String first_name = req.getParameter("first_name");
        String last_name = req.getParameter("last_name");
        String password = req.getParameter("password");
        String passwordRepeat = req.getParameter("password_repeat");
        if (!password.equals(passwordRepeat)) {
            resp.sendRedirect("register.jsp?page=" + page);
            return;
        }
        String verifyCode = EmailSender.generateCode();
        UserDTO userDTO = new UserDTO(req, verifyCode);
        req.getSession().setAttribute("userDTO", userDTO);
        Thread thread = new Thread(() -> {
            EmailSender.sendEmail(userDTO.getEmail(), verifyCode);
        });
        thread.start();
        resp.sendRedirect("verify.jsp?page=" + page + "&first_name=" + first_name + "&last_name=" + last_name);
    }
}