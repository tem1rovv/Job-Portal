package org.example.controller.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.UserDAO;
import org.example.entity.User;
import org.example.service.UserService;

import java.io.IOException;

@WebServlet("/user-profile")
public class UserProfileController extends HttpServlet {
    UserDAO userDAO = UserDAO.USER_DAO;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        User u = userDAO.findById(user.getId()).get();
        req.setAttribute("user",u);
        req.getRequestDispatcher("user-profile.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserService.USER_SERVICE.editProfile(req,resp);
    }
}
