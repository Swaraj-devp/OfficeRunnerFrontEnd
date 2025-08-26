package com.office.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.office.dto.BatchResponseDto;
import com.office.dto.MockRequestDto;
import com.office.dto.MockResponseDto;
import com.office.dto.MockStatusRequestDto;
import com.office.dto.MockStatusResponseDto;
import com.office.dto.StudentNameResponseDto;
import com.office.service.BatchService;
import com.office.service.MockService;


@Controller
@RequestMapping( "/mock" )
public class MockController {
	
	
	@Autowired
	private BatchService batchservice;
	
	@Autowired
	private MockService service;
	
	
	@GetMapping("/mockassignment")
	public String mock(Model model) {
	List<BatchResponseDto> list=	batchservice.selectall();
	
	model.addAttribute( "batch", list );

		return "Assignment/mock";

}
	
	@PostMapping
	public String addmock(@ModelAttribute MockRequestDto dto, Model model) {
	    String isAdded = service.addm(dto);
	    if ("Mock topic added successfully".equals(isAdded)) {
	        model.addAttribute("successMsg", "Mock Topic added successfully");
	        return "Assignment/result";  
	    } else {
	        model.addAttribute("errorMsg", "Error in adding mock.");
	        
	        return "Assignment/mock"; 
	    }
	    
	}

@GetMapping("/mock-topic-form/{id}")
	public String batchStudentAndMock(@PathVariable int id, Model model) {
	List<StudentNameResponseDto> studentDtoList = batchservice.getBystudentbatchId(id);
    model.addAttribute("studentlist", studentDtoList);
    List<MockResponseDto> mockDtoList = service.getByMockBatchId(id);
    model.addAttribute("mocklist", mockDtoList);
    List<MockStatusResponseDto> statusDtoList = service.getStatus(id);
    model.addAttribute("statuslist", statusDtoList);
    model.addAttribute("batchId", id);
		return "Assignment/MockList";
	
}
int batchId2;
@PostMapping("/mockStatus")
public String assignmentStatus(@RequestParam Map<String, String> params, Model model) {
    List<MockStatusRequestDto> mockStatusList = new ArrayList<>();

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
                    MockStatusRequestDto dto = new MockStatusRequestDto();
                    dto.setBatchId(batchId);
                    dto.setStudentId(studentId);
                    dto.setTopicId(topicId);
                    dto.setStatus(statusValue);

                    mockStatusList.add(dto);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    service.saveMockStatus(mockStatusList); 
    return "redirect:/mock/mock-topic-form/"+batchId2 ;
} }