package com.office.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
public class LoginResponseDto {

	private int id;
	private String username;
	 private String password;
	 private String newPassword;
	 private String confirmPassword;
}
