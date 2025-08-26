package com.office.controller;

import java.util.List;



import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

import com.office.dto.ExamRequestDto;
import com.office.dto.ExamResponseDto;
import com.office.dto.SubjectResponseDto;
import com.office.service.BatchService;
import com.office.service.ExamService;

import lombok.extern.slf4j.Slf4j;
@Slf4j
@Controller
@RequestMapping("/exams")
public class ExamController {

	@Autowired
	private ExamService service;
	
	@Autowired
	private BatchService batchService;
	
	@PostMapping
	public ResponseEntity<String> createExam(@RequestBody ExamRequestDto dto, Model model) {
	    String isAdded = service.add(dto);
	    if ("exam created successfully".equals(isAdded)) {
	    	log.info("Exam added successfully");
	        model.addAttribute("msg", "Exam added successfully");
	        return ResponseEntity.status(HttpStatus.CREATED).body("exam created successfully");
	    } else {
	    	log.error("unable to add exam");
	        model.addAttribute("errorMsg", "unable to add exam");
	        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("unable to add exam");
	    }
	}

	 
	@GetMapping("/add-exam-form")
	public String addForm(Model model) {
		List<SubjectResponseDto> dto = batchService.getSubjects();
		model.addAttribute("subjects", dto);
		return "exams/addExam";
	}
	
	@GetMapping("/get-all-exams")
	public String getAllExams(Model model) {
		List<ExamResponseDto> dtoList = service.selectAll();
		if(dtoList!= null) {
			log.info("all exam added successfully");
			model.addAttribute("exams", dtoList);
		}else {
			log.error("unable to add exam");
			return "exams/displayAll";
		}
		return "exams/displayAll";
	}
	
	@PostMapping("/update-exam-form")
	public String updateExam(@ModelAttribute ExamRequestDto dto, Model model) {
		String isUpdated = service.update(dto);
		if ("exam updated successfully".equals(isUpdated)) {
			log.info("exam updated successfully");
			model.addAttribute("msg", "exam updated successfully");
			return "exams/result";
		} else {
			log.error("unable to update exam");
			model.addAttribute("errorMsg", "unable to update exam");
			return "exams/error";
		}
	}
	
	@GetMapping("/delete/{id}")
	public String deleteExam(@PathVariable long id, Model model) {
		String isDeleted = service.delete(id);
		if ("exam deleted successfully".equals(isDeleted)) {
			log.info("exam delete successfully");
			model.addAttribute("msg", "exam deleted successfully");
			return "exams/result";
		} else {
			log.error("unable to delete exam");
			model.addAttribute("errorMsg", "unable to delete exam");
			return "exams/error";
		}
	}
}
