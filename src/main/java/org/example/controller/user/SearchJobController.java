package org.example.controller.user;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.entity.Job;
import org.example.service.UserService;

import java.io.IOException;
import java.util.List;

@WebServlet("/search-job")
public class SearchJobController extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Job> job = (List<Job>) req.getSession().getAttribute("job");
        req.setAttribute("job",job);
        req.getRequestDispatcher("search-job.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("servlet");
        UserService.USER_SERVICE.searchJob(req,resp);
    }
}
