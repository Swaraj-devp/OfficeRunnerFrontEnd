package com.office.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

import com.office.dto.BatchRequestDto;
import com.office.dto.BatchResponseDto;
import com.office.dto.CourseResponseDto;
import com.office.dto.StudentRequestDto;
import com.office.dto.StudentResponseDto;
import com.office.dto.SubjectRequestDto;
import com.office.dto.SubjectResponseDto;
import com.office.service.SubjectService;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/subjects")
public class SubjectController {

	@Autowired
	private SubjectService service;

	@GetMapping("/add-Subject-page")
	public String Subjectpage() {
		return "subjects/add";

	}
	
	@GetMapping("/update-Subject-page/{id}")
	public String Updatepage(@PathVariable int id, Model model) {
		SubjectResponseDto dto = service.getById(id);
		if (dto != null) {
			model.addAttribute("subject", dto);
			log.info("subject record found");
			return "subjects/update";
		}else {
			model.addAttribute("errorMsg", dto);
			log.info("no subject record found");
			return "subjects/update";
		}
	}
	
	@PostMapping("/update-subject")
	public String updateSubject(@ModelAttribute SubjectResponseDto dto, Model model) {
		String isUpdated = service.update(dto);
		if (isUpdated.equals("Subject update successfully")) {
			model.addAttribute("msg", "Subject updated successfully");
			return "subjects/result";
		} else {
			model.addAttribute("errorMsg", "Unable to add Subject");
			return "subject/error";
		}
	}
	
	@PostMapping
	public String addsubject(@ModelAttribute SubjectRequestDto dto, Model model) {

		String isAdded = service.add(dto);
		if (isAdded.equals("Subject Added successfully")) {
			model.addAttribute("msg", "Subject Added Successfully");
			log.info("Subject added successfully");
			return "subjects/result";
		} else {
			model.addAttribute("errorMsg", "Unable to add subject");
			log.error("Unable to add subject");
			return "subjects/error";
		}
	}

	@GetMapping("/all-subject-form")
	public String allsubjectForm(@ModelAttribute SubjectResponseDto dto, Model model) {
		List<SubjectResponseDto> list = SubjectService.selectall();

		if (list != null) {
			System.out.println("12345" + list);
			log.info("all Subject added successfully");
			model.addAttribute("subjectlist", list);
			return "subjects/allSubject";
		} else {
			log.error("Unable to added subject all");
			return "subjects/allSubject";
		}

	}

	@GetMapping("/id/{id}")
	public String getById(@PathVariable int id, Model model) {
		SubjectResponseDto dto = service.getById(id);
		if (dto != null) {
			model.addAttribute("subject", dto);
			return "subjects/update";
		} else {
			model.addAttribute("errorMsg", "no record found");
			return "subjects/update";
		}
	}

}
