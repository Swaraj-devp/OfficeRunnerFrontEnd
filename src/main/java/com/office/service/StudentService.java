package com.office.service;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;

import com.office.dto.StudentRequestDto;
import com.office.dto.StudentResponseDto;
import com.office.dto.StudentsDueTodayResponse;

@Service
public class StudentService {
	
	
	
	
	public String register(StudentRequestDto dto) {
        RestTemplate template = new RestTemplate();

        String url = "http://localhost:6363/students";  // Remote service URL
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<StudentRequestDto> request = new HttpEntity<>(dto, headers);
        try {
            // Send the request to the remote service
            ResponseEntity<String> result = template.exchange(url, HttpMethod.POST, request, String.class);
            return result.getBody();  // Return success message from the response
        } catch (Exception e) {
            e.printStackTrace();
            return "Error occurred while registering student.";  // Return error message
        }
    }


	public List<StudentResponseDto> selectall() {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/students";
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ParameterizedTypeReference<List<StudentResponseDto>> responseType = new ParameterizedTypeReference<List<StudentResponseDto>>() {
			};
			ResponseEntity<List<StudentResponseDto>> res = template.exchange( url, HttpMethod.GET, entity, responseType );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;

		
		
	}

	

	public String deleteStudent( int id ) {
		String url = "http://localhost:6363/students/deactivate/" + id;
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

	public StudentResponseDto getById( int id ) {

		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/students/id/" + id;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ResponseEntity<StudentResponseDto> res = template.exchange( url, HttpMethod.GET, entity, StudentResponseDto.class );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}


	public String update( StudentRequestDto dto ) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/students";
		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<StudentRequestDto> request = new HttpEntity<>( dto, headers );
		try {
			ResponseEntity<String> result = template.exchange( url, HttpMethod.PUT, request, String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}

	public StudentResponseDto getByName( String name ) {

		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/students/name/" + name;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ResponseEntity<StudentResponseDto> res = template.exchange( url, HttpMethod.GET, entity, StudentResponseDto.class );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}

	public StudentResponseDto getName( String name ) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/students/search/" + name;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ResponseEntity<StudentResponseDto> res = template.exchange( url, HttpMethod.GET, entity, StudentResponseDto.class );
			return res.getBody();

		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}

	public StudentResponseDto details(int id) {
		RestTemplate template = new RestTemplate();
		String url = "http://localhost:6363/students/details/" + id;
		HttpHeaders headers = new HttpHeaders();
		HttpEntity<String> entity = new HttpEntity<>( "body", headers );
		try {
			ResponseEntity<StudentResponseDto> res = template.exchange( url, HttpMethod.GET, entity, StudentResponseDto.class );
			return res.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}

	public List<StudentResponseDto> getTodaysBirthdays() {
	 RestTemplate template = new RestTemplate();
	        String url = "http://localhost:6363/students";
	        HttpHeaders headers = new HttpHeaders();
	        HttpEntity<String> entity = new HttpEntity<>("body", headers);
	        
	        try {
	            
	            ParameterizedTypeReference<List<StudentResponseDto>> responseType = new ParameterizedTypeReference<List<StudentResponseDto>>() {};
	            ResponseEntity<List<StudentResponseDto>> res = template.exchange(url, HttpMethod.GET, entity, responseType);
	            List<StudentResponseDto> students = res.getBody();
	            
	            
	            LocalDate today = LocalDate.now();
	            List<StudentResponseDto> birthdayStudents = students.stream()
	                .filter(student -> {
	                    LocalDate birthDate = student.getBirthDate(); 
	                    return birthDate != null && birthDate.getMonth() == today.getMonth() && birthDate.getDayOfMonth() == today.getDayOfMonth();
	                })
	                .collect(Collectors.toList());

	            return birthdayStudents;

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return null;
	   
	}
	
    public List<StudentResponseDto> getStudentsByBatchId(int batchId) {
    	RestTemplate template = new RestTemplate();
        String url = "http://localhost:6363/students/batch/" + batchId;
        HttpHeaders headers = new HttpHeaders();
        HttpEntity<String> entity = new HttpEntity<>(headers);
        
        try {
            ResponseEntity<List<StudentResponseDto>> response = template.exchange(
                url,
                HttpMethod.GET,
                entity,
                new ParameterizedTypeReference<List<StudentResponseDto>>() {}
            );
            return response.getBody();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }


	
    public StudentsDueTodayResponse getTodaysPayment() {
        RestTemplate template = new RestTemplate();
        String url = "http://localhost:6363/students/due-today";
        HttpHeaders headers = new HttpHeaders();
        HttpEntity<String> entity = new HttpEntity<>("body", headers);

        try {
            ResponseEntity<StudentsDueTodayResponse> responseEntity = template.exchange(
                url, 
                HttpMethod.GET, 
                entity, 
                StudentsDueTodayResponse.class
            );

            return responseEntity.getBody();
        } catch (RestClientException e) {
            System.err.println("Error occurred while calling due-today endpoint: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }

    
    
}





	 
	
	
	
	

