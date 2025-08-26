package com.office.service;

import java.util.List;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.office.dto.BatchRequestDto;
import com.office.dto.BatchResponseDto;
import com.office.dto.StudentNameResponseDto;
import com.office.dto.SubjectResponseDto;

@Service
public class BatchService {

	public String add( BatchRequestDto dto ) {

		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/batches";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<BatchRequestDto> request = new HttpEntity<>( dto, headers );
		try {
			ResponseEntity<String> result = template.postForEntity( url, request,
					String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}

		return null;
	}
	
	
		public List<BatchResponseDto> getAll(){
		return null;
	}
		
		public List<SubjectResponseDto> getSubjects() {
			RestTemplate template = new RestTemplate();
			String url = "http://localhost:6363/batches/all";
			HttpHeaders headers = new HttpHeaders();
			HttpEntity<String> entity = new HttpEntity<>( "body", headers );
			try {
				ParameterizedTypeReference<List<SubjectResponseDto>> responseType = new ParameterizedTypeReference<List<SubjectResponseDto>>() {
				};
				ResponseEntity<List<SubjectResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType );
				return res.getBody();

			} catch ( Exception e ) {
				e.printStackTrace();
			}
				
			return null;
		}

		
		
		public List<BatchResponseDto> selectall() {
			RestTemplate template = new RestTemplate();
			String url = "http://localhost:6363/batches";
			HttpHeaders headers = new HttpHeaders();
			HttpEntity<String> entity = new HttpEntity<>( "body", headers );
			try {
				ParameterizedTypeReference<List<BatchResponseDto>> responseType = new ParameterizedTypeReference<List<BatchResponseDto>>() {
				};
				ResponseEntity<List<BatchResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType );
				return res.getBody();

			} catch ( Exception e ) {
				e.printStackTrace();
			}
			return null;

		}


	public String update(BatchRequestDto dto) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/batches";
		HttpHeaders headers = new HttpHeaders();
		
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<BatchRequestDto> request = new HttpEntity<>( dto, headers );
		try {
			ResponseEntity<String> result = template.exchange( url, HttpMethod.PUT, request, String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}

	public BatchResponseDto getById(int id) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/batches/id/" + id;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ResponseEntity<BatchResponseDto> res = template.exchange( url, HttpMethod.GET, entity, BatchResponseDto.class );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}
	public BatchResponseDto batchprofile(int id) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/batches/id/" + id;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ResponseEntity<BatchResponseDto> res = template.exchange( url, HttpMethod.GET, entity, BatchResponseDto.class );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}
//	changes below
	public List<StudentNameResponseDto> getBystudentbatchId(int id) {
	    RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/batches/studentBatch/" + id;

	    HttpHeaders headers = new HttpHeaders();
	    headers.set("Content-Type", "application/json");
	    HttpEntity<String> entity = new HttpEntity<>(headers);

	    try {
	        ParameterizedTypeReference<List<StudentNameResponseDto>> responseType = 
	            new ParameterizedTypeReference<List<StudentNameResponseDto>>() {};
	        
	        ResponseEntity<List<StudentNameResponseDto>> res = template.exchange(
	            url, 
	            HttpMethod.GET, 
	            entity, 
	            responseType
	        );
	        return res.getBody();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return null;
	}

	
}