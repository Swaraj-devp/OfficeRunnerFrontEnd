package com.office.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

import com.office.dto.AttendanceRequestDto;
import com.office.service.AttendanceService;

@Controller
@RequestMapping("/attendance")
public class AttendanceController {

	@Autowired
	private AttendanceService attendanceService;

	@PostMapping("/save")
	public String saveAttendance(@RequestBody AttendanceRequestDto dto, Model model) {
		System.out.println("Received DTO: " + dto);
		String responseMessage = attendanceService.saveAttendance(dto);
		try{
		if ("Attendance saved successfully".equals(responseMessage)) {
			model.addAttribute("msg", "Attendance saved successfully");
			return "students/result";
		} else {
			model.addAttribute("errorMsg", responseMessage);
			return "students/error";
		}
		}catch (Exception e) {
            model.addAttribute("errorMsg", "An error occurred while saving attendance.");
            return "students/error";
        }

	}
	
	
}
