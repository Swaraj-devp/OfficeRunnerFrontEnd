package com.office.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import com.office.dto.QuestionResponseDto;
import com.office.service.QuestionService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/questions")
public class QuestionController {

	@Autowired
	private QuestionService service;

	@GetMapping
	public String getAllQuestions(Model model) {
		List<QuestionResponseDto> dtoList = service.selectAll();
		if (dtoList != null) {
			log.info("AllQuestions added successfully");
			model.addAttribute("questions", dtoList);
			return "exams/allQuestions";
		} else {
			log.error("unable to AllQuestions added");
		}
		return "exams/allQuestions";
	}

	@GetMapping("/examId/{examId}")
	public String getQuestionsByExamId(@PathVariable String examId, Model model) {

		System.out.println("siddhant, your received exam id is " + examId);

		List<QuestionResponseDto> dtoList = service.selectByExamId(examId);
		if (dtoList != null) {
			log.info("exam id successfully");
			model.addAttribute("questions", dtoList);
			return "exams/displayQuestions";
		} else {
			log.error("unable to added");
		}
		return "exams/error";
	}
}
