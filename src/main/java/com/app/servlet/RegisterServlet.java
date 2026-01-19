package com.app.servlet;

import com.app.dao.UserDAO;
import com.app.dao.impl.UserDAOImpl;
import com.app.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println(">>> RegisterServlet CALLED");

        String username = req.getParameter("username").trim();
        String email = req.getParameter("email").trim();
        String password = req.getParameter("password").trim();
        String phoneNumber = req.getParameter("phoneNumber").trim();

        User user = new User();
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhoneNumber(phoneNumber);
        user.setRole("USER");

        UserDAO dao = new UserDAOImpl();
        boolean status = dao.registerUser(user);

        System.out.println("INSERT STATUS = " + status);

        if (status) {
            // AUTO LOGIN AFTER REGISTER
            HttpSession session = req.getSession(true);
            session.setAttribute("loggedUser", user);

            resp.sendRedirect(req.getContextPath() + "/ordersuccess.jsp");
        } else {
            resp.sendRedirect(req.getContextPath() + "/register.jsp");
        }
    }
}
