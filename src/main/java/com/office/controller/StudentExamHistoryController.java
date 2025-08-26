package com.office.controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.office.dto.StudentExamHistoryDto;
import com.office.service.StudentExamHistoryService;

@Controller
@RequestMapping("/submit-exam")
public class StudentExamHistoryController {

	@Autowired
	private StudentExamHistoryService service;
	
	@PostMapping("/submit")
	public String submitExam(@ModelAttribute StudentExamHistoryDto dto, Model model,HttpSession session) {
		Integer username = (Integer) session.getAttribute("userId");
		dto.setStudentId(username);
		System.out.println(username+"  vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv");
		String isAdded = service.add(dto);
		if (isAdded.equals("exam submitted successfully")) {
			model.addAttribute("msg", "exam submitted successfully");
			return "exams/result";
		} else {
			model.addAttribute("errorMsg", "unable to submit exam");
			return "exams/error";
		}
	}
}
