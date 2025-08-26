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
                        <div class="card-title">Update Subject</div>
                    </div>
                    <div class="card-body">
                        <form action="/subjects/update-subject" method="Post" id="subjectForm"> 
                            <div class="row">
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="name" class="form-label">Name:</label>
                                       <input type="hidden" class="form-control" id="id" name="id" value="${subject.id}"> 
                                       
                                        <input type="text" class="form-control" id="name" name="name" value="${subject.name}" placeholder="Enter Name">
                                        <span class="error" id="nameError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="duration" class="form-label">Duration:</label>
                                        <input type="number" class="form-control" id="duration" name="duration" value="${subject.duration}" placeholder="Enter Duration">
                                        <span class="error" id="durationError"></span>
                                    </div>
                                </div>
                               </div>                          
                                <div class="col-xl-12">
                                    <button class="btn btn-primary" type="submit">Submit</button>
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

    const form = document.querySelector('#subjectForm');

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

        if (!$('#duration').val()) {
            $('#durationError').text('Duration is required.');
            isValid = false;
        } else {
            $('#durationError').text('');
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
                        text: 'Subject updated successfully.',
                        icon: 'success',
                        confirmButtonText: 'OK'
                    }).then(() => {
                        window.location.href = '/subjects/all-subject-form';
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
