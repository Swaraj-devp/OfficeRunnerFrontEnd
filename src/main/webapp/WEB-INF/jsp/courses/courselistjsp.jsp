<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<link rel="stylesheet" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css" />

<jsp:include page="../modules/header.jsp" />
<div class="container-fluid">
    <div class="row">
        <div class="col-md-2"></div>
        <div class="col-md-10">
            <div class="card mt-2">
                <div class="card-header">
                    <h5 class="mb-0">Course List</h5>
                </div>
                <div class="card-body" style="max-height: 450px; overflow-y: auto;">
                    <div style="overflow-x: auto;">
                        <table id="courseTable" class="table table-bordered table-striped">
                            <thead class="thead-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Subject</th>
                                    <th>Fee</th>
                                    <th>Teacher</th>
                                    <th>Duration</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="course" items="${courseslist}">
                                    <tr>
                                        <td>${course.id}</td>
                                        <td>${course.name}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty course.subjects}">
                                                    <c:forEach items="${course.subjects}" var="subject">
                                                        ${subject.name}<br />
                                                    </c:forEach>
                                                </c:when>
                                                <c:otherwise>
                                                    N/A
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${course.fees}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty course.teacher}">
                                                    <c:forEach items="${course.teacher}" var="teacher">
                                                        ${teacher.name}<br />
                                                    </c:forEach>
                                                </c:when>
                                                <c:otherwise>
                                                    N/A
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${course.duration}</td>
                                        <td>
                                            <a href="<c:url value='/courses/update-course-form/${course.id}' />" class="text-primary">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <a href="<c:url value='/deleteCourse?id=${course.id}' />" class="text-danger" style="margin-left: 10px;">
                                                <i class="fas fa-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script>
    $(document).ready(function() {
        $('#courseTable').DataTable({
            "paging": true,
            "lengthChange": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "autoWidth": false,
            "pageLength": 10,
            "order": [[ 1, "asc" ]]
        });
    });
</script>
