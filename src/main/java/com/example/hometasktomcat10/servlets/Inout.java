package com.example.hometasktomcat10.servlets;

import com.example.hometasktomcat10.utils.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/inout")
public class Inout extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String page = req.getParameter("page");
        String first_name = req.getParameter("first_name");
        String last_name = req.getParameter("last_name");
        String in = req.getParameter("in");
        String out = req.getParameter("out");
        if (in != null){
            UserService.setStatusToIn(Integer.parseInt(in));
            resp.sendRedirect("users.jsp?page="+page + "&first_name="+first_name + "&last_name="+last_name );
        }else if (out != null){
            UserService.setStatusToOut(Integer.parseInt(out));
            resp.sendRedirect("users.jsp?page="+page + "&first_name="+first_name + "&last_name="+last_name );
        }
    }
}
