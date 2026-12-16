package com.iot.entity;

import java.io.Serializable;
import java.sql.Timestamp;

public class SensorData implements Serializable {
    private static final long serialVersionUID = 1L;
    private int id;
    private int deviceId;
    private Timestamp ts;
    private double temperature;
    private double humidity;

    public SensorData() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getDeviceId() { return deviceId; }
    public void setDeviceId(int deviceId) { this.deviceId = deviceId; }
    public Timestamp getTs() { return ts; }
    public void setTs(Timestamp ts) { this.ts = ts; }
    public double getTemperature() { return temperature; }
    public void setTemperature(double temperature) { this.temperature = temperature; }
    public double getHumidity() { return humidity; }
    public void setHumidity(double humidity) { this.humidity = humidity; }
}
