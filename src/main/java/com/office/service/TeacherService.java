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

import com.office.dto.BatchResponseDto;
import com.office.dto.TeacherRequestDto;
import com.office.dto.TeacherResponseDto;

@Service
public class TeacherService {

	public String addTeacher(TeacherRequestDto dto) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/teachers";
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType(MediaType.APPLICATION_JSON);

		HttpEntity<TeacherRequestDto> request = new HttpEntity<>(dto, headers);
		try {
			ResponseEntity<String> result = template.postForEntity(url, request, String.class);
			return result.getBody();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public List<TeacherResponseDto> teacherList() {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/teachers";
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<String>("body", headers);

		try {
			ParameterizedTypeReference<List<TeacherResponseDto>> responseType = new ParameterizedTypeReference<List<TeacherResponseDto>>() {

			};
			ResponseEntity<List<TeacherResponseDto>> response = template.exchange(url, HttpMethod.GET, entity,
					responseType);
			return response.getBody();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public String updateTeacher(TeacherRequestDto dto) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/teachers";
		HttpHeaders headers = new HttpHeaders();

		headers.setContentType(MediaType.APPLICATION_JSON);

		HttpEntity<TeacherRequestDto> request = new HttpEntity<>(dto, headers);
		try {
			ResponseEntity<String> result = template.exchange(url, HttpMethod.PUT, request, String.class);
			return result.getBody();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public TeacherResponseDto getById(int id) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/teachers/id/" + id;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>("body", headers);
		try {
			ResponseEntity<TeacherResponseDto> res = template.exchange(url, HttpMethod.GET, entity,
					TeacherResponseDto.class);
			return res.getBody();

		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public String deleteTeacher(int id) {
	    RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/teachers/deleteTeacher/" + id;
	    HttpHeaders headers = new HttpHeaders();
	    HttpEntity<String> entity = new HttpEntity<>("body", headers);
	    
	    try {
	       
	        ResponseEntity<String> res = template.exchange(url, HttpMethod.DELETE, entity, String.class);
	        return res.getBody();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return null;
	}

}
