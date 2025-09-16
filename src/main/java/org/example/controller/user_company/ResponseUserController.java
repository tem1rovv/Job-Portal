package org.example.controller.user_company;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.service.CompanyService;

import javax.swing.text.html.HTML;
import java.io.IOException;

@WebServlet("/response-user")
public class ResponseUserController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String name = req.getParameter("name");
        String id = req.getParameter("id");
        System.out.println(id);
        req.setAttribute("email", email);
        req.setAttribute("name", name);
        req.setAttribute("id", id);
        req.getRequestDispatcher("respond-user.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        CompanyService.COMPANY_SERVICE.responseUserByEmail(req,resp);
    }
}
