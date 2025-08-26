package com.office.service;

import java.util.List;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestTemplate;

import com.office.dto.ExamRequestDto;
import com.office.dto.ExamResponseDto;
import com.office.dto.QuestionResponseDto;

@Service
public class ExamService {
  
	public String add(ExamRequestDto dto) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/exams";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType(MediaType.APPLICATION_JSON);
		
		HttpEntity<ExamRequestDto> request = new HttpEntity<>(dto, headers);
		try {
			ResponseEntity<String> result = template.postForEntity(url, request, String.class);
			return result.getBody();
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return null;
	}

	public List<ExamResponseDto> selectAll() {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/exams";
		HttpHeaders headers = new HttpHeaders();
        HttpEntity<String> entity = new HttpEntity<>("body", headers);
        try {
			ParameterizedTypeReference<List<ExamResponseDto>> responseType = new ParameterizedTypeReference<List<ExamResponseDto>>() {
			};
			ResponseEntity<List<ExamResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
		
	}

	public String update(ExamRequestDto dto) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/exams";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType(MediaType.APPLICATION_JSON);
		
		HttpEntity<ExamRequestDto> request = new HttpEntity<>(dto, headers);
		try {
			ResponseEntity<String> result = template.exchange(url, HttpMethod.PUT, request, String.class);
			return result.getBody();
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return null;
	}

	public String delete(long id) {
		String url = "http://localhost:6363/exams/id/" + id;
		try {

			RestTemplate template = new RestTemplate();
			HttpHeaders headers = new HttpHeaders();
			HttpEntity<String> entity = new HttpEntity<>( "body", headers );
			try {
				ResponseEntity<String> res = template.exchange( url, HttpMethod.DELETE, entity, String.class );
				return res.getBody();

			} catch ( Exception e ) {
				e.printStackTrace();
			}
		} catch ( HttpClientErrorException e ) {
			e.printStackTrace();
		}
		return "";
	}

}
