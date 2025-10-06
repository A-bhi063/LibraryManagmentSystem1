package com.library.dao;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.library.model.IssuedBook;
import com.library.util.DBConnection;

public class IssueDAO {

	public boolean issueBook(int bookId, String studentName, String bookName) {
	    String checkSql = "SELECT quantity FROM books WHERE id = ?";
	    String updateSql = "UPDATE books SET quantity = ? WHERE id = ?";
	    String insertSql = "INSERT INTO issued_books (book_id, student_name, Book_Name, issue_date, return_date, status) VALUES (?, ?, ?, ?, ?, ?)";

	    try (Connection con = DBConnection.getConnection()) {
	        con.setAutoCommit(false);

	        // Check book quantity
	        int qty = 0;
	        try (PreparedStatement ps = con.prepareStatement(checkSql)) {
	            ps.setInt(1, bookId);
	            ResultSet rs = ps.executeQuery();
	            if (rs.next()) {
	                qty = rs.getInt("quantity");
	            } else {
	                System.out.println("Book not found in DB!");
	                con.rollback();
	                return false;
	            }
	        }

	        System.out.println("Book quantity before issuing: " + qty);

	        if (qty <= 0) {
	            System.out.println("Cannot issue book, out of stock!");
	            con.rollback();
	            return false;
	        }

	        // Update quantity
	        try (PreparedStatement upd = con.prepareStatement(updateSql)) {
	            upd.setInt(1, qty - 1);
	            upd.setInt(2, bookId);
	            upd.executeUpdate();
	        }

	        // Insert issued record
	        try (PreparedStatement ins = con.prepareStatement(insertSql)) {
	            ins.setInt(1, bookId);
	            ins.setString(2, studentName);
	            ins.setString(3, bookName);
	            ins.setDate(4, Date.valueOf(LocalDate.now()));
	            ins.setDate(5, Date.valueOf(LocalDate.now().plusDays(14)));
	            ins.setString(6, "Issued");

	            System.out.println("Inserting issued record: " + bookId + ", " + studentName + ", " + bookName);
	            ins.executeUpdate();
	        }

	        con.commit();
	        return true;

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return false;
	}
	 // Method to search issued books by student name
    public List<IssuedBook> searchIssuedBooks(String studentName) {
        List<IssuedBook> issuedBooks = new ArrayList<>();
        String sql = "SELECT * FROM issued_books WHERE student_name LIKE ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "%" + studentName + "%"); // partial match
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                IssuedBook book = new IssuedBook();
                book.setId(rs.getInt("id"));
                book.setBookId(rs.getInt("book_id"));
                book.setStudentName(rs.getString("student_name"));
                book.setBookName(rs.getString("Book_Name"));
                book.setIssueDate(rs.getDate("issue_date"));
                book.setReturnDate(rs.getDate("return_date"));
                book.setStatus(rs.getString("status"));

                issuedBooks.add(book);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return issuedBooks;
    }
    public boolean returnBook(int issueId) {
        String updateIssuedBookSql = "UPDATE issued_books SET status = 'Returned', return_date = ? WHERE id = ?";
        String updateBookQuantitySql = "UPDATE books SET quantity = quantity + 1 WHERE id = (SELECT book_id FROM issued_books WHERE id = ?)";

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            // Step 1: Update issued_books table
            try (PreparedStatement ps = con.prepareStatement(updateIssuedBookSql)) {
                ps.setDate(1, Date.valueOf(LocalDate.now())); // today's date as return date
                ps.setInt(2, issueId);
                ps.executeUpdate();
            }

            // Step 2: Increase the quantity of the returned book
            try (PreparedStatement ps2 = con.prepareStatement(updateBookQuantitySql)) {
                ps2.setInt(1, issueId);
                ps2.executeUpdate();
            }

            con.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
    

}