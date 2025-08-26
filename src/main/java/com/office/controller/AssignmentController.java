package com.office.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.office.dto.AssignementRequestDto;
import com.office.dto.AssignmentStatusRequestDto;
import com.office.dto.BatchResponseDto;
import com.office.service.AssigementService;
import com.office.service.BatchService;

@Controller
@RequestMapping("/assignment")
public class AssignmentController {
	@Autowired
	private BatchService batchservice;
	@Autowired
	private AssigementService service;

	@GetMapping("/add-assignment-Form")
	public String assignment(Model model) {
		List<BatchResponseDto> list = batchservice.selectall();
		System.out.println(list);
		model.addAttribute("batch", list);

		return "Assignment/addAssignment";

	}

	@PostMapping
	public String addAssignment(@ModelAttribute AssignementRequestDto dto, Model model) {
		System.out.println(dto.getId() + " " + dto.getTopic());
		String isAdded = service.add(dto);
		System.out.println();
		if ("Assignment added successfully".equals(isAdded)) {
			model.addAttribute("msg", "Assignment Added Successfully");
			return "Assignment/addAssignment";

		} else {
			model.addAttribute("errorMsg", "Error in add Assignment.");
			return "Assignment/addAssignment";
		}

	}
int batchId2;
	@PostMapping("/assignmentStatus")
	public String assignmentStatus(@RequestParam Map<String, String> params, Model model) {
	    List<AssignmentStatusRequestDto> assignmentStatusList = new ArrayList<>();

	    for (Map.Entry<String, String> entry : params.entrySet()) {
	        String paramKey = entry.getKey();
	        String statusValue = entry.getValue();

	        if (paramKey.endsWith("_status")) {
	            String[] keyParts = paramKey.split("_");
	            if (keyParts.length >= 3) {
	                try {
	                    int batchId = Integer.parseInt(keyParts[0]);
	                    int studentId = Integer.parseInt(keyParts[1]);
	                    int topicId = Integer.parseInt(keyParts[2]);
	                    batchId2=batchId;
	                    AssignmentStatusRequestDto dto = new AssignmentStatusRequestDto();
	                    dto.setBatchId(batchId);
	                    dto.setStudentId(studentId);
	                    dto.setTopicId(topicId);
	                    dto.setStatus(statusValue);

	                    assignmentStatusList.add(dto);
	                } catch (NumberFormatException e) {
	                    e.printStackTrace();
	                }
	            }
	        }
	    }

	    service.saveAssignmentStatuses(assignmentStatusList); 
	    return "redirect:/batches/student-batch-form/"+batchId2 ;
	}

	
	
	
}
