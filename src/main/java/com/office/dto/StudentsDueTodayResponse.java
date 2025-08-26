package com.office.dto;

import java.util.List;

public class StudentsDueTodayResponse {
	private List<StudentResponseDto> students;
	private int count;

	public StudentsDueTodayResponse() {

	};

	public StudentsDueTodayResponse(List<StudentResponseDto> students, int count) {
		this.students = students;
		this.count = count;
	}

	
	public List<StudentResponseDto> getStudents() {
		return students;
	}

	public void setStudents(List<StudentResponseDto> students) {
		this.students = students;
	}

	public int getCount() {
		return count;
	}

	public void setCount(int count) {
		this.count = count;
	}
}
