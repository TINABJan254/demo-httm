package com.thien.httmserver.model;

import java.sql.Date;

public class VideoSample {
    int id;
    String name;
    Date createDate;
    VideoLabel label;
    String path;
    String description;
    Admin admin;

    public VideoSample() {

    }

    public VideoSample(int id,  String name, Date createDate, VideoLabel label, String path, String description, Admin admin) {
        this.id = id;
        this.name = name;
        this.createDate = createDate;
        this.label = label;
        this.path = path;
        this.description = description;
        this.admin = admin;
    }

    public VideoSample(String name, Date createDate, VideoLabel label, String path, String description, Admin admin) {
        this.name = name;
        this.createDate = createDate;
        this.label = label;
        this.path = path;
        this.description = description;
        this.admin = admin;
    }

    public Admin getAdmin() {
        return this.admin;
    }

    public void setAdmin(Admin admin) {
        this.admin = admin;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getPath() {
        return path;
    }

    public void setPath(String path) {
        this.path = path;
    }

    public VideoLabel getLabel() {
        return label;
    }

    public void setLabel(VideoLabel label) {
        this.label = label;
    }

    public Date getCreateDate() {
        return createDate;
    }

    public void setCreateDate(Date createDate) {
        this.createDate = createDate;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }
}
