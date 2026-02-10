package com.codegym.myapp.entities;

import java.sql.Date;

public class Space {
    private int id;
    private String code;
    private double area;
    private String status;
    private int floor;
    private String spaceType;
    private long price;
    private Date startDate;
    private Date endDate;
    private String description;

    public Space() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public double getArea() { return area; }
    public void setArea(double area) { this.area = area; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public int getFloor() { return floor; }
    public void setFloor(int floor) { this.floor = floor; }

    public String getSpaceType() { return spaceType; }
    public void setSpaceType(String spaceType) { this.spaceType = spaceType; }

    public long getPrice() { return price; }
    public void setPrice(long price) { this.price = price; }

    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }

    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
