package org.example.service;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.SneakyThrows;
import org.example.dao.UserDAO;
import org.example.entity.User;
import org.example.entity.enums.Role;

public enum AdminService{
    ADMIN_SERVICE;


    private UserDAO userDAO = UserDAO.USER_DAO;
    @SneakyThrows
    public void changeRole(HttpServletRequest req, HttpServletResponse resp) {
        String email = req.getParameter("email");
        String role = req.getParameter("role");
        User user = userDAO.findByEmail(email).get();
        user.setRole(Role.valueOf(role));
        userDAO.save(user);
        resp.sendRedirect("admin-cabinet");
    }
}
