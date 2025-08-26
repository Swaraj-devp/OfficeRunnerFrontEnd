package com.office.dto;

import java.time.LocalDate;
import org.springframework.format.annotation.DateTimeFormat;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class PaymentHistoryResponseDto {

    private Long id;                   
    private int studentId;             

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
