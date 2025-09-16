package org.example.controller.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.UserDAO;
import org.example.entity.User;
import org.example.tools.Utils;

import java.io.IOException;

import static org.example.entity.enums.Role.ADMIN;
import static org.example.entity.enums.Role.COMPANY;

@WebFilter("/*")
public class MyFilter implements Filter {


    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
        UserDAO userDAO = UserDAO.USER_DAO;
        HttpServletRequest request = (HttpServletRequest) servletRequest;
        HttpServletResponse resp = (HttpServletResponse) servletResponse;
        String path = request.getServletPath();
        System.out.println(path);
        if (path.endsWith(".jsp")) {
            request.setAttribute("message", "you cannot open .jsp pages directly from browser");
            request.getRequestDispatcher("error.jsp").forward(request, servletResponse);
            return;
        }
        User user = null;
        test:
        if (request.getSession().getAttribute("user") == null) {

            String authentication = Utils.getUserByEmailFromCookie(request.getCookies(), "email");
            if (authentication != null) {
                user = userDAO.findByEmail(authentication).orElseThrow();
                request.getSession().setAttribute("user", user);
                break test;
            }
//            if (!path.equals("/") && !path.equals("/auth") && !path.contains("sign")) {
//                request.setAttribute("message", "please login first");
//                request.getRequestDispatcher("error.jsp").forward(request, servletResponse);
//                return;
//            }
        }
        if (user != null) {
            switch (user.getRole()) {
                case ADMIN -> {
                    resp.sendRedirect("admin-cabinet");
                    return;
                }
                case USER -> {
                    resp.sendRedirect("user-cabinet");
                    return;
                }
                case COMPANY -> {
                    resp.sendRedirect("company-cabinet");
                    return;
                }
            }
        }


        filterChain.doFilter(request, servletResponse);


    }
}
