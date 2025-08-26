package com.office.dto;

import java.time.LocalDate;
import org.springframework.format.annotation.DateTimeFormat;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class PaymentHistoryRequestDto {

    private int studentId;
    private String studentName;
    private float fees;
    private float discount;
    private float paidFees;
    private float pendingFees;
    private String paymentStatus;

    private float onlinePayment;
    private float cashPayment;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate paymentDate;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate dueDate;
}


