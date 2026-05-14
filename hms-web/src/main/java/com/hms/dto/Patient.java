package com.hms.dto;

import javax.persistence.*;

@Entity
@Table(name = "patient")
public class Patient {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(nullable = false)
    private String name;

    private int age;
    private String disease;
    private long phone;

    public int getId()             { return id; }
    public void setId(int id)      { this.id = id; }

    public String getName()             { return name; }
    public void setName(String name)    { this.name = name; }

    public int getAge()            { return age; }
    public void setAge(int age)    { this.age = age; }

    public String getDisease()              { return disease; }
    public void setDisease(String disease)  { this.disease = disease; }

    public long getPhone()             { return phone; }
    public void setPhone(long phone)   { this.phone = phone; }

    @Override
    public String toString() {
        return "Patient [id=" + id + ", name=" + name + ", age=" + age +
               ", disease=" + disease + ", phone=" + phone + "]";
    }
}
