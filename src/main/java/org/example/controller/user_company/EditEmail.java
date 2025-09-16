package org.example.controller.user_company;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.UserDAO;
import org.example.tools.EmailUtil;

import java.io.IOException;
import java.util.Random;

@WebServlet("/edit-email")
public class EditEmail extends HttpServlet {


    UserDAO userDAO = UserDAO.USER_DAO;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        req.setAttribute("email",email);
        req.getRequestDispatcher("edit-email.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String prevEmail = req.getParameter("prevEmail");
        String newEmail = req.getParameter("newEmail");

        if (prevEmail.equals(newEmail)) {
            req.setAttribute("message", "shustri😁");
            req.getRequestDispatcher("edit-email.jsp").forward(req, resp);
            return;
        }

        if (userDAO.findByEmail(newEmail).isPresent()) {
            req.setAttribute("message","this email already exists :"+newEmail);
            req.getRequestDispatcher("edit-email.jsp").forward(req,resp);
            return;
        }
        req.getSession().setAttribute("newEmail",newEmail);
        int newCode = new Random().nextInt(100000, 999999);
        EmailUtil.sendEmail(newEmail, "Verification Code",
                "Your verification code: " + newCode);
        req.getSession().setAttribute("newCode",String.valueOf(newCode));
        req.getRequestDispatcher("verification.jsp").forward(req,resp);
    }
}
