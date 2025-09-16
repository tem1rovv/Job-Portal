package org.example.controller.user_company;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

@WebServlet("/download-image")
public class DownloadImageController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String filePath = "C:\\Users\\Lenovo\\Pictures\\uploads\\";
        String image = req.getParameter("image");
        resp.setContentType("application/octet-stream");
        Files.copy(Path.of(filePath+image), resp.getOutputStream());

    }
}
