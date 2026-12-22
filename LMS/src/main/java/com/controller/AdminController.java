package com.controller;

import com.dao.AdminDao;
import com.dao.impl.AdminDaoImpl;
import com.dto.CourseDto;
import com.dto.InstructorDto;
import com.dto.LearnerDto;
import com.enums.Role;
import com.model.Contact;
import com.model.Instructor;
import com.model.Learner;
import com.model.User;

import java.sql.SQLException;
import java.util.List;
import java.util.Scanner;

public class AdminController {
    Scanner sc = new Scanner(System.in);
    AdminDao adminDao = new AdminDaoImpl();

    public void displayMenu(){
        IO.println("----------ADMIN------------");
        IO.println("1 to onboard instructor");  // now doing
        IO.println("2 to view course info"); // done
        IO.println("3 to view learner info");
        IO.println("4 to view instructor info");
        IO.println("5 to view course info for specific department");
        IO.println("6 to view course info with sorting options");
        IO.println("0 to Exit");
        IO.println("---------------------------");
    }

    public void instructorSignUp()  throws SQLException {
     IO.println("Enter name:");
     String name=sc.next();
        System.out.println("Enter Username:");
        String username=sc.next();
        System.out.println("Enter password:");
        String password=sc.next();
        System.out.println("Enter phone number:");
        String phone=sc.next();
        IO.println("Enter email: ");
        String email = sc.nextLine();
        IO.println("enter salary");
        double salary=sc.nextDouble();
        User user = new User(username, password, Role.INSTRUCTOR, true);
        Contact contact = new Contact();
        contact.setPrimaryContact(phone);
        contact.setPrimaryEmail(email);
        Instructor instructor=new Instructor();
       instructor.setName(name);
       instructor.setUser(user);
      instructor.setContact(contact);
      instructor.setSalary(salary);
      adminDao.signUPInstructor(instructor);

    }

    public List<CourseDto> getCoursesInfo() {
        return adminDao.getCourseInfo();
    }
    public List<LearnerDto> getLearnerInfo(){return adminDao.getLearnerInfo();}
    public List<InstructorDto> getInstructorInfo(){return  adminDao.getInstructorInfo();}

    public List<CourseDto> getCourseInfoByDepartment() {
        return adminDao.getCourseInfoByDepartment();
    }

    public List<CourseDto> getCourseInfoWithSorting() {
        return adminDao.getCourseInfoWithSorting();
    }
}
