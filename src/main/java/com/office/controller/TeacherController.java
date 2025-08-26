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

import com.office.dto.TeacherRequestDto;
import com.office.dto.TeacherResponseDto;
import com.office.service.TeacherService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/teachers")
public class TeacherController {

	@Autowired
	private TeacherService teacherservice;

	@GetMapping("/add-Teacher-Form")
	public String Teacher() {
		return "teacher/addTeacher";

	}

	@PostMapping
	public String addTeacher(@ModelAttribute TeacherRequestDto dto, Model model) {
		String isAdded = teacherservice.addTeacher(dto);

		if ("Teacher added successfully".equals(isAdded)) {
			log.info("Teacher added successfully");
			model.addAttribute("msg", "Teacher added successfully");
			return "result";
		} else {
			log.error("Unable to added");
			model.addAttribute("errorMsg", "Unable to Added ");
			return "error";
		}

	}

	@GetMapping("/TeacherList")
	public String teacherList(@ModelAttribute TeacherResponseDto dto, Model model) {
		List<TeacherResponseDto> list = teacherservice.teacherList();

		if (list != null) {
			log.info("Teachers added successfully");
			model.addAttribute("teacherList", list);
			log.error("Unable to added");
			return "teacher/teacherList";

		}
		return null;

	}

	@GetMapping("/update-teacher-form/{id}")
	public String updateTeacher(@PathVariable int id, Model model) {
		TeacherResponseDto dto = teacherservice.getById(id);
		log.info("update techers added successfully");
		model.addAttribute("teacher", dto);
		log.error("unable to added");
		return "teacher/updateTeacher";

	}

	@PostMapping("/updateTeacher")
	public String updateTeacher(@ModelAttribute TeacherRequestDto dto, Model model) {
		String isUpdate = teacherservice.updateTeacher(dto);
		if ("batch updated successfully".equals(isUpdate)) {
			log.info("teacher updated successfully");
			model.addAttribute("msg", "teacher updated successfully");
			log.error("Error in updating teacher");
			return "teacher/result";

		} else {
			model.addAttribute("errorMsg", "Error in updating teacher.");
			return "teacher/error";
		}
	}

	@GetMapping("/deleteTeacher/{id}")
	public String deleteTeacher(@PathVariable int id, Model model) {
		teacherservice.deleteTeacher(id);
		model.addAttribute("msg", "Teacher deleted successfully.");
		return "redirect:/teachers/TeacherList";

	}

}
