package org.example.tools;

import jakarta.servlet.http.Cookie;
import org.example.dao.UserDAO;
import org.example.entity.User;

import java.util.Optional;

public class Utils {


    public static Optional<User> getUserByEmailFromCookie(Cookie[] cookies){
        for (Cookie cookie : cookies) {
            if (cookie.getName().equals("email")) {
                String value = cookie.getValue();
                return UserDAO.USER_DAO.findByEmail(value);
            }
        }
        return Optional.empty();
    }
    public static String getUserByEmailFromCookie(Cookie[] cookie,String key){
        if (cookie == null || cookie.length < 1) {
            return null;
        }
        for (Cookie c : cookie) {
            if (c.getName().equals(key)) {
                return c.getValue();
            }
        }
        return null;
    }

}
