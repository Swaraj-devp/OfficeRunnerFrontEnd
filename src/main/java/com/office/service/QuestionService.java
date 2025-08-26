package com.office.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.office.dto.QuestionResponseDto;

import lombok.extern.slf4j.Slf4j;

@Service
@Slf4j
public class QuestionService {
	
	public List<QuestionResponseDto> selectByExamId(String examId) {
		
		System.out.println("siddhant, your received examId is"+examId);
		
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/questions/examId/"+examId;
		System.out.println("the requested URL is: "+url);
		
		HttpHeaders headers = new HttpHeaders();
        HttpEntity<String> entity = new HttpEntity<>("body", headers);
        try {
			ParameterizedTypeReference<List<QuestionResponseDto>> responseType = new ParameterizedTypeReference<List<QuestionResponseDto>>() {
			};
			ResponseEntity<List<QuestionResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType);
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
		
	}

	public List<QuestionResponseDto> selectAll() {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/questions";
		HttpHeaders headers = new HttpHeaders();
        HttpEntity<String> entity = new HttpEntity<>("body", headers);
        try {
			ParameterizedTypeReference<List<QuestionResponseDto>> responseType = new ParameterizedTypeReference<List<QuestionResponseDto>>() {
			};
			ResponseEntity<List<QuestionResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
		
	}

}
