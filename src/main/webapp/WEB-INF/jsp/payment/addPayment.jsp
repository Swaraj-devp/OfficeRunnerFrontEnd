<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<style type="text/css">
    *, ::after, ::before {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Roboto', 'Open Sans', sans-serif;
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

    .popup p {
        margin-top: 20px;
        font-size: 20px;
    }

    .popup h2 {
        margin-top: 10px;
        font-size: 40px;
        color: red;
    }

    .popup button {
        width: 100%;
        margin-top: 30px;
        padding: 5px 0;
        background: #053a88;
        color: white;
        border: 0;
        outline: none;
        border-radius: 8px;
        cursor: pointer;
        box-shadow: 0 5px 3px rgba(0, 0, 0, 0.2);
    }

    .popup-open {
        visibility: visible;
        transform: translate(-50%, -50%) scale(1);
    }
</style>

<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Payment</div>
                    </div>
                    <div class="card-body">

                        <form action="/payment/history" method="post" id="paymentForm">
                            <div class="row">
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Name:</label>
                                        <input type="text" class="form-control" id="studentName" name="studentName"
                                               value="${student.name}" readonly="readonly">
                                        <input type="hidden" class="form-control" id="studentId" name="studentId"
                                               value="${student.id}">
                                    </div>
                                </div>

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Fees:</label>
                                        <input type="number" class="form-control" id="fees" name="fees"
                                               value="${student.fees}" readonly="readonly">
                                    </div>
                                
                                </div>
                                   <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Discount:</label>
                                        <input type="number" class="form-control" id="discount" name="discount"
                                               value="${student.discount}" readonly="readonly">
                                    </div>
                                </div>
                                

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Online Payment:</label>
                                        <input type="number" class="form-control" id="onlinePayment" name="onlinePayment"
                                               placeholder="Enter online payment" value="${student.onlinePayment}" readonly>
                                    </div>
                                </div>

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Cash Payment:</label>
                                        <input type="number" class="form-control" id="cashPayment" name="cashPayment"
                                               placeholder="Enter cash payment" value="${student.cashPayment}" readonly>
                                    </div>
                                </div>

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Paid Amount:</label>
                                        <input type="text" class="form-control" id="paidFees" name="paidFees"
                                               value="${student.paidFees}" readonly="readonly">
                                    </div>
                                </div>

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Remaining Amount:</label>
                                        <input type="number" class="form-control" id="pendingFees" name="pendingFees"
                                               value="${student.pendingFees}" readonly="readonly">
                                    </div>
                                </div>

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Payment Status:</label>
                                        <select class="form-control" id="paymentStatus" name="paymentStatus">
                                            <option value="Pending" <c:if test="${student.pendingFees > 0}">selected</c:if>>Pending</option>
                                            <option value="Completed" <c:if test="${student.pendingFees == 0}">selected</c:if>>Completed</option>
                                        </select>
                                    </div>
                                </div>

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Payment Date:</label>
                                        <input type="date" class="form-control" id="paymentDate" name="paymentDate"
                                               value="${student.paymentDate}" readonly>
                                    </div>
                                </div>

                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="form-text" class="form-label">Due Date:</label>
                                        <input type="date" class="form-control" id="dueDate" name="dueDate"
                                               value="${student.dueDate}" readonly>
                                    </div>
                                </div>

                                <div class="col-xl-2">
                                    <button class="btn btn-primary" id="editPaymentBtn" type="button">Make Payment</button>
                                </div>

                                <div class="col-xl-2 ">
                               
                                  <button class="btn btn-success" id="submitPaymentBtn" type="submit" style="display: none;"> Submit Payment</button>
                                </div>
                            </div>
                        </form>

                        <div class="popup success-popup">
                            <h2 style="color: green;">Thanks</h2>
                            <p>Payment added successfully!</p>
                            <button type="button">OK</button>
                        </div>

                        <div class="popup error-popup">
                            <h2>Oops!</h2>
                            <p>Something went wrong!</p>
                            <button type="button">OK</button>
                        </div>
                    </div>
                    <div class="card-footer d-none border-top-0"></div>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
    document.addEventListener('DOMContentLoaded', () => {
        const onlinePaymentInput = document.getElementById('onlinePayment');
        const cashPaymentInput = document.getElementById('cashPayment');
        const paymentDateInput = document.getElementById('paymentDate');
        const dueDateInput = document.getElementById('dueDate');
        const editPaymentBtn = document.getElementById('editPaymentBtn');
        const submitPaymentBtn = document.getElementById('submitPaymentBtn');
        const paymentStatusSelect = document.getElementById('paymentStatus');
        const feesInput = document.getElementById('fees');
        const discountInput = document.getElementById('discount'); 
        const paidFeesInput = document.getElementById('paidFees');  
        const pendingFeesInput = document.getElementById('pendingFees');  

        const initialPaidFees = parseFloat(paidFeesInput.value) || 0;

      
        function checkPaymentStatus() {
            if (paymentStatusSelect.value === 'Completed') {
                dueDateInput.setAttribute('readonly', true);
                dueDateInput.style.pointerEvents = 'none';
            } else {
                dueDateInput.removeAttribute('readonly');
                dueDateInput.style.pointerEvents = 'auto';
            }
        }

      
        editPaymentBtn.addEventListener('click', () => {
            onlinePaymentInput.removeAttribute('readonly');
            cashPaymentInput.removeAttribute('readonly');
            paymentDateInput.removeAttribute('readonly');
            
            onlinePaymentInput.value = 0;
            cashPaymentInput.value = 0;

            submitPaymentBtn.style.display = 'inline-block'; 
            dueDateInput.removeAttribute('readonly');
            dueDateInput.style.pointerEvents = 'auto';
        });
        
        
        function calculatePayments() {
            const newOnlinePayment = parseFloat(onlinePaymentInput.value) || 0;
            const newCashPayment = parseFloat(cashPaymentInput.value) || 0;
            
           
            const totalPaid = initialPaidFees + newOnlinePayment + newCashPayment;
            paidFeesInput.value = totalPaid.toFixed(2);

            const totalFees = parseFloat(feesInput.value) || 0; 
            const discountAfterFee = totalFees - (parseFloat(discountInput.value) || 0); // Apply discount

           
            const remainingAmount = discountAfterFee - totalPaid;
            pendingFeesInput.value = remainingAmount >= 0 ? remainingAmount.toFixed(2) : 0;
            
           
            paymentStatusSelect.value = remainingAmount > 0 ? 'Pending' : 'Completed';

            checkPaymentStatus();
        }

        function checkRemainingAmount(remainingAmount) {
            if (remainingAmount < 0) {
                alert("Remaining amount can't be less than 0. Please adjust your payments.");
            }
        }
        
        onlinePaymentInput.addEventListener('input', calculatePayments);
        cashPaymentInput.addEventListener('input', calculatePayments);
        
        checkPaymentStatus(); 
    });
    
    
   
    
</script>
