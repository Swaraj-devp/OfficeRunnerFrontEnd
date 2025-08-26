package com.office.dto;

import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
public class ExamRequestDto {
 
	private String examName;
    private String subject;
    private List<QuestionRequestDto> questions;
}
