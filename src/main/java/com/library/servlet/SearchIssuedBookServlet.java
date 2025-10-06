package com.library.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.library.dao.IssueDAO;
import com.library.model.IssuedBook;

public class SearchIssuedBookServlet extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String studentName = req.getParameter("studentName");
		
		IssueDAO dao = new IssueDAO();
		List<IssuedBook> searchResult = dao.searchIssuedBooks(studentName);
		
		req.setAttribute("issuedBooks", searchResult);
		req.getRequestDispatcher("search-result.jsp").forward(req, resp);
		
		
	}

}
