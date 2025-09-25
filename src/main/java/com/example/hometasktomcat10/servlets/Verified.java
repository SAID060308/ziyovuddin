package com.example.hometasktomcat10.servlets;

import com.example.hometasktomcat10.entity.User;
import com.example.hometasktomcat10.entity.UserDTO;
import com.example.hometasktomcat10.utils.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/verified")
public class Verified extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String page = request.getParameter("page");
        String first_name = request.getParameter("first_name");
        String last_name = request.getParameter("last_name");
        String verificationCode = request.getParameter("verificationCode");
        UserDTO userDTO = (UserDTO) request.getSession().getAttribute("userDTO");
        if(verificationCode.equals(userDTO.getVerifyCode())){
            User user = new User(userDTO);
            request.removeAttribute("userDTO");
            UserService.saveUser(user);
            response.sendRedirect("users.jsp?added=1&page=" + page + "&first_name=" + first_name + "&last_name=" + last_name);
        }else {
            response.sendRedirect("verify.jsp?page=" + page+"&error=1");
        }
    }
}
