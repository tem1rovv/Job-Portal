package org.example.controller.company;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.entity.User;
import org.example.tools.Utils;

import java.io.IOException;
import java.util.Optional;

@WebServlet("/profile")
public class CompanyProfileController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        Optional<User> userByEmailFromCookie = Utils.getUserByEmailFromCookie(req.getCookies());
        req.setAttribute("user",userByEmailFromCookie.get());
        req.getRequestDispatcher("company-profile.jsp").forward(req,resp);
    }
}
