package com.iot.entity;

import java.io.Serializable;

public class Device implements Serializable {
    private static final long serialVersionUID = 1L;
    private int id;
    private String name;
    private String location;
    private String type;
    private int status;

    public Device() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }
}
