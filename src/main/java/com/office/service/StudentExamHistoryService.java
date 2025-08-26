package com.office.service;

import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.office.dto.StudentExamHistoryDto;

@Service
public class StudentExamHistoryService {

	public String add(StudentExamHistoryDto dto) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/submit";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType(MediaType.APPLICATION_JSON);
		
		HttpEntity<StudentExamHistoryDto> request = new HttpEntity<StudentExamHistoryDto>(dto, headers);
		try {
			ResponseEntity<String> response = template.postForEntity(url, request, String.class);
			return response.getBody();
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return null;
	}

}
