<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="../modules/header.jsp" />
<link href="https://stackpath.bootstrapcdn.com/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/css/bootstrap-select.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta2/dist/js/bootstrap-select.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<style type="text/css">
    .error {
        color: red;
        font-size: 0.875rem;
        margin-top: 0.25rem;
    }
  
    .form-label {
        font-size: 0.885rem;
        margin-bottom: -10px!important;
    }
</style>

<div class="main-content app-content">
    <div class="container-fluid my-2">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Add Student</div>
                    </div>
                    <div class="card-body">
                        <form id="studentForm" action="/students" method="post">
                            <h6 class="mb-2">Student Information</h6>
                            <hr>
                            <div class="row">
                                <div class="col-xl-4 mb-3">
                                    <label for="name" class="form-label">Name:</label>
                                    <input type="text" class="form-control" id="name" name="name" placeholder="Enter Name here" required>
                                    <span class="error" id="nameError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="contact" class="form-label">Contact</label>
                                    <div class="input-group">
                                        <div class="input-group-text">+91</div>
                                        <input type="text" class="form-control" name="contact" id="contact" placeholder="Enter contact here" required>
                                        <span class="error" id="contactError"></span>
                                    </div>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="email" class="form-label">Email:</label>
                                    <input type="email" class="form-control" id="email" name="email" placeholder="Enter email here" required>
                                    <span class="error" id="emailError"></span>
                                </div>
                                <div class="col-xl-3 mb-3">
                                    <label for="address" class="form-label">Address:</label>
                                    <textarea class="form-control" id="address" name="address" placeholder="Enter address here" rows="1" required></textarea>
                                    <span class="error" id="addressError"></span>
                                </div>
                                <div class="col-xl-3 mb-3">
                                    <label class="form-label">Gender</label>
                                    <div class="form-check">
                                        <input class="form-check-input" name="gender" type="radio" value="male" required>
                                        <label class="form-check-label"> Male </label>
                                    </div>
                                    <div class="form-check">
                                        <input class="form-check-input" name="gender" type="radio" value="female" required>
                                        <label class="form-check-label"> Female </label>
                                    </div>
                                    <span class="error" id="genderError"></span>
                                </div>
                                <div class="col-xl-3 mb-3">
                                    <label for="birth_date" class="form-label">Birth Date:</label>
                                    <input type="date" class="form-control" id="birth_date" name="birthDate" required>
                                    <span class="error" id="birthDateError"></span>
                                </div>
                                <div class="col-xl-3 mb-3">
                                    <label for="joining_date" class="form-label">Joining Date:</label>
                                    <input type="date" class="form-control" id="joining_date" name="joiningDate" required>
                                    <span class="error" id="joiningDateError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="qualification" class="form-label">Qualification:</label>
                                    <input type="text" class="form-control" id="qualification" name="qualification" placeholder="Enter qualification" required>
                                    <span class="error" id="qualificationError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="batchId" class="form-label">Batch:</label>
                                    <select class="selectpicker form-control" id="batchId" name="batch" multiple required>
                                        <c:forEach var="batch" items="${batches}">
                                            <option value="${batch.id}">${batch.name}</option>
                                        </c:forEach>
                                    </select>
                                    <span class="error" id="batchError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="courseDropdown" class="form-label">Course:</label>
                                    <select class="selectpicker form-control" id="courseDropdown" name="course" multiple required>
                                        <c:forEach var="course" items="${courses}">
                                            <option value="${course.id}">${course.name}</option>
                                        </c:forEach>
                                    </select>
                                    <span class="error" id="courseError"></span>
                                </div>
                            </div>

                            <hr>

                            <h6 class="mb-2">Payment Section</h6>
                            <hr>
                            <div class="row">
                                <div class="col-xl-4 mb-3">
                                    <label for="paymentDto_fees" class="form-label">Total Amount:</label>
                                    <input type="text" class="form-control" id="paymentDto_fees" name="fees" placeholder="Total Amount" required>
                                    <span class="error" id="feesError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="paymentDto_discount" class="form-label">Fee after discount:</label>
                                    <input type="text" class="form-control" id="paymentDto_discount" name="discount" placeholder="Enter discount" required>
                                    <span class="error" id="discountError"></span>
                                </div>
                                
                                <div class="col-xl-4 mb-3">
                                    <label for="paymentDto_online" class="form-label">Online payment:</label>
                                    <input type="text" class="form-control" id="paymentDto_online" name="onlinePayment" placeholder="Enter online amount" required>
                                    <span class="error" id="onlineFeesError"></span>
                                </div>
                                
                                <div class="col-xl-4 mb-3">
                                    <label for="paymentDto_cash" class="form-label">Cash payment:</label>
                                    <input type="text" class="form-control" id="paymentDto_cash" name="cashPayment" placeholder="Enter cash amount" required>
                                    <span class="error" id="cashFeesError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="paymentDto_paidFees" class="form-label">Paid fee:</label>
                                    <input type="text" class="form-control" id="paymentDto_paidFees" name="paidFees" placeholder="Enter paid amount" required>
                                    <span class="error" id="paidFeesError"></span>
                                </div>
                                
                                <div class="col-xl-4 mb-3">
                                    <label for="paymentDto_pendingFees" class="form-label">Remaining fee:</label>
                                    <input type="text" class="form-control" id="paymentDto_pendingFees" name="pendingFees" placeholder="Enter remaining amount" required>
                                    <span class="error" id="pendingFeesError"></span>
                                </div>
                                 <div class="col-xl-4 mb-3">
                                    <label for="paymentStatus" class="form-label">Payment Status:</label>
                                    <input type="text" class="form-control" id="paymentDto_status" name="paymentStatus" placeholder="Enter payment status amount" required>
                                                                    <span class="error" id="paymentStatusError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="paymentDate" class="form-label">Payment Date:</label>
                                    <input type="date" class="form-control" id="paymentDate" name="paymentDate" required>
                                    <span class="error" id="paymentDateError"></span>
                                </div>
                                <div class="col-xl-4 mb-3">
                                    <label for="dueDate" class="form-label">Due Date:</label>
                                    <input type="date" class="form-control" id="dueDate" name="DueDate" required>
                                    <span class="error" id="dueDateError"></span>
                                </div>
                               
                            </div>
                            <div class="d-flex justify-content-end">
                                <button type="submit" class="btn btn-primary btn-sm">Add Student</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
