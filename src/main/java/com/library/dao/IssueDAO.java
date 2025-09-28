package com.library.dao;

import java.sql.*;
import java.time.LocalDate;

import com.library.util.DBConnection;

public class IssueDAO {

	public boolean issueBook(int bookId, String studentName) {
        String checkSql = "SELECT quantity FROM books WHERE id = ?";
        String updateSql = "UPDATE books SET quantity = ? WHERE id = ?";
        String insertSql = "INSERT INTO issued_books (book_id, student_name, issue_date, status) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);
            try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                ps.setInt(1, bookId);
                ResultSet rs = ps.executeQuery();
                if (!rs.next()) { con.rollback(); return false; }
                int qty = rs.getInt("quantity");
                if (qty <= 0) { con.rollback(); return false; }

                try (PreparedStatement upd = con.prepareStatement(updateSql)) {
                    upd.setInt(1, qty - 1);
                    upd.setInt(2, bookId);
                    upd.executeUpdate();
                }

                try (PreparedStatement ins = con.prepareStatement(insertSql)) {
                    ins.setInt(1, bookId);
                    ins.setString(2, studentName);
                    ins.setDate(3, Date.valueOf(LocalDate.now()));
                    ins.setString(4, "Issued");
                    ins.executeUpdate();
                }
                con.commit();
                return true;
            } catch (SQLException e) {
                con.rollback();
                throw e;
            } finally {
                con.setAutoCommit(true);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public void returnBook(int issueId) {
        // set status Returned, set return_date = today, increment books.quantity
    }
}
