package com.library.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.library.util.DBConnection;

@WebServlet("/ReturnBookServlet")
public class ReturnBookServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int issueId = Integer.parseInt(req.getParameter("issueId"));

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE issued_books SET status=?, return_date=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "Returned");
            ps.setDate(2, new java.sql.Date(System.currentTimeMillis())); // today's date
            ps.setInt(3, issueId);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                resp.sendRedirect("ViewIssuedBooksServlet"); // reload issued books page
            } else {
                resp.getWriter().println("Book return failed!");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