$(document).ready(function () {
    function calculatePayments() {
        const totalAmount = parseFloat($('#paymentDto_fees').val()) || 0; 
        const feeAfterDiscount = parseFloat($('#paymentDto_discount').val()) || 0;  
        const onlinePayment = parseFloat($('#paymentDto_online').val()) || 0;
        const cashPayment = parseFloat($('#paymentDto_cash').val()) || 0;

        const discountAmount = totalAmount - feeAfterDiscount;
        
        const paidFees = onlinePayment + cashPayment;

        const remainingFees = feeAfterDiscount - paidFees;
        
        $('#paymentDto_paidFees').val(paidFees.toFixed(2));  
        $('#paymentDto_pendingFees').val(remainingFees.toFixed(2)); 
        
        if (remainingFees <= 0) {
            $('#paymentDto_status').val('Completed'); 
        } else {
            $('#paymentDto_status').val('Pending'); 
        }
    }

    $('#paymentDto_fees, #paymentDto_discount, #paymentDto_online, #paymentDto_cash').on('input', calculatePayments);

    $('#studentForm').submit(function (e) {
        $('.error').text('');  
        let isValid = true;
        
        $('#studentForm input[required], #studentForm select[required]').each(function () {
            if (!$(this).val()) {
                isValid = false;
                const errorId = $(this).attr('name') + 'Error';
                $('#' + errorId).text('This field is required');
            }
        });

        const paidFees = parseFloat($('#paymentDto_paidFees').val()) || 0;
        const onlinePayment = parseFloat($('#paymentDto_online').val()) || 0;
        const cashPayment = parseFloat($('#paymentDto_cash').val()) || 0;

        if (paidFees !== (onlinePayment + cashPayment)) {
            isValid = false;
            $('#paidFeesError').text('Paid fees do not match the sum of online and cash payments.');
        }

        const remainingFees = parseFloat($('#paymentDto_pendingFees').val()) || 0;
        const feeAfterDiscount = parseFloat($('#paymentDto_discount').val()) || 0;

        if (remainingFees !== (feeAfterDiscount - paidFees)) {
            isValid = false;
            $('#pendingFeesError').text('Remaining fees calculation is incorrect.');
        }

       
        if (!isValid) {
            e.preventDefault();
            Swal.fire({
                icon: 'error',
                title: 'Validation Error',
                text: 'Please correct the payment details.',
                confirmButtonText: 'OK'
            });
        } else {
           
            Swal.fire({
                icon: 'success',
                title: 'Success',
                text: 'Payment details are valid. Submitting the form...',
                confirmButtonText: 'OK'
            }).then((result) => {
                if (result.isConfirmed) {
                    $('#studentForm').off('submit').submit()
                }
            });

            e.preventDefault(); 
        }
    });
});
</script>

<jsp:include page="../modules/footer.jsp" />
