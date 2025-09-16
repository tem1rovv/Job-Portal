package org.example.controller.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.JobDAO;
import org.example.entity.User;

import java.io.IOException;
import java.util.List;

@WebServlet("/user-cabinet")
public class UserCabinet extends HttpServlet {

    JobDAO jobDAO = JobDAO.JOB_DAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<User> companies = jobDAO.findAll();
        req.setAttribute("company", companies);
        req.getRequestDispatcher("user.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {


    }
}
