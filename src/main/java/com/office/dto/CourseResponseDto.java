package com.office.dto;

import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class CourseResponseDto {

    private int id;
    private String name;
    private List<SubjectResponseDto> subjects;
    private long fees;
    private List<TeacherResponseDto> teacher; 
    private String duration;
}
