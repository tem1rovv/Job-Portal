package org.example.controller.user;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.JobDAO;
import org.example.entity.Job;

import java.io.IOException;

@WebServlet("/choice-job")
public class ChoiceJobController extends HttpServlet {

    JobDAO jobDAO = JobDAO.JOB_DAO;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String param = req.getParameter("id");
        long id = Long.parseLong(param);
        Job job = jobDAO.find(id);
        req.setAttribute("job", job);
        req.getRequestDispatcher("choice-job.jsp").forward(req, resp);
    }
}
