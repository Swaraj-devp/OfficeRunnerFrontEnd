<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />

<!-- Bootstrap and Select2 CSS -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/css/select2.min.css" />
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />

<!-- jQuery, Bootstrap, Select2, and SweetAlert JS -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/js/select2.min.js"></script>
<script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>

<style type="text/css">
/* Custom CSS (if any) */
</style>

<!-- Start::app-content -->
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <!-- Start:: row-1 -->
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Update Course</div>
                    </div>
                    <div class="card-body">
                        <form id="updateForm" action="/courses/update-course" method="post">
                            <div class="row">
                                <!-- Name -->
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="name" class="form-label">Name:</label>
                                        <input type="hidden" id="id" name="id" value="${course.id}">
                                        <input type="text" class="form-control" id="name" name="name" placeholder="Enter Name" value="${course.name}" required>
                                    </div>
                                </div>

                                <!-- Subjects Multiselect -->
                              <!-- Subjects Multiselect -->
<div class="col-xl-6">
    <label for="subjects" class="form-label">Subjects</label>
    <select class="form-control select2" name="subjects" id="subjects" multiple>
        <c:forEach var="sub" items="${subjects}">
            <option value="${sub.id}"
                <c:forEach var="courseSubject" items="${course.subjects}">
                    <c:if test="${courseSubject.id == sub.id}">selected</c:if>
                </c:forEach>
            >${sub.name}</option>
        </c:forEach>
    </select>
</div>

<!-- Teachers Multiselect -->
<div class="col-xl-6">
    <div class="mb-3">
        <label for="teacher" class="form-label">Teacher:</label>
        <select class="form-control select2" id="teacher" name="teacher" multiple required>
            <c:forEach var="teacher" items="${teachers}">
                <option value="${teacher.id}" 
                    <c:forEach var="courseTeacher" items="${course.teacher}">
                        <c:if test="${courseTeacher.id == teacher.id}">selected</c:if>
                    </c:forEach>
                >${teacher.name}</option>
            </c:forEach>
        </select>
    </div>
</div>


                                <!-- Fees -->
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="fees" class="form-label">Fees:</label>
                                        <input type="number" class="form-control" id="fees" name="fees" placeholder="Enter Fees" value="${course.fees}" required>
                                    </div>
                                </div>

                                
                               

                                <!-- Duration -->
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="duration" class="form-label">Duration:</label>
                                        <input type="text" class="form-control" id="duration" name="duration" placeholder="Enter Duration" value="${course.duration}" required>
                                    </div>
                                </div>

                                <!-- Submit Button -->
                                <div class="col-xl-12">
                                    <input type="submit" class="btn btn-primary" value="Submit" />
                                </div>
                            </div>
                        </form>
                    </div>
                    <div class="card-footer d-none border-top-0"></div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    // Initialize Select2 for multiple selection
    $('.select2').select2({
        placeholder: "Select options",
        width: '100%'
    });

    // Form submit with SweetAlert feedback
    $('#updateForm').on('submit', function(event) {
        event.preventDefault();

        const formData = new FormData(this);
        let valid = true;

        formData.forEach((value) => {
            if (!value.trim()) {
                valid = false;
            }
        });

        if (!valid) {
            swal("Oops!", "Please fill out all fields!", "error");
            return;
        }

        $.ajax({
            url: this.action,
            type: this.method,
            data: formData,
            processData: false,
            contentType: false,
            success: function(response) {
                swal("Thanks!", "Course updated successfully!", "success").then(() => {
                	window.location.href = '/courses/all-course-form';
                });
            },
            error: function() {
                swal("Oops!", "Something went wrong!", "error");
            }
        });
    });
});
</script>

<jsp:include page="../modules/footer.jsp" />
