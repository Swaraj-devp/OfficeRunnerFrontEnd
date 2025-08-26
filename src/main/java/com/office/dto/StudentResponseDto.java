package com.office.dto;

import java.time.LocalDate;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;


import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class StudentResponseDto {

    private int id;
    private String name;
    private String contact;
    private String email;
    private String address;
    private String gender;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate birthDate;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate joiningDate;

    private String qualification;
    private List<BatchResponseDto> batches;
    private int batchId;
    private List<CourseResponseDto> courses;

    private String status;
    private Course course;
    
    private float fees;
    
    private float discount;
    private float onlinePayment;
    private float cashPayment;
    
    private float paidFees;
    private float pendingFees;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate paymentDate;
  
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate dueDate;
    
    private String paymentStatus;

}