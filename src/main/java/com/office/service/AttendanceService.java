package com.office.service;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.office.dto.AttendanceRequestDto;

@Service
public class AttendanceService {
	private static final Logger logger = LoggerFactory.getLogger(AttendanceService.class);

    @Autowired
    private RestTemplate restTemplate;

    public String saveAttendance(AttendanceRequestDto dto) {
        String url = "http://localhost:6363/attendance/save";
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<AttendanceRequestDto> request = new HttpEntity<>(dto, headers);

        try {
            ResponseEntity<String> response = restTemplate.exchange(url, HttpMethod.POST, request, String.class);
            return response.getStatusCode() == HttpStatus.OK ? response.getBody() : "Failed to save attendance";
        } catch (Exception e) {
            e.printStackTrace();
            return "Error occurred while saving attendance";
        }
    }
    
    
    public Map<Integer, Map<LocalDate, String>> getAttendanceHistory(int batchId) {
        String url = "http://localhost:6363/attendance/history/" + batchId;
        HttpHeaders headers = new HttpHeaders();
        HttpEntity<String> entity = new HttpEntity<>(headers);

        try {
            ResponseEntity<Map> response = restTemplate.exchange(url, HttpMethod.GET, entity, Map.class);
            
            @SuppressWarnings("unchecked")
            Map<Integer, Map<LocalDate, String>> attendanceHistory = (Map<Integer, Map<LocalDate, String>>) response.getBody();
            return attendanceHistory != null ? attendanceHistory : new HashMap<>();
        } catch (Exception e) {
            logger.error("Error occurred while retrieving attendance history", e);
            return new HashMap<>();
        }
    }

    public Map<Integer, Map<LocalDate, String>> getAttendanceHistoryForMultipleBatches(int studentId, List<Integer> batchIds) {
        Map<Integer, Map<LocalDate, String>> finalAttendanceHistory = new HashMap<>();

        for (Integer batchId : batchIds) {
            String url = "http://localhost:6363/attendance/history/student/" + studentId;
            HttpHeaders headers = new HttpHeaders();
            HttpEntity<String> entity = new HttpEntity<>(headers);

            try {
                ResponseEntity<Map<Integer, Map<LocalDate, String>>> response = restTemplate.exchange(url, HttpMethod.GET, entity, new ParameterizedTypeReference<Map<Integer, Map<LocalDate, String>>>() {});

                Map<Integer, Map<LocalDate, String>> attendanceHistory = response.getBody();

                if (attendanceHistory != null) {
                    attendanceHistory.forEach((key, value) -> {
                        finalAttendanceHistory.merge(key, value, (existingValue, newValue) -> {
                            existingValue.putAll(newValue);
                            return existingValue;
                        });
                    });
                }
            } catch (Exception e) {
                logger.error("Error occurred while retrieving attendance history for batch ID: " + batchId, e);
            }
        }

        return finalAttendanceHistory;
    }


	}
