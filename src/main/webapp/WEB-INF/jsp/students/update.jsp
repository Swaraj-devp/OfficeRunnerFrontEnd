<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="../modules/header.jsp" />
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!-- Include Bootstrap CSS -->
<link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
<!-- Include Select2 CSS -->
<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
<!-- Include SweetAlert CSS -->
<link href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" rel="stylesheet" />

<style type="text/css">
    *, ::after, ::before {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Roboto', 'Open Sans', sans-serif;
    }
    :root {
        --clr-bluish: #3c5077;
        --clr-bluish-2: #036099;
        --clr-white: #fff;
        --clr-light-gray: #333;
        --clr-green: #33d692;
    }
    .popup {
        height: 250px;
        width: 300px;
        background-color: white;
        color: black;
        border-radius: 8px;
        text-align: center;
        padding: 20px;
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%) scale(0.05);
        visibility: hidden;
        transition: 0.5s;
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
    }
    .error {
        color: red;
        font-size: 0.875rem;
        margin-top: 0.25rem;
    }
    .form-label {
        font-size: 0.885rem;
    }
    .form-control {
        margin-bottom: 1rem;
    }
    .card {
        margin-top: 2rem;
        padding: 1.5rem;
    }
</style>

</head>
<body>
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Update Student</div>
                    </div>
                    <div class="card-body">
                        <form action="/students/update" method="post" id="studentForm">
                            <div class="row">
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="name" class="form-label">Name:</label>
                                        <input type="hidden" class="form-control" id="id" name="id" value="${student.id}">
                                        <input type="text" class="form-control" id="name" name="name" value="${student.name}" placeholder="Enter Name">
                                        <span class="error" id="nameError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="contact" class="form-label">Contact:</label>
                                        <input type="number" class="form-control" id="contact" name="contact" value="${student.contact}" placeholder="Enter Contact">
                                        <span class="error" id="contactError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="email" class="form-label">Email:</label>
                                        <input type="email" class="form-control" id="email" name="email" value="${student.email}" placeholder="Enter Email">
                                        <span class="error" id="emailError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="address" class="form-label">Address:</label>
                                        <input type="text" class="form-control" id="address" name="address" value="${student.address}" placeholder="Enter Address">
                                        <span class="error" id="addressError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label class="form-label">Gender:</label>
                                        <div class="form-check">
                                            <input type="radio" id="male" name="gender" value="male" ${student.gender == 'male' ? 'checked' : ''}>
                                            <label for="male">Male</label>
                                        </div>
                                        <div class="form-check">
                                            <input type="radio" id="female" name="gender" value="female" ${student.gender == 'female' ? 'checked' : ''}>
                                            <label for="female">Female</label>
                                        </div>
                                        <span class="error" id="genderError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="birth_date" class="form-label">Birth Date:</label>
                                        <input type="date" class="form-control" id="birth_date" name="birthDate" value="${student.birthDate}">
                                        <span class="error" id="birthDateError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="joining_date" class="form-label">Joining Date:</label>
                                        <input type="date" class="form-control" id="joining_date" name="joiningDate" value="${student.joiningDate}">
                                        <span class="error" id="joiningDateError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="qualification" class="form-label">Qualification:</label>
                                        <input type="text" class="form-control" id="qualification" name="qualification" value="${student.qualification}" placeholder="Enter Qualification">
                                        <span class="error" id="qualificationError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="batch" class="form-label">Batch:</label>
                                        <%-- <select class="form-control select2" id="batch" name="batch" multiple>
                                            <option value="" disabled>Select Batch</option>
                                            <c:forEach var="batch" items="${batches}">
                                                <option value="${batch.id}" 
                                                    <c:if test="${fn:contains(student.batches, batch.id)}">selected</c:if>
                                                >${batch.name}</option>
                                            </c:forEach>
                                        </select> --%> <select class="form-control select2" name="batch" id="batch" multiple>
    <c:forEach var="batch" items="${batches}">
        <option value="${batch.id}"
            <c:forEach var="studentBatch" items="${student.batches}">
                <c:if test="${studentBatch.id == batch.id}">
                    selected
                </c:if>
            </c:forEach>
        >${batch.name}</option>
    </c:forEach>
