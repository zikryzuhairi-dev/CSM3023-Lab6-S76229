package lab6.com;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author USER
 */

public class Student {
    private String stuid;
    private String stuname;
    private String stuprogram;

    public Student() {
    }

    // Getter untuk stuid
    public String getStuid() {
        return stuid;
    }

    // Setter untuk stuid beserta pengesahan Regular Expression (RegEx)
    public void setStuid(String stuid) throws Exception {
        // RegEx: Mesti bermula dengan huruf besar ([A-Z]+) dan diikuti nombor (\d+)
        if (stuid != null && stuid.matches("^[A-Z]+\\d+$")) {
            this.stuid = stuid;
        } else {
            // Kalau salah format, dia akan 'throw' exception ini ke errorStudent.jsp
            throw new Exception("Invalid Student ID format. It must start with capital letters followed by numbers (e.g., UK12489).");
        }
    }

    public String getStuname() {
        return stuname;
    }

    public void setStuname(String stuname) {
        this.stuname = stuname;
    }

    public String getStuprogram() {
        return stuprogram;
    }

    public void setStuprogram(String stuprogram) {
        this.stuprogram = stuprogram;
    }
}