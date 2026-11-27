package com.kitapkosem.model;

public class Book {
    private int bookId;
    private String title;
    private String author;
    private String description;
    private int createdBy;

    public Book() {}

    public Book(String title, String author, String description, int createdBy) {
        this.title = title;
        this.author = author;
        this.description = description;
        this.createdBy = createdBy;
    }

    
    
    // Getters and Setters
    public int getBookId() {
        return bookId;
    }
    public void setBookId(int bookId) {
        this.bookId = bookId;
    }
    public String getTitle() {
        return title;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    public String getAuthor() {
        return author;
    }
    public void setAuthor(String author) {
        this.author = author;
    }
    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }
    public int getCreatedBy() {
        return createdBy;
    }
    public void setCreatedBy(int createdBy) {
        this.createdBy = createdBy;
    }

}
