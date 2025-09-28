package com.library.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.library.dao.BookDAO;
import com.library.model.Book;

public class AddBookServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String title = req.getParameter("title");
        String author = req.getParameter("author");
        String category = req.getParameter("category");
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        Book b = new Book(title, author, category, quantity);
        BookDAO dao = new BookDAO();
        if (dao.addBook(b)) {
            resp.sendRedirect("view-books.jsp?msg=added");
        } else {
            resp.getWriter().println("Error adding book.");
        }
	}
	

}
