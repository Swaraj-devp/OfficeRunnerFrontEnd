package com.office.dto;

import java.time.LocalDate;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor
public class BatchResponseDto {
	
	private int id;
	private String name;
	private List<SubjectResponseDto> subjects;
	private String duration;
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate startDate;
	
	

}
