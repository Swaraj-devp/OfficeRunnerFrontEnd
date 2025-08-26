package com.office.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import com.office.dto.AssignmentStatusResponseDto;
import com.office.dto.AssignmentTopicNameResponseDto;
import com.office.dto.BatchResponseDto;
import com.office.dto.CourseResponseDto;
import com.office.dto.PaymentHistoryResponseDto;
import com.office.dto.StudentRequestDto;
import com.office.dto.StudentResponseDto;
import com.office.dto.StudentsDueTodayResponse;
import com.office.service.AssigementService;
import com.office.service.AttendanceService;
import com.office.service.BatchService;
import com.office.service.CourseService;
import com.office.service.PaymentHistoryService;
import com.office.service.StudentService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/students")
public class StudentController {

	@Autowired
	private StudentService service;
	@Autowired
	private CourseService courseService;

	@Autowired
	private BatchService batchService;
	
	@Autowired
	private AssigementService assigementService;
	
	@Autowired
	private AttendanceService attendanceService;
	
	@Autowired
    private PaymentHistoryService historyService;

	private static final Logger logger = LoggerFactory.getLogger(AttendanceController.class);

	@GetMapping("/add-student-form")
	public String addStudent(Model model) {
		List<CourseResponseDto> list = courseService.selectall();
		model.addAttribute("courses", list);

		List<BatchResponseDto> batches = batchService.selectall();

		model.addAttribute("batches", batches);
		return "students/add";
	}

	@GetMapping("/update-student-form/{id}")
	public String updateStudentForm(@PathVariable int id, Model model) {
		StudentResponseDto dto = service.getById(id);
		if (dto != null) {
			log.info("update student successfully");

			model.addAttribute("student", dto);
		} else {
			log.error("unable to update");
		}
		List<CourseResponseDto> list = courseService.selectall();
		model.addAttribute("courses", list);
		List<BatchResponseDto> batch = batchService.selectall();
		model.addAttribute("batches", batch);
		return "students/update";
	}

	@PostMapping("/update")
	public String updateStudent(@ModelAttribute StudentRequestDto dto, Model model) {
		String isAdded = service.update(dto);

		if ("Student updated successfully".equals(isAdded)) {
			log.info("Student updated successfully");
			model.addAttribute("successMsg", "Student updated successfully");
			return "students/result";
		} else {
			log.error("Error in updating student");
			List<StudentResponseDto> list = service.selectall();
			if (list != null) {
				model.addAttribute("studlist", list);
				return "students/studentList";
			}
		}
		model.addAttribute("errorMsg", "Error in updating student.");
		return "students/error";

	}

	@GetMapping("/deleteRecord")
	public String deleteRecord(@RequestParam int id, Model model) {
		String isDeleted = service.deleteStudent(id);
		if (isDeleted.equals("Student deleted successfully")) {
			log.info("Student deleted successfully");
			model.addAttribute("msg", "Student deleted successfully");
			return "students/result";
		} else {
			log.error("Unable to delete");
			model.addAttribute("errorMsg", "Unable to delete");
			return "students/error";
		}
	}

	@GetMapping("/all-student-form")
	public String allstudentForm(@ModelAttribute StudentResponseDto dto, Model model) {
		List<StudentResponseDto> list = service.selectall();
		if (list != null) {

			model.addAttribute("studlist", list);
			return "students/studentList";
		} else {

		}
		return "error";
	}

	@GetMapping("/search-name")
	public String findName(@RequestParam String name, Model model) {
		StudentResponseDto dto = service.getName(name);
		log.info("name added successfully");
		model.addAttribute("student", dto);
		log.error("unable to added name");
		return "students/studentList";
	}

	@PostMapping
	public String addStudentForm(@ModelAttribute StudentRequestDto dto, Model model) {
		String isAdded = service.register(dto);

		if ("Student added successfully".equals(isAdded)) {
			model.addAttribute("successMsg", "Student  added successfully");
			List<StudentResponseDto> list = service.selectall();
			if (list != null) {
				model.addAttribute("studlist", list);
				return "students/result";
			}
		}
		model.addAttribute("errorMsg", "Error in registering student.");
		return "students/add";
	}

	@GetMapping("/search")
	public String findByName(@RequestParam String name, Model model) {
		StudentResponseDto dto = service.getByName(name);
		log.info("student search added successfully");
		model.addAttribute("student", dto);
		log.error("student unable to added");
		return "students/studentList";
	}

