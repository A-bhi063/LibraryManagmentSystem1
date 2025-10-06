package com.library.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.library.dao.UserDAO;
import com.library.model.User;
import com.library.util.HashUtil;

public class RegisterServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String username = req.getParameter("username");
        String password = HashUtil.sha256(req.getParameter("password")); // or BCrypt
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setRole("admin");
        

        UserDAO dao = new UserDAO();
        if (dao.register(user)) {
        	
            resp.sendRedirect("login.jsp?msg=registered");
            
            
        } else {
            resp.sendRedirect("register.jsp?error=1");
        }
    }
	

	
}
