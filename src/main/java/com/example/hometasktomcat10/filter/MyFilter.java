package com.example.hometasktomcat10.filter;

import com.example.hometasktomcat10.entity.Role;
import com.example.hometasktomcat10.entity.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")
public class MyFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        String path = httpRequest.getRequestURI().substring(httpRequest.getContextPath().length());

        // Ochiq sahifalar (login va static resurslar)
        if (path.startsWith("/login") || path.equals("/login.jsp")
                || path.startsWith("/static/") || path.startsWith("/resources/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = httpRequest.getSession(false);
        User user = session != null ? (User) session.getAttribute("user") : null;

        // Admin uchun barcha sahifalarga ruxsat
        if (user != null && user.getRole() == Role.ADMIN) {
            chain.doFilter(request, response);
            return;
        }

        // User yoki null bo'lsa, login sahifasiga yo'naltirish
        httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");

    }
}
