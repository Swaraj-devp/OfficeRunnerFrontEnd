<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<!-- Include Bootstrap and SweetAlert CSS/JS -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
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
                    <div class="card-header justify-content-between">
                        <div class="card-title">Update Teacher</div>
                    </div>
                    <div class="card-body">
                        <form action="/teachers/updateTeacher" method="post" id="updateForm">
                            <div class="row">
                                <!-- Name field -->
                                <div class="col-xl-4 mb-3">
                                    <label for="name" class="form-label">Name:</label>
                                    <input type="hidden" class="form-control" id="id" name="id" value="${teacher.id}">
                                    <input type="text" class="form-control" id="name" name="name" value="${teacher.name}" placeholder="Enter Name here" required>
                                </div>
                                <!-- Contact field -->
                                <div class="col-xl-4 mb-3">
                                    <label for="contact" class="form-label">Contact:</label>
                                    <input type="text" class="form-control" id="contact" name="contact" value="${teacher.contact}" placeholder="Enter contact here" required>
                                </div>
                                <!-- Email field -->
                                <div class="col-xl-4 mb-3">
                                    <label for="email" class="form-label">Email:</label>
                                    <input type="email" class="form-control" id="email" name="email" value="${teacher.email}" placeholder="Enter email here" required>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="address" class="form-label">Address:</label>
                                    <textarea class="form-control" id="address" name="address" placeholder="Enter address" required>${teacher.address}</textarea>
                                </div>
                                <!-- Gender field -->
                                <div class="col-xl-4 mt-4">
									    <div class="row">
									        <label class="form-label mb-1">Gender</label>
									        <div class="col-xl-4">
									            <div class="form-check">
									                <input class="form-check-input" name="gender" type="radio" value="male" 
									                    <c:if test="${teacher.gender == 'male'}">checked</c:if> />
									                <label class="form-check-label">Male</label>
									            </div>
									        </div>
									        <div class="col-xl-4">
									            <div class="form-check">
									                <input class="form-check-input" name="gender" type="radio" value="female" 
									                    <c:if test="${teacher.gender == 'female'}">checked</c:if> />
									                <label class="form-check-label">Female</label>
									            </div>
									        </div>
									        <span class="error" id="genderError"></span>
									    </div>
									</div>
                                <!-- Address field -->
                                
                                <div class="col-xl-12">
                                    <button class="btn btn-primary" type="submit">Submit</button>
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
        $('#updateForm').on('submit', function(event) {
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
                        text: 'Teacher updated successfully!',
                    }).then(() => {
                        window.location.href = '/teachers/TeacherList'; // Redirect after success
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
