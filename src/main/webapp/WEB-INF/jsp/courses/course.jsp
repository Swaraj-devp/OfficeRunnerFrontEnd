<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<!-- Include Bootstrap and SweetAlert CSS/JS -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<link href="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/css/select2.min.css" rel="stylesheet" />
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/js/select2.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@10"></script>
<style>
  body {
	background-color: rgba(242, 246, 249, 1) !important;
	}
</style>
<!-- Start::app-content -->
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header">
                        <div class="card-title">Course</div>
                    </div>
                    <div class="card-body">
                        <form id="courseForm" action="/courses" method="post">
                            <div class="row">
                                <div class="col-xl-6 mb-3">
                                    <label for="name" class="form-label">Name:</label>
                                    <input type="text" class="form-control" id="name" name="name" placeholder="Enter Name" required>
                                </div>
                                <div class="col-xl-6 mb-3">
                                    <label for="subject" class="form-label">Subject:</label>
                                    <select class="form-control select2" id="subject" name="subjects" multiple required>
                                        <c:forEach var="sub" items="${subjects}">
                                            <option value="${sub.id}">${sub.name}</option>
                                        </c:forEach>
                                    </select>
                                     </div>
                            </div>
                            <div class="row">
                                <div class="col-xl-4 mb-3">
                                    <label for="fees" class="form-label">Fees:</label>
                                    <input type="text" class="form-control" id="fees" name="fees" placeholder="Enter fees" required>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="teacher" class="form-label">Teacher:</label>
                                    <select class="form-control select2" id="teacher" name="teacher" multiple required>
                                        <c:forEach var="te" items="${teacher}">
                                            <option value="${te.id}">${te.name}</option>
                                        </c:forEach>
                                    </select>
                                     </div>
                            
                                <div class="col-xl-4 mb-3">
                                    <label for="duration" class="form-label">Duration:</label>
                                    <input type="text" class="form-control" id="duration" name="duration" placeholder="Enter duration" required>
                                </div>
                            </div>
                            <div class="col-xl-12">
                                <input type="submit" class="btn btn-primary btn-sm" value="Add Course" />
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    $(document).ready(function() {
        // Initialize Select2
        $('.select2').select2({
            placeholder: "Select an option",
            allowClear: true
        });

        $('#courseForm').on('submit', function(event) {
            event.preventDefault();
            const formData = $(this).serialize();

            $.ajax({
                type: 'POST',
                url: $(this).attr('action'),
                data: formData,
                success: function(response) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Thanks!',
                        text: 'Course added successfully!',
                    }).then(() => {
                        // Redirect to the course list after success
                        window.location.href = '/courses/all-course-form'; // Adjust the URL as needed
                    });
                },
                error: function() {
                    Swal.fire({
                        icon: 'error',
                        title: 'Oops!',
                        text: 'Something went wrong!',
                    });
                }
            });
        });
    });
</script>


<jsp:include page="../modules/footer.jsp" />
