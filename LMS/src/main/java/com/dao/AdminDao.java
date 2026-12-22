package com.dao;

import com.dto.CourseDto;
import com.dto.InstructorDto;
import com.dto.LearnerDto;
import com.model.Instructor;
import com.model.Learner;

import java.sql.SQLException;
import java.util.List;

public interface AdminDao {
    List<CourseDto> getCourseInfo();
    Instructor  signUPInstructor(Instructor instructor) throws SQLException;
    List<LearnerDto> getLearnerInfo();
    List<InstructorDto> getInstructorInfo();
    List<CourseDto> getCourseInfoByDepartment();
    List<CourseDto> getCourseInfoWithSorting();
}
