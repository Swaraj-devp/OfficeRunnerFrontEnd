package com.office.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
public class AssignmentStatusResponseDto {
	

		private int id;
		private int batchId;
		private int studentId;
		private int topicId;
		private String status;

	}