</select>
                                        <span class="error" id="batchError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="course" class="form-label">Course:</label>
                                       <%--  <select class="form-control select2" id="course" name="course" multiple>
                                            <option value="" disabled>Select Course</option>
                                            <c:set var="selectedCourses" value="${fn:split(student.courses, ',')}" />
                                            <c:forEach var="course" items="${courses}">
                                                <option value="${course.id}" 
                                                    <c:if test="${fn:contains(selectedCourses, course.id)}">selected</c:if>
                                                >${course.name}</option>
                                            </c:forEach>
                                        </select> --%>
                                        <select class="form-control select2" name="course" id="course" multiple>
    <c:forEach var="course" items="${courses}">
        <option value="${course.id}"
            <c:forEach var="studentCourse" items="${student.courses}">
                <c:if test="${studentCourse.id == course.id}">
                    selected
                </c:if>
            </c:forEach>
        >${course.name}</option>
    </c:forEach>
</select>
                                        <span class="error" id="courseError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="status" class="form-label">Status:</label>
                                        <input type="text" class="form-control" id="status" name="status" value="${student.status}" placeholder="Enter Status">
                                        <span class="error" id="statusError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-12">
                                    <button class="btn btn-primary" type="submit">Submit</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Include jQuery -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<!-- Include Bootstrap JS -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>
<!-- Include Select2 JS -->
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
<!-- Include SweetAlert JS -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
    $(document).ready(function() {
        // Initialize Select2
        $('.select2').select2({
            placeholder: "Select an option",
            allowClear: true
        });

        const form = document.querySelector('#studentForm');

        form.addEventListener('submit', (event) => {
            event.preventDefault();
            let isValid = true;

            // Your existing validation logic
            if (!$('#name').val()) {
                $('#nameError').text('Name is required.');
                isValid = false;
            } else {
                $('#nameError').text('');
            }

            if (!$('#contact').val()) {
                $('#contactError').text('Contact is required.');
                isValid = false;
            } else {
                $('#contactError').text('');
            }

            if (!$('#email').val()) {
                $('#emailError').text('Email is required.');
                isValid = false;
            } else {
                $('#emailError').text('');
            }

            if (!$('#address').val()) {
                $('#addressError').text('Address is required.');
                isValid = false;
            } else {
                $('#addressError').text('');
            }

            if (!$('#birth_date').val()) {
                $('#birthDateError').text('Birth Date is required.');
                isValid = false;
            } else {
                $('#birthDateError').text('');
            }

            if (!$('#joining_date').val()) {
                $('#joiningDateError').text('Joining Date is required.');
                isValid = false;
            } else {
                $('#joiningDateError').text('');
            }

            if (!$('#qualification').val()) {
                $('#qualificationError').text('Qualification is required.');
                isValid = false;
            } else {
                $('#qualificationError').text('');
            }

            if ($('#batch').val().length === 0) {
                $('#batchError').text('Batch is required.');
                isValid = false;
            } else {
                $('#batchError').text('');
            }

            if ($('#course').val().length === 0) {
                $('#courseError').text('Course is required.');
                isValid = false;
            } else {
                $('#courseError').text('');
            }

            if (isValid) {
                const formData = new FormData(form);
                fetch(form.action, {
                    method: 'POST',
                    body: formData,
                })
                .then(response => {
                    if (response.ok) {
                        Swal.fire({
                            title: 'Success!',
                            text: 'Student updated successfully.',
                            icon: 'success',
                            confirmButtonText: 'OK'
                        }).then(() => {
                            window.location.href = '/students/all-student-form';
                        });
                    } else {
                        return response.text().then(text => { throw new Error(text); });
                    }
                })
                .catch(error => {
                    Swal.fire({
                        title: 'Error!',
                        text: 'Submission failed: ' + error.message,
                        icon: 'error',
                        confirmButtonText: 'OK'
                    });
                });
            }
        });
    });
</script>
<jsp:include page="../modules/footer.jsp" />
