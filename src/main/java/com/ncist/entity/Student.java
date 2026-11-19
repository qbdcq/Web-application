package com.ncist.entity;

import java.io.Serializable;

/** 学生实体 JavaBean。 */
public class Student implements Serializable {
    private static final long serialVersionUID = 1L;

    private String id;
    private String name;
    private String sex;
    private int age;
    private float grade;

    public Student() { }

    public Student(String id, String name, String sex, int age, float grade) {
        this.id = id;
        this.name = name;
        this.sex = sex;
        this.age = age;
        this.grade = grade;
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getSex() { return sex; }
    public void setSex(String sex) { this.sex = sex; }
    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }
    public float getGrade() { return grade; }
    public void setGrade(float grade) { this.grade = grade; }
}
