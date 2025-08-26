package com.office.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Course {

	private int id;

	private String name;

	private String subjects;

	private long fees;

	private String teacher;

	private String duration;


	


}