	@GetMapping("/detail/{id}")
	public String detail(@PathVariable int id, Model model) {
		StudentResponseDto dto = service.getById(id);

		if (dto == null) {
			logger.error("Student not found with id: {}", id);
		}

		logger.info("Retrieved student details: {}", dto);
		model.addAttribute("student", dto);

		model.addAttribute("courses", courseService.selectall());
		model.addAttribute("batches", batchService.selectall());

		List<Integer> batchIds = dto.getBatches().stream().map(BatchResponseDto::getId).collect(Collectors.toList());

		Map<Integer, Map<LocalDate, String>> attendanceHistory = attendanceService
				.getAttendanceHistoryForMultipleBatches(id, batchIds);

		Map<Integer, Map<LocalDate, String>> sortedAttendanceHistory = new HashMap<>();
		attendanceHistory.forEach((batchId, dateStatusMap) -> {
			Map<LocalDate, String> sortedMap = dateStatusMap.entrySet().stream()
					.sorted(Map.Entry.<LocalDate, String>comparingByKey().reversed()).collect(Collectors
							.toMap(Map.Entry::getKey, Map.Entry::getValue, (e1, e2) -> e1, LinkedHashMap::new));
			sortedAttendanceHistory.put(batchId, sortedMap);
		});

		String attendanceHistoryJson = "";
		try {
			ObjectMapper objectMapper = new ObjectMapper();
			objectMapper.registerModule(new JavaTimeModule());
			objectMapper.disable(SerializationFeature.WRITE_DATES_AS_TIMESTAMPS);
			attendanceHistoryJson = objectMapper.writeValueAsString(sortedAttendanceHistory);
		} catch (JsonProcessingException e) {
			logger.error("Error converting attendance history to JSON", e);
		}

		model.addAttribute("attendanceHistoryJson", attendanceHistoryJson);

		Set<LocalDate> attendanceDates = new HashSet<>();
		sortedAttendanceHistory.values().forEach(studentHistory -> attendanceDates.addAll(studentHistory.keySet()));
		List<LocalDate> sortedAttendanceDates = new ArrayList<>(attendanceDates);
		sortedAttendanceDates.sort(Comparator.reverseOrder());
		model.addAttribute("attendanceHistoryDates", sortedAttendanceDates);
		
		 // Fetch assignment statuses
	    List<AssignmentStatusResponseDto> statusDtoList = assigementService.getAssignmentStatus(id);

	    if (statusDtoList != null) {
	        model.addAttribute("statusList", statusDtoList);
	        logger.info("Assignment statuses fetched: {}", statusDtoList);
	    } else {
	        logger.error("No assignment statuses found for student id: {}", id);
	    }

	    // Fetch topics for the student's batches from the modified service method
	    List<AssignmentTopicNameResponseDto> topicsList = assigementService.getAllTopicsForStudentBatches(id);

	    // Map topic ID to topic name
	    Map<Integer, String> topicIdToNameMap = topicsList.stream()
	        .collect(Collectors.toMap(AssignmentTopicNameResponseDto::getId, 
	                                  topic -> topic.getTopic().get(0))); // Assuming topic is a list

	    // Add the map to the model
	    model.addAttribute("topicIdToNameMap", topicIdToNameMap);

		logger.info("attendanceHistoryJson: {}", attendanceHistoryJson);
		logger.info("attendanceHistoryDates: {}", sortedAttendanceDates);

		
		List<PaymentHistoryResponseDto> paymentHistoryList = historyService.getPaymentHistoryByStudentId(id);
	    if (paymentHistoryList != null) {
	        model.addAttribute("paymentHistory", paymentHistoryList);
	        logger.info("Payment history fetched for student id: {}", id);
	    } else {
	        logger.error("No payment history found for student id: {}", id);
	    }

	    
		
		return "students/details";
	}

	

	@GetMapping("/batch/{batchId}")
	public String getStudentsByBatchId(@PathVariable int batchId, Model model) {
		logger.info("Fetching students and attendance for batchId: {}", batchId);
		List<StudentResponseDto> students = service.getStudentsByBatchId(batchId);
		Map<Integer, Map<LocalDate, String>> history = attendanceService.getAttendanceHistory(batchId);
		logger.info("Students: {}", students);
		logger.info("Attendance History: {}", history);
		ObjectMapper objectMapper = new ObjectMapper();
		objectMapper.registerModule(new JavaTimeModule());
		objectMapper.disable(SerializationFeature.WRITE_DATES_AS_TIMESTAMPS);
		String attendanceHistoryJson = "";
		try {
			attendanceHistoryJson = objectMapper.writeValueAsString(history);
		} catch (JsonProcessingException e) {
			logger.error("Error converting attendance history to JSON", e);
		}
		model.addAttribute("attendanceHistoryJson", attendanceHistoryJson);
		model.addAttribute("students", students);
		model.addAttribute("batchId", batchId);
		logger.info("attendanceHistoryJson : {}", attendanceHistoryJson);
		logger.info("students : {}", students);

		Set<LocalDate> attendanceDates = new HashSet<>();
		for (Map<LocalDate, String> studentHistory : history.values()) {
			attendanceDates.addAll(studentHistory.keySet());
		}
		List<LocalDate> sortedAttendanceDates = new ArrayList<>(attendanceDates);
		sortedAttendanceDates.sort(Comparator.reverseOrder());
		model.addAttribute("attendanceHistoryDates", sortedAttendanceDates);
		logger.info("attendanceHistoryDates : {}", sortedAttendanceDates);

		if (!students.isEmpty()) {
			return "students/attendance";
		} else {
			model.addAttribute("errorMsg", "No students found for the specified batch.");
			return "students/error";
		}
	}

	
	@GetMapping("/getRecordBydueDate")
	public String countByDueDate(Model model) {
		StudentsDueTodayResponse dueDatePaymentResponse = service.getTodaysPayment();
		List<StudentResponseDto> dueDatePayment = dueDatePaymentResponse != null ? dueDatePaymentResponse.getStudents()
				: new ArrayList<>();
		int paymentCount = dueDatePaymentResponse != null ? dueDatePaymentResponse.getCount() : 0;
		model.addAttribute("dueDatePayment", dueDatePayment);
		model.addAttribute("paymentCount", paymentCount);

		return "students/dueDatepay";
	}
	
	

}
