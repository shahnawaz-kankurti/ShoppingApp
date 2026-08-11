package com.shop.servlet;

public class Product {

    private int pid;
    private String pname;
    private String ptype;
    private String pinfo;
    private double pprice;
    private String pquantity;
    private String image;   // Image URL stored as String

    // Default constructor
    public Product() {
    }

    // Parameterized constructor
    public Product(int pid, String pname, String ptype, String pinfo,
                   double pprice, String pquantity, String image) {

        this.pid = pid;
        this.pname = pname;
        this.ptype = ptype;
        this.pinfo = pinfo;
        this.pprice = pprice;
        this.pquantity = pquantity;
        this.image = image;
    }

    // PID
    public int getPid() {
        return pid;
    }

    public void setPid(int pid) {
        this.pid = pid;
    }

    // Product Name
    public String getPname() {
        return pname;
    }

    public void setPname(String pname) {
        this.pname = pname;
    }

    // Product Type
    public String getPtype() {
        return ptype;
    }

    public void setPtype(String ptype) {
        this.ptype = ptype;
    }

    // Product Information
    public String getPinfo() {
        return pinfo;
    }

    public void setPinfo(String pinfo) {
        this.pinfo = pinfo;
    }

    // Product Price
    public double getPprice() {
        return pprice;
    }

    public void setPprice(double pprice) {
        this.pprice = pprice;
    }

    // Product Quantity
    public String getPquantity() {
        return pquantity;
    }

    public void setPquantity(String pquantity) {
        this.pquantity = pquantity;
    }

    // Product Image URL
    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }
}