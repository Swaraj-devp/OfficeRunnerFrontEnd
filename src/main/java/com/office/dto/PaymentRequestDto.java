package com.office.dto;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor
public class PaymentRequestDto {

	private float fees;
	private float paidFees;
	private float pendingFees;
	private String paymentStatus;
	@DateTimeFormat( pattern = "yyyy-MM-dd" )
	public LocalDate paymentDate;
}
