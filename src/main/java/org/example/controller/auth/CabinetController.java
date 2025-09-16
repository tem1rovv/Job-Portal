package org.example.controller.auth;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.entity.User;

import java.io.IOException;

@WebServlet("/cabinet")
public class CabinetController extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        User user = (User)req.getSession().getAttribute("user");

        if (user == null) {
            req.setAttribute("message","Please sign in!");
            req.getRequestDispatcher("signin.jsp").forward(req,resp);
            return;
        }

        switch (user.getRole()) {
            case ADMIN -> resp.sendRedirect("admin-cabinet");
            case USER -> resp.sendRedirect("user-cabinet");
            case COMPANY -> resp.sendRedirect("company-cabinet");
        }
    }
}
