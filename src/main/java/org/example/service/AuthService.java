package org.example.service;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.SneakyThrows;
import org.example.dao.UserDAO;
import org.example.entity.User;
import org.example.entity.enums.Role;
import org.example.tools.EmailUtil;

import java.util.Optional;
import java.util.Random;

public enum AuthService {
    AUTH_SERVICE;
    UserDAO userDAO = UserDAO.USER_DAO;

    @SneakyThrows
    public void createUser(HttpServletRequest req, HttpServletResponse resp) {
        String email = req.getParameter("email");
        Optional<User> optionalUser = userDAO.findByEmail(email);
        if (optionalUser.isPresent()) {
            req.setAttribute("message", "already this email exists!");
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
            return;
        }

        int emailCode = new Random().nextInt(100000, 999999);

        EmailUtil.sendEmail(email, "Verification Code",
                "Your verification code: " + emailCode);
        req.getSession().setAttribute("name", req.getParameter("name"));
        req.getSession().setAttribute("email", req.getParameter("email"));
        req.getSession().setAttribute("password", req.getParameter("password"));
        req.getSession().setAttribute("emailCode", String.valueOf(emailCode));

        req.getRequestDispatcher("verification.jsp").forward(req, resp);
    }

    @SneakyThrows
    public void verify(HttpServletRequest req, HttpServletResponse resp) {
        String code = req.getParameter("code");
        String newEmail = (String) req.getSession().getAttribute("newEmail");
        String newCode = (String) req.getSession().getAttribute("newCode");
        if (newEmail != null && newCode.equals(code)) {
            User user = (User) req.getSession().getAttribute("user");
            user.setEmail(newEmail);
            userDAO.save(user);
            if (user.getRole().equals(Role.USER)) {
                resp.sendRedirect("user-profile");
            }else {
                resp.sendRedirect("profile");
            }
            return;
        }

        String emailCode = (String) req.getSession().getAttribute("emailCode");
        if (code != null && !code.equals(emailCode)) {
            req.setAttribute("message", "email verification code invalid!");
            req.getRequestDispatcher("verification.jsp").forward(req, resp);
            return;
        }
        User user = new User();
        String name = (String) req.getSession().getAttribute("name");
        String email = (String) req.getSession().getAttribute("email");
        String password = (String) req.getSession().getAttribute("password");

        user.setPassword(password);
        user.setEmail(email);
        user.setName(name);
        userDAO.save(user);
        resp.sendRedirect("sign-in");
    }


    @SneakyThrows
    public void login(HttpServletRequest req, HttpServletResponse resp) {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        Optional<User> optionalUser = userDAO.findByEmail(email);
        if (optionalUser.isEmpty()) {
            req.setAttribute("message", "Your email incorrect. Please try again!");
            req.getRequestDispatcher("signin.jsp").forward(req, resp);
            return;
        }
        User user = optionalUser.get();
        if (!user.getPassword().equals(password)) {
            req.setAttribute("message", "Your password incorrect. Please try again!");
            req.getRequestDispatcher("signin.jsp").forward(req, resp);
            return;
        }
        req.getSession().setAttribute("user", user);

        Cookie cookie = new Cookie("email", user.getEmail());
        cookie.setHttpOnly(true);
        resp.addCookie(cookie);
        resp.sendRedirect("cabinet");
    }
}
