package org.example.service;


import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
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

import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;
import java.util.Optional;

public enum UserService {

    USER_SERVICE;

    AttachmentDAO attachmentDAO = AttachmentDAO.ATTACHMENT_DAO;
    JobDAO jobDAO = JobDAO.JOB_DAO;
    UserDAO userDAO = UserDAO.USER_DAO;
    ApplicationDAO applicationDAO = ApplicationDAO.APPLICATION_DAO;
    @SneakyThrows
    public  void editProfile(HttpServletRequest req, HttpServletResponse resp) {
        String name = req.getParameter("name");
        String birthDate = req.getParameter("birthDate");
        String address = req.getParameter("address");
        String description = req.getParameter("description");
        String phoneNumber = req.getParameter("phoneNumber");
        long id = Long.parseLong(req.getParameter("id"));
        User user = userDAO.findById(id).get();
        user.setName(name);
        user.setBirthDate(birthDate);
        user.setAddress(address);
        user.setDescription(description);
        user.setPhoneNumber(phoneNumber);
        userDAO.save(user);
        resp.sendRedirect("user-profile");
    }

    @SneakyThrows
    public void applyJob(HttpServletRequest req, HttpServletResponse resp) {
        User user = (User) req.getSession().getAttribute("user");
        long id = Long.parseLong(req.getParameter("id"));
        Job job = jobDAO.find(id);
        Application application = new Application();
        application.setUser(user);
        application.setJob(job);
        applicationDAO.save(application);
        resp.sendRedirect("user-cabinet");
    }

    @SneakyThrows
    public void showApplication(HttpServletRequest req, HttpServletResponse resp, String type) {
        User user = (User) req.getSession().getAttribute("user");
        List<Job> jobs = null;
        switch (type) {
            case "all" -> {
                jobs = applicationDAO.finAll(user.getId());
            }
            case "applied" ->{
                jobs = applicationDAO.findAllByApplyStatus(user.getId(), ApplyStatus.APPLIED);
            }
            case "interview" ->{
                jobs = applicationDAO.findAllByApplyStatus(user.getId(), ApplyStatus.INTERVIEW);
            }
            case "rejected" ->{
                jobs = applicationDAO.findAllByApplyStatus(user.getId(), ApplyStatus.REJECTED);

            }
            case "hired" ->{
                jobs = applicationDAO.findAllByApplyStatus(user.getId(), ApplyStatus.HIRED);
            }
        }
        req.setAttribute("jobs",jobs);
        req.getSession().setAttribute("flag","false");
        req.getRequestDispatcher("application.jsp").forward(req,resp);
    }

    @SneakyThrows
    public void uploadResume(HttpServletRequest req, HttpServletResponse resp) {

        String location = "C:\\Users\\Lenovo\\Pictures\\uploads\\";
        User user = (User) req.getSession().getAttribute("user");
        Optional<Attachment> optionalAttachment = attachmentDAO.findAttachmentByUserId(user.getId());
        optionalAttachment.ifPresent(attachment -> attachmentDAO.remove(attachment.getId()));
        Part part = req.getPart("file");
        if (part == null) {
            req.setAttribute("message","Don't have file");
            req.getRequestDispatcher("error.jsp").forward(req,resp);
            return;
        }
        Attachment attachment = new Attachment();
        attachment.setUser(user);
        String fileName = part.getSubmittedFileName();
        String extension = fileName.substring(fileName.lastIndexOf('.'));
        attachment.setFileName(fileName);
        attachment.setExtension(extension);
        attachment.setLocation(location);
        attachmentDAO.save(attachment);
        Files.copy(req.getInputStream(), Paths.get(location + attachment.getId()+extension));
        resp.sendRedirect("upload");
    }

    @SneakyThrows
    public void searchJob(HttpServletRequest req, HttpServletResponse resp) {

        String job = req.getParameter("job");
        List<Job> search = JobDAO.JOB_DAO.search(job.toLowerCase());
        req.getSession().setAttribute("job",search);
        resp.sendRedirect("search-job");
    }
}
