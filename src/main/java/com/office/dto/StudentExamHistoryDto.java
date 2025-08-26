package com.office.dto;

import java.util.ArrayList;
import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
public class StudentExamHistoryDto {

	private int studentId;
	private long examId;
	private int marks;
    private List<SelectedOptionsDto> selectedAnswers = new ArrayList<>(); // List of selected answers

}
