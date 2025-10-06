package com.library.model;

import java.sql.Date;

public class IssuedBook {

	private int id;
    private int bookId;
    private String studentName;
    private String bookName;
    private Date issueDate;
    private Date returnDate;
    private String status;
    
    public IssuedBook() {
    	
    }

	public IssuedBook(int bookId, String studentName,String bookName, Date issueDate, Date returnDate, String status) {
		super();
		this.bookId = bookId;
		this.studentName = studentName;
		this.bookName = bookName;
		this.issueDate = issueDate;
		this.returnDate = returnDate;
		this.status = status;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getBookId() {
		return bookId;
	}

	public void setBookId(int bookId) {
		this.bookId = bookId;
	}

	public String getStudentName() {
		return studentName;
	}

	public void setStudentName(String studentName) {
		this.studentName = studentName;
	}
	

	public String getBookName() {
		return bookName;
	}

	public void setBookName(String bookName) {
		this.bookName = bookName;
	}

	public Date getIssueDate() {
		return issueDate;
	}

	public void setIssueDate(Date issueDate) {
		this.issueDate = issueDate;
	}

	public Date getReturnDate() {
		return returnDate;
	}

	public void setReturnDate(Date returnDate) {
		this.returnDate = returnDate;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}
    
}
