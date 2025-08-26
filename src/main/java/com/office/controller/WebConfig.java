package com.office.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Autowired
    private LoginInterceptor loginInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(loginInterceptor)
                .addPathPatterns("/students/add-student-form", "/students/all-student-form", "/batches/add-batch-form", "/courses/add-course-form","/courses/all-course-form")
                .excludePathPatterns("/", "/index", "/change", "/sign", "/login", "/validateLogin");
    }
}
