package com.office.dto;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
public class PaymentInfoDto {

	private float fees;
	private float paidFees;
	private float pendingFees;
	private String paymentStatus;
	
	@DateTimeFormat(pattern = "dd/mm/yyyy")
	private LocalDate paymentDate;
	
}
