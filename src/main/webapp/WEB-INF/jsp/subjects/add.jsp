<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<!-- Include Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/css/select2.min.css" rel="stylesheet" />

<style>
    .select2-container .select2-selection--multiple {
        height: auto !important;
    }

    .select2-container--default .select2-selection--multiple .select2-selection__choice {
        background-color: #036099;
        color: white;
        border: 1px solid #036099;
    }
  body {
	background-color: rgba(242, 246, 249, 1) !important;
	}
    .select2-container--default .select2-selection--multiple .select2-selection__choice__remove {
        color: white;
    }
</style>
<div class="main-content app-content">
    <div class="container my-5">
        <div class="row">
            <div class="col-md-6 mx-auto">
                <div class="card">
                    <div class="card-header">
                        <h4>Add Subject</h4>
                    </div>
					                    <div class="card-body">
					    <form id="subjectForm" action="/subjects" method="post">
					        <div class="row mb-3">           
					            <div class="col-xl-12">
					                <label for="duration" class="form-label">Duration</label>
					                <input type="text" class="form-control" id="duration" name="duration" placeholder="Enter Duration">
					            </div>
					             <div class="col-xl-12">
					                <label for="name" class="form-label">Subject Name</label>
					                <input type="text" class="form-control" id="name" name="name" placeholder="Enter Subject Name">
					            </div>
					        </div>
					      
					
					        <button type="submit" class="btn btn-primary btn-sm">Submit</button>
					        <button type="button" class="btn btn-danger btn-sm" id="cancelButton">Cancel</button>
					    </form>
					</div>

                </div>
            </div>
        </div>
    </div>
</div>

</html>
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
                        text: 'Subject added successfully.',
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