package com.office.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.office.dto.PaymentHistoryRequestDto;
import com.office.dto.PaymentHistoryResponseDto;
import com.office.dto.StudentResponseDto;
import com.office.service.PaymentHistoryService;
import com.office.service.StudentService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/payment/history")
public class PaymentHistoryController {

    @Autowired
    private StudentService studentService;

    @Autowired
    private PaymentHistoryService historyService;

   
    @GetMapping("/add-payment-form/{studentId}")
    public String paymentHistoryForm(@PathVariable int studentId, Model model) {
        try {
            StudentResponseDto student = studentService.getById(studentId);
            if (student != null) {
                log.info("Payment form displayed for studentId: {}", studentId);
                model.addAttribute("student", student);
                return "payment/addPayment";
            } else {
                log.error("Student with id {} not found.");
                model.addAttribute("errorMessage", "Student not found with ID: " + studentId);
                return "errorPage";  
            }
        } catch (Exception e) {
            log.error("Error occurred while fetching student data for ID: {}", studentId, e);
            model.addAttribute("errorMessage", "An unexpected error occurred while loading payment form.");
            return "errorPage";
        }
    }

    @PostMapping
    public String addPayment(@ModelAttribute PaymentHistoryRequestDto dto, Model model) {
        try {
            String result = historyService.add(dto);
            if ("Payment done successfully".equals(result)) {
                log.info("Payment added successfully for studentId: {}", dto.getStudentId());

               
                StudentResponseDto student = studentService.getById(dto.getStudentId());
                model.addAttribute("student", student);
                model.addAttribute("successMsg", "Payment added successfully.");

                return "payment/result"; 
            } else {
                log.error("Payment processing failed for studentId: {}", dto.getStudentId());
                model.addAttribute("errorMessage", "Failed to process payment. Please try again.");
                return "payment/addPayment"; 
            }
        } catch (Exception e) {
            log.error("An error occurred while adding payment for studentId: {}", dto.getStudentId(), e);
            model.addAttribute("errorMessage", "An unexpected error occurred during payment processing.");
            return "payment/addPayment";  
        }
    }
    
    
    @GetMapping("/student/{studentId}/details")
    public String getStudentPaymentHistoryDetails(@PathVariable int studentId, Model model) {
        List<PaymentHistoryResponseDto> paymentHistory = historyService.getPaymentHistoryByStudentId(studentId);
        model.addAttribute("paymentHistory", paymentHistory);
        return "student/details";  
    }
    
    

}
