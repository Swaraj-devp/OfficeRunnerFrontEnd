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

import com.office.dto.AssignmentStatusRequestDto;
import com.office.dto.AssignmentStatusResponseDto;
import com.office.dto.AssignmentTopicNameResponseDto;
import com.office.dto.MockRequestDto;
import com.office.dto.MockResponseDto;
import com.office.dto.MockStatusRequestDto;
import com.office.dto.MockStatusResponseDto;

@Service
public class MockService {

	public String addm( MockRequestDto dto ) {

		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/mock_test";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<MockRequestDto> request = new HttpEntity<>( dto, headers );
		try {
			ResponseEntity<String> result = template.postForEntity( url, request,
					String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}

		return null;
	}

	public List<MockResponseDto> getByMockBatchId(int id) {
		RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/mock_test/getMockTopic/" + id;

	    HttpHeaders headers = new HttpHeaders();
	    headers.set("Content-Type", "application/json");
	    HttpEntity<String> entity = new HttpEntity<>(headers);

	    try {
	        ParameterizedTypeReference<List<MockResponseDto>> responseType = 
	            new ParameterizedTypeReference<List<MockResponseDto>>() {};
	        
	        ResponseEntity<List<MockResponseDto>> res = template.exchange(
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

	public String saveMockStatus(List<MockStatusRequestDto> mockStatusList) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/mock_test/status";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<List<MockStatusRequestDto> >request = new HttpEntity<>( mockStatusList, headers );
		
		try {
			ResponseEntity<String> result = template.postForEntity( url, request,
					String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}

		return null;
		
	}

	public List<MockStatusResponseDto> getStatus(int id) {
		RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/mock_test/getstatus/" + id;

	    HttpHeaders headers = new HttpHeaders();
	    headers.set("Content-Type", "application/json");
	    HttpEntity<String> entity = new HttpEntity<>(headers);

	    try {
	        ParameterizedTypeReference<List<MockStatusResponseDto>> responseType = 
	            new ParameterizedTypeReference<List<MockStatusResponseDto>>() {};
	        
	        ResponseEntity<List<MockStatusResponseDto>> res = template.exchange(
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
   