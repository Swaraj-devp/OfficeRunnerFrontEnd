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
                    <div class="card-header">
                        <div class="card-title">Add Teacher</div>
                    </div>
                    <div class="card-body">
                        <form id="teacherForm" action="/teachers" method="post">
                            <div class="row">
                                <div class="col-xl-4 mb-3">
                                    <label for="name" class="form-label">Name:</label>
                                    <input type="text" class="form-control" id="name" name="name" placeholder="Enter Name" required>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="contact" class="form-label">Contact:</label>
                                    <input type="text" class="form-control" id="contact" name="contact" placeholder="Enter Contact" required>
                                </div>
                            
                           
                                <div class="col-xl-4 mb-3">
                                    <label for="email" class="form-label">Email:</label>
                                    <input type="email" class="form-control" id="email" name="email" placeholder="Enter Email" required>
                                </div>
                                 <div class="row">
                                <div class="col-xl-4 mb-3">
                                    <label for="gender" class="form-label">Gender:</label>
                                    <select class="form-control" id="gender" name="gender" required>
                                        <option value="">Select Gender</option>
                                        <option value="male">Male</option>
                                        <option value="female">Female</option>
                                    </select>
                                </div>
                            
                                <div class="col-xl-4 mb-3">
                                    <label for="address" class="form-label">Address:</label>
                                    <textarea class="form-control" id="address" name="address"  placeholder="Enter Address" required></textarea>
                                </div>
                         
                            <div class="col-xl-4 mt-5 ">
                                <input type="submit" class="btn btn-primary btn-sm" value="Add Teacher" />
                                 <button type="reset" class="btn btn-danger btn-sm" >cancel</button>
                            </div>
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
        $('#teacherForm').on('submit', function(event) {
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
                        text: 'Teacher added successfully!',
                    }).then(() => {
                    	 window.location.href = '/teachers/TeacherList';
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
