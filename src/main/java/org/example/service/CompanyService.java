package org.example.service;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.SneakyThrows;
import org.example.dao.ApplicationDAO;
import org.example.dao.AttachmentDAO;
import org.example.dao.JobDAO;
import org.example.dao.UserDAO;
import org.example.entity.Application;
import org.example.entity.Attachment;
import org.example.entity.Job;
import org.example.entity.User;
import org.example.entity.enums.ApplyStatus;
import org.example.entity.enums.JobStatus;
import org.example.tools.EmailUtil;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Optional;


public enum CompanyService {
    COMPANY_SERVICE;

    JobDAO jobDAO = JobDAO.JOB_DAO;
    UserDAO userDAO = UserDAO.USER_DAO;
AttachmentDAO attachmentDAO = AttachmentDAO.ATTACHMENT_DAO;
    @SneakyThrows
    public void editProfile(HttpServletRequest req, HttpServletResponse resp) {
        String name = req.getParameter("name");
        String address = req.getParameter("address");
        String description = req.getParameter("description");
        String phoneNumber = req.getParameter("phoneNumber");
        String email = req.getParameter("email");
        User user = userDAO.findByEmail(email).get();
        user.setName(name);
        user.setPhoneNumber(phoneNumber);
        user.setAddress(address);
        user.setDescription(description);
        userDAO.save(user);
        resp.sendRedirect("profile");
    }

    @SneakyThrows
    public void createJob(HttpServletRequest req, HttpServletResponse resp) {

        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String jobType = req.getParameter("jobType");
        String skill = req.getParameter("skill");
        String location = req.getParameter("location");
        String experience = req.getParameter("experience");
        Integer salary = Integer.parseInt(req.getParameter("salary"));
        long id = Long.parseLong(req.getParameter("id"));
        User user = userDAO.findById(id).get();
        Job job = new Job();
        job.setTitle(title);
        job.setSkill(skill);
        job.setExperience(experience);
        job.setJobType(jobType);
        job.setDescription(description);
        job.setSalary(salary);
        job.setLocation(location);
        job.setCompany(user);
        user.getJobs().add(job);
        userDAO.save(user);
        resp.sendRedirect("create-job");
    }

    @SneakyThrows
    public void editJob(HttpServletRequest req, HttpServletResponse resp) {
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String skill = req.getParameter("skill");
        String location = req.getParameter("location");
        String experience = req.getParameter("experience");
        String jobType = req.getParameter("jobType");
        Integer salary = Integer.parseInt(req.getParameter("salary"));
        long id = Long.parseLong(req.getParameter("id"));
        String jobStatus = req.getParameter("jobStatus");
        Job job = jobDAO.find(id);
        job.setTitle(title);
        job.setSkill(skill);
        job.setExperience(experience);
        job.setJobType(jobType);
        job.setDescription(description);
        job.setSalary(salary);
        job.setJobStatus(JobStatus.valueOf(jobStatus));
        job.setLocation(location);
        jobDAO.save(job);
        resp.sendRedirect("company-cabinet");
    }

    @SneakyThrows
    public void downloadResume(HttpServletRequest req, HttpServletResponse resp) {
        long id = Long.parseLong(req.getParameter("id"));
        Attachment attachment = attachmentDAO.findAttachmentByUserId(id).orElseThrow();
        resp.setContentType("application/octet-stream");
        resp.setHeader("Content-Disposition", "attachment; filename=\"" + attachment.getFileName() + "\"");
        Files.copy(Path.of(attachment.getLocation()+attachment.getId()+attachment.getExtension()),resp.getOutputStream());
    }

    @SneakyThrows
    public void responseUserByEmail(HttpServletRequest req, HttpServletResponse resp) {
        String email = req.getParameter("email");
        String name = req.getParameter("name");
        String message = req.getParameter("message");
        String type = req.getParameter("type");
        String jobId = req.getParameter("id");
        long id = Long.parseLong(jobId);
        message = type+"\n"+name+"\n"+message;
        EmailUtil.sendEmail(email,"Response :",message);
        System.out.printf(email);
        User user = userDAO.findByEmail(email).orElseThrow();
        Optional<Application> optionalApplication = ApplicationDAO.APPLICATION_DAO.find(user.getId(), id);
        Application application = optionalApplication.orElseThrow();
        application.setApplyStatus(ApplyStatus.valueOf(type.toUpperCase()));
        ApplicationDAO.APPLICATION_DAO.save(application);
        req.setAttribute("id",jobId);

        System.out.println("---------------------------------");
        req.getSession().setAttribute("id",jobId);
        resp.sendRedirect("job");
        System.out.println("=================");
    }
}

