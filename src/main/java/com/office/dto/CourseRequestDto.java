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
public class CourseRequestDto {

    private int id;
    private String name;
    private List<Integer> subjects;
    private long fees;
    private List<Integer> teacher;
    private String duration;
}
