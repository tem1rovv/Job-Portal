package org.example.controller.company;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.JobDAO;
import org.example.dao.UserDAO;
import org.example.entity.Job;
import org.example.entity.User;

import java.io.IOException;
import java.util.List;

@WebServlet("/company-cabinet")
public class CompanyCabinet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        List<Job> jobs = JobDAO.JOB_DAO.findAllByCompanyEmail(user.getId());
        req.setAttribute("jobs",jobs);
        req.getRequestDispatcher("company.jsp").forward(req,resp);

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    }
}
