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
            <div class="col-md-12 mx-auto">
                <div class="card">
                    <div class="card-header">
                        <h4>Add Batch</h4>
                    </div>
					                    <div class="card-body">
					    <form id="batchForm" action="/batches" method="post">
					        <div class="row mb-3">
					            <div class="col-xl-6">
					                <label for="name" class="form-label">Batch Name</label>
					                <input type="text" class="form-control" id="name" name="name" placeholder="Enter Batch Name">
					            </div>
					            <div class="col-xl-6">
					                <label for="duration" class="form-label">Duration</label>
					                <input type="text" class="form-control" id="duration" name="duration" placeholder="Enter Duration">
					            </div>
					        </div>
					        
					        <div class="row mb-3">
					            <div class="col-xl-6">
					                <label for="startDate" class="form-label">Start Date</label>
					                <input type="date" class="form-control" id="startDate" name="startDate">
					            </div>
					            <div class="col-xl-6">
					                <label for="subjects" class="form-label">Subjects</label>
					                <select class="form-control select2" name="subject" id="subjects" multiple>
					                    <c:forEach var="sub" items="${subjects}">
					                        <option value="${sub.id}">${sub.name}</option>
					                    </c:forEach>
					                </select>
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

<!-- SweetAlert -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/js/select2.min.js"></script>

<script>
$(document).ready(function() {
    // Initialize select2 for multi-select
    $('#subjects').select2({
        placeholder: 'Select Subjects',
        allowClear: true
    });

    // Form submission
    $('#batchForm').on('submit', async function(event) {
        event.preventDefault();

        // Simple validation to check if fields are filled
        if ($('#name').val().trim() === '' || $('#subjects').val().length === 0 || $('#duration').val().trim() === '' || $('#startDate').val().trim() === '') {
            Swal.fire({
                icon: 'error',
                title: 'Oops!',
                text: 'Please fill out all fields!',
            });
            return;
        }

        const formData = new FormData(this);

        try {
            const response = await fetch($(this).attr('action'), {
                method: $(this).attr('method'),
                body: formData
            });

            if (response.ok) {
                Swal.fire({
                    icon: 'success',
                    title: 'Success',
                    text: 'Batch added successfully!',
                }).then(() => {
                	 window.location.href = '/batches/all-batch'; 
                });
            } else {
                throw new Error('Failed to add batch');
            }
        } catch (error) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'Something went wrong. Please try again!',
            });
        }
    });

    // Cancel button event
    $('#cancelButton').on('click', function() {
        window.location.href = '/dashboard';
    });
});
</script>

<jsp:include page="../modules/footer.jsp" />
