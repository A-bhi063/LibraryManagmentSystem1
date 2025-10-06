package com.library.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.library.dao.IssueDAO;

public class IssueBookServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int bookId = Integer.parseInt(req.getParameter("bookId"));
        String student = req.getParameter("studentName");
        String bookName = req.getParameter("bookName"); 
        IssueDAO issueDAO = new IssueDAO();
        if (issueDAO.issueBook(bookId, student, bookName)) {
            resp.sendRedirect("view-books.jsp?msg=issued");
        } else {
            resp.sendRedirect("view-books.jsp?error=issue_failed");
        }
	}

}
