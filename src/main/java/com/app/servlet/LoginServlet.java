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

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println(">>> LoginServlet CALLED");

        String email = req.getParameter("email").trim();
        String password = req.getParameter("password").trim();

        UserDAO userDAO = new UserDAOImpl();
        User user = userDAO.loginUser(email, password);

        if (user != null) {
            HttpSession session = req.getSession(true);
            session.setAttribute("loggedUser", user);

            System.out.println("LOGIN SUCCESS");

            resp.sendRedirect(req.getContextPath() + "/ordersuccess.jsp");
        } else {
            System.out.println("LOGIN FAILED");
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }
}
