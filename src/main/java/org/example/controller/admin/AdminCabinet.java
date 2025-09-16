package org.example.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.UserDAO;
import org.example.entity.User;
import org.example.service.AdminService;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin-cabinet")
public class AdminCabinet  extends HttpServlet {

    UserDAO userDAO = UserDAO.USER_DAO;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<User> users = userDAO.findAll();
        req.setAttribute("users",users);
        req.getRequestDispatcher("admin.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        AdminService.ADMIN_SERVICE.changeRole(req,resp);
    }
}
