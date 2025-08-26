package com.office.service;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.servlet.function.ServerRequest.Headers;

import com.office.dto.PaymentHistoryRequestDto;
import com.office.dto.PaymentHistoryResponseDto;
import com.office.dto.QuestionResponseDto;

@Service
public class PaymentHistoryService {
	
	

	public String add( PaymentHistoryRequestDto dto ) {
		RestTemplate template = new RestTemplate();

		String url = "http://localhost:6363/payments/history";

		HttpHeaders headers = new HttpHeaders();
		headers.setContentType( MediaType.APPLICATION_JSON );

		HttpEntity<PaymentHistoryRequestDto> request = new HttpEntity<>( dto, headers );
		try {
			ResponseEntity<String> result = template.postForEntity( url, request,
					String.class );
			return result.getBody();
		} catch ( Exception e ) {
			e.printStackTrace();
		}
		return null;
	}

	public List<PaymentHistoryResponseDto> getPaymentHistoryByStudentId(int studentId) {
	    RestTemplate template = new RestTemplate();
	    String url = "http://localhost:6363/payments/history/student/" + studentId;

	    HttpHeaders headers = new HttpHeaders();
	    HttpEntity<String> entity = new HttpEntity<>("body", headers);
	    try {
	        //ResponseEntity<PaymentHistoryResponseDto[]> response = template.getForEntity(url, PaymentHistoryResponseDto[].class);
	        //PaymentHistoryResponseDto[] paymentHistoryArray = response.getBody();
	        //if (paymentHistoryArray != null) {
	           // return Arrays.asList(paymentHistoryArray);
	        //}
	    	ParameterizedTypeReference<List<PaymentHistoryResponseDto>> responseType = new ParameterizedTypeReference<List<PaymentHistoryResponseDto>>() {
			};
			ResponseEntity<List<PaymentHistoryResponseDto>> res = template.exchange(url, HttpMethod.GET, entity, responseType);
			return res.getBody();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    
	    return Collections.emptyList(); 
	}
	
	

}
	

	   
	  
	

	


