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

import com.office.dto.AssignmentStatusResponseDto;
import com.office.dto.AssignmentTopicNameResponseDto;
import com.office.dto.BatchRequestDto;
import com.office.dto.BatchResponseDto;
import com.office.dto.StudentNameResponseDto;
import com.office.dto.SubjectResponseDto;
import com.office.service.AssigementService;
import com.office.service.BatchService;

import lombok.extern.slf4j.Slf4j;
@Slf4j
@Controller
@RequestMapping("/batches")
public class BatchController {

	@Autowired
	private BatchService batchservice;
	@Autowired
	private AssigementService assigementService;

	

	@GetMapping("/add-batch-form")
	public String batch(Model model) {
		List<BatchResponseDto> list = batchservice.getAll();
		model.addAttribute("batches", list);
			log.info("Batch added successfully");
			
			log.error("Unable to added batch");
		
		List<SubjectResponseDto> list1 = batchservice.getSubjects();
		model.addAttribute("subjects", list1);
		return "batch/addbatch";
	}

	@PostMapping
	public String addbatch(@ModelAttribute BatchRequestDto dto, Model model) {

		String isAdded = batchservice.add(dto);
		if ("Batch added successfully".equals(isAdded)) {
			log.info("Batch added successfully");
			model.addAttribute("msg", "Batch Added Successfully");
			log.error("Error in add Batch");
			return "batch/result";
		}
			model.addAttribute("errorMsg", "Error in add Batch.");
			return "batch/error";
		}
	
	

	@GetMapping("/update-batch-form/{id}")
	public String updateBatch(@PathVariable int id, Model model) {
		BatchResponseDto dto = batchservice.getById(id);	
		 if (dto != null) {
		        log.debug("Batch details retrieved for ID");
		        model.addAttribute("batch", dto);
		    } else {
		        log.error("No batch found for ID");
		        return "error/batchNotFound";
		    }
		List<SubjectResponseDto> list = batchservice.getSubjects();
		model.addAttribute("subjects", list);
		return "batch/updatebatch";

	}

	@PostMapping("/update-batch")
	public String updateBatch(@ModelAttribute BatchRequestDto dto, Model model) {
		String isUpdated = batchservice.update(dto);
         
		if ("batch updated successfully".equals(isUpdated)) {
			log.info("Batch updated successfully");
			model.addAttribute("batch updated successfully");	
			return "batch/result";
		} else {
			model.addAttribute("errorMsg", "Error in updating batch.");
			log.error("unable batch to added");
			return "batch/error";
		}

	}

	@GetMapping("/all-batch")
	public String allBatch(@ModelAttribute BatchResponseDto dto, Model model) {
		List<BatchResponseDto> list = batchservice.selectall();
		if (list != null) {
	        log.info("Fetched batch list");
			System.out.println("12345" + list);
			model.addAttribute("batchlist", list);
			return "batch/allBatch";
		}else {
			log.error("Batch list is null");
		}

		model.addAttribute( "errorMsg", "Error in updating batch." );

		//return "students/error";


		return "batch/allBatch";

	}
	@GetMapping("/student-batch-form/{id}")
	public String batchStudent(@PathVariable int id, Model model) {
	    List<StudentNameResponseDto> studentDtoList = batchservice.getBystudentbatchId(id);
	    model.addAttribute("studlist", studentDtoList);

	    List<AssignmentTopicNameResponseDto> assignmentDtoList = assigementService.getBystudentbatchId(id);
	    model.addAttribute("list", assignmentDtoList);

	    List<AssignmentStatusResponseDto> statusDtoList = assigementService.getStatus(id);
	    model.addAttribute("statuslist", statusDtoList);

	
		model.addAttribute( "errorMsg", "Error to show batch Student." );
			model.addAttribute("batchId",id);
		return "students/studentlistbatch";
		

	}

	@GetMapping("/batchprofile/id/{id}")
	public String batchprofile(@PathVariable int id, Model model) {
		BatchResponseDto dto = batchservice.batchprofile(id);
		
		List<StudentNameResponseDto> batchdto=batchservice.getBystudentbatchId(id);
		model.addAttribute("studentlist",batchdto);
		
		if (dto != null) {
			log.info("Fetched batch list");
			model.addAttribute("batch", dto);
		} else {
			model.addAttribute("error", "Batch not found");
			log.error("Batch not found");
		}
		return "students/batchprofile";
	}


}






