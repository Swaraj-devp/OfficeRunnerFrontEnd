package com.office.service;

import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.HttpServerErrorException;
import org.springframework.web.client.RestTemplate;

import com.office.dto.ChangePasswordRequestDto;
import com.office.dto.LoginDto;
import com.office.dto.LoginResponseDto;

import lombok.extern.slf4j.Slf4j;

@Service
@Slf4j
public class LoginServices {

    private String loginApiUrl = "http://localhost:6363/login-user";
    
    private String changePasswordApiUrl = "http://localhost:6363/change-password";

    public boolean validateUser(LoginDto loginDto) {
        RestTemplate restTemplate = new RestTemplate();
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<LoginDto> entity = new HttpEntity<>(loginDto, headers);

        try {
            ResponseEntity<Void> response = restTemplate.postForEntity(loginApiUrl, entity, Void.class);
            return response.getStatusCode() == HttpStatus.OK;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
        
        
    }

    public boolean changePassword(ChangePasswordRequestDto changePasswordDto) {
        RestTemplate restTemplate = new RestTemplate();
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<ChangePasswordRequestDto> entity = new HttpEntity<>(changePasswordDto, headers);

        try {
            ResponseEntity<Void> response = restTemplate.exchange(changePasswordApiUrl, HttpMethod.PUT, entity, Void.class);
            return response.getStatusCode() == HttpStatus.OK;
        } catch (HttpClientErrorException e) {
           
            System.err.println("Client error: " + e.getStatusCode() + " - " + e.getStatusText());
        } catch (HttpServerErrorException e) {
            
            System.err.println("Server error: " + e.getStatusCode() + " - " + e.getStatusText());
        } catch (Exception e) {
          
            e.printStackTrace();
        }
        return false;
    }	


public LoginResponseDto getStudent(String username) {
    RestTemplate restTemplate = new RestTemplate();
    
    String url = "http://localhost:6363/username/" + username;

    // Set headers (if required)
    HttpHeaders headers = new HttpHeaders();
    headers.setContentType(MediaType.APPLICATION_JSON);

    // Create an HttpEntity with the headers (optional if no body is required)
    HttpEntity<String> entity = new HttpEntity<>(headers);

    try {
        // Make the GET request
        ResponseEntity<LoginResponseDto> response = restTemplate.exchange(
            url, 
            HttpMethod.GET, 
            entity, 
            LoginResponseDto.class
        );

        // Return the student data
        return response.getBody();
    } catch (HttpClientErrorException e) {
        log.error("Error occurred while fetching student details: " + e.getMessage(), e);
        // Handle specific errors based on the HTTP status code if necessary
        return null;
    } catch (Exception e) {
        log.error("An unexpected error occurred: " + e.getMessage(), e);
        return null;
    }
}

}
