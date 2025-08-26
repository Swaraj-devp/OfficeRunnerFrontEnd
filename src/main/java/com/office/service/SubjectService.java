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
import org.springframework.web.servlet.function.ServerRequest.Headers;

import com.office.dto.BatchRequestDto;
import com.office.dto.CourseResponseDto;
import com.office.dto.StudentRequestDto;
import com.office.dto.StudentResponseDto;
import com.office.dto.SubjectRequestDto;
import com.office.dto.SubjectResponseDto;

@Service
public class SubjectService {

	public String  add(SubjectRequestDto dto) {
        RestTemplate template=new RestTemplate();
        String url="http://localhost:6363/subjects";
        
        HttpHeaders headers=new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        
        HttpEntity<SubjectRequestDto>request=new HttpEntity<>(dto,headers);
        try {
			ResponseEntity<String>result=template.postForEntity(url, request, String.class);
			return result.getBody();
        	
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public static List<SubjectResponseDto> selectall() {
     RestTemplate template=new RestTemplate();
     String url="http://localhost:6363/subjects";
     HttpHeaders headers=new HttpHeaders();
     HttpEntity<String>entity=new HttpEntity<>("body",headers);
     try {
    		ParameterizedTypeReference<List<SubjectResponseDto>> responseType = new ParameterizedTypeReference<List<SubjectResponseDto>>() {
    		};
    		ResponseEntity<List<SubjectResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType );
    		return res.getBody();
		
	} catch (Exception e) {
		e.printStackTrace();
	}
		return null;
	}

	

	public String update(SubjectResponseDto dto) {
		RestTemplate template=new RestTemplate();
		
		String url="http://localhost:6363/subjects";
		HttpHeaders headers=new HttpHeaders();
		headers.setContentType(MediaType.APPLICATION_JSON);
		HttpEntity<SubjectRequestDto> request=new HttpEntity(dto,headers);
		try {
			ResponseEntity<String> result = template.exchange( url, HttpMethod.PUT, request, String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
		}



public SubjectResponseDto getById( int id ) {

	RestTemplate template = new RestTemplate();
	String url = "http://localhost:6363/subjects/id/" + id;
	
	HttpHeaders headers = new HttpHeaders();
	headers.setContentType(MediaType.APPLICATION_JSON);
	
	HttpEntity<String> entity = new HttpEntity<>( "body", headers );
	try {
		ResponseEntity<SubjectResponseDto> res = template.exchange( url, HttpMethod.GET, entity, SubjectResponseDto.class );
		return res.getBody();

	} catch ( Exception e ) {
		e.printStackTrace();
	}
	return null;
}
}







