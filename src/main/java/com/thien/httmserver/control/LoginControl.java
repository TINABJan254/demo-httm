package com.thien.httmserver.control;

import com.thien.httmserver.dao.AdminDAO;
import com.thien.httmserver.model.Admin;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginControl extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        AdminDAO adminDAO = new AdminDAO();
        Admin admin = adminDAO.checkLogin(username, password);
        if (admin != null){
            HttpSession session = request.getSession(true);
            session.setAttribute("admin", admin);

            response.sendRedirect(request.getContextPath() + "/manage/video-sample");
        } else {
            response.sendRedirect(request.getContextPath() + "/login?error=true");
        }
    }
}
