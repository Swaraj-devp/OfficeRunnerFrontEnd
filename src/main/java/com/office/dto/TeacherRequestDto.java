package com.office.dto;

import lombok.AllArgsConstructor;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
public class TeacherRequestDto {
	private int id;
	private String name;
	private String contact;
	private String email;
	private String address;
	private String gender;
	

}
