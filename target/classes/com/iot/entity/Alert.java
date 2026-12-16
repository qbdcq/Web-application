//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

package com.iot.entity;

import java.io.Serializable;
import java.sql.Timestamp;

public class Alert implements Serializable {
    private static final long serialVersionUID = 1L;
    private int id;
    private int deviceId;
    private String level;
    private String message;
    private Timestamp ts;
    private int handled;

    public Alert() {
    }

    public int getId() {
        return this.id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getDeviceId() {
        return this.deviceId;
    }

    public void setDeviceId(int deviceId) {
        this.deviceId = deviceId;
    }

    public String getLevel() {
        return this.level;
    }

    public void setLevel(String level) {
        this.level = level;
    }

    public String getMessage() {
        return this.message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public Timestamp getTs() {
        return this.ts;
    }

    public void setTs(Timestamp ts) {
        this.ts = ts;
    }

    public int getHandled() {
        return this.handled;
    }

    public void setHandled(int handled) {
        this.handled = handled;
    }
}
