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

import com.office.dto.CourseRequestDto;
import com.office.dto.CourseResponseDto;
import com.office.dto.StudentResponseDto;
import com.office.dto.SubjectResponseDto;

@Service
public class CourseService {

	public List<StudentResponseDto> getAll() {

		return null;
	}

	public String add( CourseRequestDto dto ) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/courses";
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<CourseRequestDto> request = new HttpEntity<>( dto, headers );
		try {
			ResponseEntity<String> result = template.postForEntity( url, request, String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}

	public List<CourseResponseDto> selectallcourse() {

		return null;
	}

	public List<CourseResponseDto> selectall() {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/courses";
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ParameterizedTypeReference<List<CourseResponseDto>> responseType = new ParameterizedTypeReference<List<CourseResponseDto>>() {
			};
			ResponseEntity<List<CourseResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;

	}
	
	 public CourseResponseDto getCourseById(int id) {
	        RestTemplate template = new RestTemplate();
	        String url = "http://localhost:6363/courses/id/" + id;
	        HttpHeaders headers = new HttpHeaders();
	        HttpEntity<String> entity = new HttpEntity<>("body", headers);
	        try {
	            ResponseEntity<CourseResponseDto> res = template.exchange(url, HttpMethod.GET, entity, CourseResponseDto.class);
	            return res.getBody();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return null;
	    }

	    public String updateCourse(CourseRequestDto dto) {
	        RestTemplate template = new RestTemplate();

	        String url = "http://localhost:6363/courses" ;
	        HttpHeaders headers = new HttpHeaders();
	        headers.setContentType(MediaType.APPLICATION_JSON);

	        HttpEntity<CourseRequestDto> request = new HttpEntity<>(dto, headers);
	        try {
	            ResponseEntity<String> result = template.exchange(url, HttpMethod.PUT, request, String.class);
	            return result.getBody();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return null;
	    }

		public List<CourseResponseDto> getAllSubjects() {
			return null;
		}

		public List<SubjectResponseDto> getSubjects() {
			RestTemplate template = new RestTemplate();
			String url = "http://localhost:6363/courses/allSubjects";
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
	    
	    
	   

}
