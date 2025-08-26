package com.office.controller;

import java.util.List;

import javax.servlet.http.HttpSession;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.office.dto.ChangePasswordRequestDto;
import com.office.dto.LoginDto;
import com.office.dto.LoginResponseDto;
import com.office.dto.StudentExamHistoryDto;
import com.office.dto.StudentResponseDto;
import com.office.service.LoginServices;
import com.office.service.StudentService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class LoginController {
	@Autowired
	private StudentService studentService;
	
	@Autowired
	private LoginServices service;

	@GetMapping("/")
	public String loginPage() {
		return "login/login";
	}

	@GetMapping("/index")
	public String indexPage(HttpSession session, Model model) {
		
		List<StudentResponseDto> birthdayStudents = studentService.getTodaysBirthdays();
		int birthdayCount = birthdayStudents.size();
		model.addAttribute("birthdayStudents", birthdayStudents);
		model.addAttribute("birthdayCount", birthdayCount); 
		
		if (session.getAttribute("user") == null) {
			log.info("index login successfully");
			
			
			model.addAttribute("errorMsg", "please login first");
			return "Sessionerror";
		} else {
			log.error("unable to added index login");
		}
		return "index";
	}

	@GetMapping("/change")
	public String showChangePasswordPage(HttpSession session, Model model) {
		if (session.getAttribute("user") == null) {
			log.info("change login successfully");
			model.addAttribute("errorMsg", "please login first");
			return "Sessionerror";
		} else {
			log.error("unable to added");
		}
		return "changePassword";
	}

	@PostMapping("/validateLogin")
	public String validateLogin(@ModelAttribute("loginDto") LoginDto loginDto, Model model,
			RedirectAttributes redirectAttributes, HttpSession session) {
		boolean isValidUser = service.validateUser(loginDto);

		if (isValidUser) {
			log.info("Login successful");
			session.setAttribute("user", loginDto.getUsername());
			LoginResponseDto resDto = service.getStudent(loginDto.getUsername());
			
			 session.setAttribute("userId", resDto.getId());
			 
			System.out.println("MVC: USER"+loginDto.getUsername());
			redirectAttributes.addFlashAttribute("successMsg", "Login successful");
			return "redirect:/index";
		} else {
			log.error("Invalid username and password\"");
			model.addAttribute("errorMsg", "Invalid username and password");
			return "login/login";
		}
	}

	@PostMapping("/changepassword")
	public String changePassword(@ModelAttribute("changePasswordRequest") ChangePasswordRequestDto changePasswordDto,
			BindingResult bindingResult, HttpSession session, Model model) {
		if (session.getAttribute("user") == null) {
			log.info("Changepwd added successfuly");
			model.addAttribute("errorMsg", "You must be logged in to access this page.");
		} else {
			log.error("unable to changePWD");
			return "error"; // Return an error page or redirect to login
		}

		if (bindingResult.hasErrors()) {
			return "change";
		}

		if (!changePasswordDto.getNewPassword().equals(changePasswordDto.getConfirmPassword())) {
			bindingResult.rejectValue("confirmPassword", "error.changePasswordRequest",
					"New password and confirm password do not match");
			return "change";
		}

		boolean passwordChanged = service.changePassword(changePasswordDto);
		if (passwordChanged) {
			model.addAttribute("successMsg", "Password changed successfully!");
			return "changemsg";
		} else {
			model.addAttribute("errorMsg", "Failed to change password");
			return "changemsg";
		}
	}

	@GetMapping("/sign")
	public String signin(HttpSession session, Model model) {
		if (session.getAttribute("user") == null) {
			log.info("Sign added successfully");
			model.addAttribute("errorMsg", "You must be logged in to access this page.");
			return "error";
		} else {
			log.error("unable to sign");
		}
		return "signIn";
	}

	@PostMapping("/logout")
	public String logout(HttpSession session) {
		if (session != null) {
			log.info("User session invalidated successfully");
			session.invalidate();
		} else {
			log.error("Attempted to log out, but no session was found");
		}
		return "redirect:/";
	}
}
