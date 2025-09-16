package org.example.controller.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.UserDAO;
import org.example.entity.User;

import java.io.IOException;

@WebServlet("/choice-company")
public class ChoiceCompanyController extends HttpServlet {

    UserDAO userDAO =UserDAO.USER_DAO;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String param = req.getParameter("id");
        long id = Long.parseLong(param);
        User user = userDAO.findById(id).orElseThrow();
        req.setAttribute("company",user);
        req.getRequestDispatcher("choice-company.jsp").forward(req,resp);
    }
}
