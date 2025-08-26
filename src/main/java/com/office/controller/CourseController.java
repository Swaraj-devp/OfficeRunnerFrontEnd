package com.office.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.office.dto.CourseRequestDto;
import com.office.dto.CourseResponseDto;
import com.office.dto.SubjectResponseDto;
import com.office.dto.TeacherResponseDto;
import com.office.service.BatchService;
import com.office.service.CourseService;
import com.office.service.TeacherService;

import lombok.extern.slf4j.Slf4j;
@Slf4j
@Controller
@RequestMapping( "/courses" )
public class CourseController {

	@Autowired
	private CourseService courseService;
	@Autowired
	private TeacherService techerService;
	@Autowired
	private BatchService batchService;



	

	@GetMapping( "/add-course-form" )
	public String course(Model model) {
		List<CourseResponseDto> list = courseService.getAllSubjects();
		model.addAttribute("courses", list);
		
		List<SubjectResponseDto> dto = batchService.getSubjects();
		model.addAttribute("subjects", dto);

		List<TeacherResponseDto> teacherdto= techerService.teacherList();
		model.addAttribute("teacher", teacherdto);

		return "courses/course";
	}

	@PostMapping
	public String add( @ModelAttribute CourseRequestDto dto, Model model ) {

		String isAdded = courseService.add( dto );

		if ( "Course added successfully".equals( isAdded ) ) {
			log.info("Course added successfully");
			model.addAttribute("Course added successfully" );
			return "courses/result";
		} else {
			log.error("Unable to add cource");
			model.addAttribute( "errorMsg", "Error in course " );
			return "courses/error";
		}

	}
	
	@GetMapping( "/all-course-form" )
	public String allstudentForm( @ModelAttribute CourseResponseDto dto, Model model ) {
		List<CourseResponseDto> list = courseService.selectall();

		if ( list != null ) {
			System.out.println( "12345" + list );
     log.info("all Cource added successfully");
			model.addAttribute( "courseslist", list );
			return "courses/courselistjsp";
		}else {
			log.error("Unable to added cource all");
			return "courses/courselistjsp";
		}
		

	}
	
	@GetMapping("/update-course-form/{id}")
	public String updateCourseForm(@PathVariable int id, Model model) {
	    CourseResponseDto course = courseService.getCourseById(id);
	    
	    if (course != null) {
	        log.info("Fetched course for update successfully with id: {}", id);
	        model.addAttribute("course", course);
	        
	      
	       
	    } else {
	        log.error("Unable to find course with id: {}", id);
	        model.addAttribute("errorMessage", "Course not found");
	        return "error"; // Redirect to an error page or handle accordingly
	        
	        
	    }
	    
	    List<SubjectResponseDto> subjectsList = batchService.getSubjects();
        model.addAttribute("subjects", subjectsList);
        
        List<TeacherResponseDto> teachersList = techerService.teacherList();
        model.addAttribute("teachers", teachersList);
        
        return "courses/update"; // Return the update page
        
	}



	
	
	@PostMapping("/update-course")
    public String update(@ModelAttribute CourseRequestDto dto, Model model) {
       
		String isUpdated = courseService.updateCourse(dto);
        if ("Course updated successfully".equals(isUpdated)) {
        	log.info("Course updated successfully");
            model.addAttribute("msg", "Course updated successfully");
            return "courses/result";
        } else {
        	log.error("Error in updating course");
            model.addAttribute("errorMsg", "Error in updating course ");
            return "courses/error";
        }
    }
}
