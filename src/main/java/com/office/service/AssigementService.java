package com.office.service;

import java.util.Collections;
import java.util.List;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.office.dto.AssignementRequestDto;
import com.office.dto.AssignmentStatusRequestDto;
import com.office.dto.AssignmentStatusResponseDto;
import com.office.dto.AssignmentTopicNameResponseDto;
import com.office.dto.BatchRequestDto;
import com.office.dto.StudentNameResponseDto;
@Service
public class AssigementService {
	public String add( AssignementRequestDto dto ) {

		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/assignment";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<AssignementRequestDto> request = new HttpEntity<>( dto, headers );
		try {
			ResponseEntity<String> result = template.postForEntity( url, request,
					String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}

		return null;
	}

	public  List<AssignmentTopicNameResponseDto> getBystudentbatchId(int id) {
		RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/assignment/id/" + id;

	    HttpHeaders headers = new HttpHeaders();
	    headers.set("Content-Type", "application/json");
	    HttpEntity<String> entity = new HttpEntity<>(headers);

	    try {
	        ParameterizedTypeReference<List<AssignmentTopicNameResponseDto>> responseType = 
	            new ParameterizedTypeReference<List<AssignmentTopicNameResponseDto>>() {};
	        
	        ResponseEntity<List<AssignmentTopicNameResponseDto>> res = template.exchange(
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
	public List<AssignmentTopicNameResponseDto> getAllTopicsForStudentBatches(int studentId) {
	    // URL to fetch topics based on studentId
	    String url = "http://localhost:6363/assignment/topics/student/" + studentId;

	    RestTemplate template = new RestTemplate();
	    HttpHeaders headers = new HttpHeaders();
	    headers.set("Content-Type", "application/json");
	    HttpEntity<String> entity = new HttpEntity<>(headers);

	    try {
	        // Fetch topics directly related to the student
	        ParameterizedTypeReference<List<AssignmentTopicNameResponseDto>> responseType = 
	            new ParameterizedTypeReference<List<AssignmentTopicNameResponseDto>>() {};
	        
	        ResponseEntity<List<AssignmentTopicNameResponseDto>> res = template.exchange(
	            url, 
	            HttpMethod.GET, 
	            entity, 
	            responseType
	        );

	        // Return the fetched topics from the service
	        return res.getBody(); 

	    } catch (Exception e) {
	        e.printStackTrace(); 
	    }
	    return Collections.emptyList(); 
	}



	

	public String saveAssignmentStatuses(List<AssignmentStatusRequestDto> assignmentStatusList) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/assignment/status";
		
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<List<AssignmentStatusRequestDto> >request = new HttpEntity<>( assignmentStatusList, headers );
		
		try {
			ResponseEntity<String> result = template.postForEntity( url, request,
					String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}

		return null;
		
	}

	public List<AssignmentStatusResponseDto> getStatus(int id) {
		RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/assignment/status/" + id;

	    HttpHeaders headers = new HttpHeaders();
	    headers.set("Content-Type", "application/json");
	    HttpEntity<String> entity = new HttpEntity<>(headers);

	    try {
	        ParameterizedTypeReference<List<AssignmentStatusResponseDto>> responseType = 
	            new ParameterizedTypeReference<List<AssignmentStatusResponseDto>>() {};
	        
	        ResponseEntity<List<AssignmentStatusResponseDto>> res = template.exchange(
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

	public List<AssignmentStatusResponseDto> getAssignmentStatus(int studentId) {
	    RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/assignment/status/student/" + studentId;

	    HttpHeaders headers = new HttpHeaders();
	    headers.set("Content-Type", "application/json");
	    HttpEntity<String> entity = new HttpEntity<>(headers);

	    try {
	        ParameterizedTypeReference<List<AssignmentStatusResponseDto>> responseType =
	            new ParameterizedTypeReference<List<AssignmentStatusResponseDto>>() {};
	        
	        ResponseEntity<List<AssignmentStatusResponseDto>> res = template.exchange(
	            url, 
	            HttpMethod.GET, 
	            entity, 
	            responseType
	        );
	        return res.getBody();

	    } catch (Exception e) {
	        e.printStackTrace();
	        // logger.error("Error fetching assignment status for studentId: {}", studentId, e);
	    }
	    return Collections.emptyList();
	}

	
}
