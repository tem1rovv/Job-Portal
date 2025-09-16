package org.example.controller.company;


import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.ApplicationDAO;
import org.example.dao.JobDAO;
import org.example.entity.Application;
import org.example.entity.Job;
import org.example.entity.User;
import org.example.service.CompanyService;

import java.io.IOException;
import java.util.List;

@WebServlet("/job")
public class JobController extends HttpServlet {

    ApplicationDAO applicationDAO = ApplicationDAO.APPLICATION_DAO;
    JobDAO jobDAO = JobDAO.JOB_DAO;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String rId = req.getParameter("id");
        if (rId == null) {

            rId = (String) req.getSession().getAttribute("id");
            System.out.println(rId);
        }
        long id = Long.parseLong(rId);
        Job job = jobDAO.find(id);
        req.setAttribute("job",job);

        List<User> applicants = applicationDAO.findAllUserByJob(job.getId());
        req.setAttribute("applicants",applicants);
        req.getRequestDispatcher("job.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        CompanyService.COMPANY_SERVICE.editJob(req,resp);
    }
}
