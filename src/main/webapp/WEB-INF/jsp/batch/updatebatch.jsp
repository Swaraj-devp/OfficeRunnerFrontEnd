<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<!-- Include Bootstrap & Select2 CSS -->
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

    .select2-container--default .select2-selection--multiple .select2-selection__choice__remove {
        color: white;
    }

    body {
        background-color: rgba(242, 246, 249, 1) !important;
    }
</style>

<div class="main-content app-content">
    <div class="container my-5">
        <div class="row">
            <div class="col-md-12 mx-auto">
                <div class="card">
                    <div class="card-header">
                        <h4>Update Batch</h4>
                    </div>
                    <div class="card-body">
                        <form id="updateForm" action="/batches/update-batch" method="post">
                            <div class="row mb-3">
                                <div class="col-xl-6">
                                    <label for="name" class="form-label">Batch Name</label>
                                    <input type="hidden" id="id" name="id" value="${batch.id}">
                                    <input type="text" class="form-control" id="name" name="name" value="${batch.name}" placeholder="Enter Batch Name">
                                </div>
                                <div class="col-xl-6">
                                    <label for="duration" class="form-label">Duration</label>
                                    <input type="text" class="form-control" id="duration" name="duration" value="${batch.duration}" placeholder="Enter Duration">
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-xl-6">
                                    <label for="startDate" class="form-label">Start Date</label>
                                    <input type="date" class="form-control" id="startDate" name="startDate" value="${batch.startDate}">
                                </div>
                                <div class="col-xl-6">
                                    <label for="subjects" class="form-label">Subjects</label>
                                    <select class="form-control select2" name="subject" id="subjects" multiple>
                                        <c:forEach var="sub" items="${subjects}">
                                            <option value="${sub.id}"
                                                <c:forEach var="batchSubject" items="${batch.subjects}">
                                                    <c:if test="${batchSubject.id == sub.id}">
                                                        selected
                                                    </c:if>
                                                </c:forEach>
                                            >${sub.name}</option>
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

<!-- SweetAlert and Select2 -->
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

    // Form submission with SweetAlert confirmation
    $('#updateForm').on('submit', async function(event) {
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

        Swal.fire({
            title: 'Are you sure?',
            text: "Do you want to update this batch?",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Yes, update it!'
        }).then((result) => {
            if (result.isConfirmed) {
                const formData = new FormData(document.getElementById('updateForm'));

                fetch($('#updateForm').attr('action'), {
                    method: $('#updateForm').attr('method'),
                    body: formData
                })
                .then(response => {
                    if (response.ok) {
                        Swal.fire({
                            icon: 'success',
                            title: 'Success',
                            text: 'Batch updated successfully!'
                        }).then(() => {
                            window.location.href = '/batches/all-batch';
                        });
                    } else {
                        throw new Error('Update failed');
                    }
                })
                .catch(error => {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Something went wrong. Please try again!',
                    });
                });
            }
        });
    });

    // Cancel button event
    $('#cancelButton').on('click', function() {
        window.location.href = '/dashboard';
    });
});
</script>

<jsp:include page="../modules/footer.jsp" />
