package org.example.controller.user_company;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import org.example.dao.UserDAO;
import org.example.entity.User;
import org.example.entity.enums.Role;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.UUID;

@MultipartConfig
@WebServlet("/upload-image")
public class UploadImageController extends HttpServlet {



    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        Part filePart = req.getPart("profileImage");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath = "C:\\Users\\Lenovo\\Pictures\\uploads\\";
        User user = (User) req.getSession().getAttribute("user");

        fileName = UUID.randomUUID()+fileName.substring(fileName.lastIndexOf("."));
        String filePath = uploadPath + fileName;
        user.setProfileImage(fileName);
        UserDAO.USER_DAO.save(user);
        Files.copy(filePart.getInputStream(), Paths.get(filePath));
        if (user.getRole().equals(Role.USER)) {

            resp.sendRedirect("user-profile");
        } else if (user.getRole().equals(Role.COMPANY)) {
            resp.sendRedirect("profile");
        }

    }
}
