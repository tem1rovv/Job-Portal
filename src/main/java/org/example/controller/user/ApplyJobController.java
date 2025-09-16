package org.example.controller.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.JobDAO;
import org.example.entity.Application;
import org.example.entity.Job;
import org.example.entity.User;
import org.example.service.UserService;

import java.io.IOException;

@WebServlet("/apply-job")
public class ApplyJobController extends HttpServlet {
    JobDAO jobDAO = JobDAO.JOB_DAO;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserService.USER_SERVICE.applyJob(req,resp);
    }
}
