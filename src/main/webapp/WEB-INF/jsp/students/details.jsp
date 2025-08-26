<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/6.2.0/mdb.min.css"
	rel="stylesheet" />
<script
	src="https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/6.2.0/mdb.min.js"></script>

<style type="text/css">
/
Existing styles /
*, ::after, ::before {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Roboto', 'Open Sans', sans-serif;
}

:root { -
	-clr-bluish: #3c5077; -
	-clr-bluish-2: #036099; -
	-clr-white: #fff; -
	-clr-light-gray: #333; -
	-clr-green: #33d692;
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

.popup .material-symbols-outlined {
	font-size: 4rem;
	border: 2px solid black;
	border-radius: 3rem;
	background-color: #036099;
	color: white;
	box-shadow: 0 10px 3px rgba(0, 0, 0, 0.2);
	margin-top: -20%;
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

.error {
	color: red;
	font-size: 12px;
	margin-top: 5px;
	display: block;
}

.table-fixed {
	table-layout: fixed;
	width: 100%;
}

.batch-column {
	width: 20%;
	

}

.topic-column {
	width: 15%; / Set the width for the topic columns / overflow : hidden;
	text-overflow: ellipsis;
	white-space: nowrap;
	
}
</style>

<!-- Start::app-content -->
<div class="main-content app-content">
	<div class="container-fluid my-5">
		<!-- Start:: row-1 -->
		<div class="container-fluid my-5">
			<div class="row">
				<div class="col-xl-12">
					<div class="card custom-card">
						<div class="card-header justify-content-between">
							<div class="card-title">Student Details</div>
						</div>
						<div class="card-body">
							<div class="row">
								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Name:</label> <span>${student.name}</span>
									</div>
								</div>
								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Contact:</label> <span>+91
											${student.contact}</span>
									</div>
								</div>
								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Email:</label> <span>${student.email}</span>
									</div>
								</div>
								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Address:</label> <span>${student.address}</span>
									</div>
								</div>
								<div class="col-xl-6 mb-3">
									<div class="row">
										<div class="col-xl-4">
											<label class="form-label mb-1">Gender:</label> <span>${student.gender}</span>
										</div>
									</div>
								</div>
								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Birth Date:</label> <span>${student.birthDate}</span>
									</div>
								</div>
								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Joining Date:</label> <span>${student.joiningDate}</span>
									</div>
								</div>
								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Qualification:</label> <span>${student.qualification}</span>
									</div>
								</div>

								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Batch:</label> <span> <c:forEach
												var="batch" items="${student.batches}">
                                                ${batch.name} <br />
											</c:forEach>
										</span>
									</div>
								</div>

								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Course:</label> <span> <c:forEach
												var="course" items="${student.courses}">
                                                ${course.name}</br>
											</c:forEach>
										</span>
									</div>
								</div>

								<div class="col-xl-6">
									<div class="mb-3">
										<label class="form-label">Status:</label> <span>${student.status}</span>
									</div>
								</div>

								<!-- Payment Details Section -->
								<div class="col-xl-12">
									<div class="card custom-card">
										<div class="card-header justify-content-between">
											<div class="card-title">Payment Details</div>
										</div>
										<div class="card-body">
											<div class="row">
												<div class="col-xl-3">
													<div class="mb-3">
														<label class="form-label">Fee:</label> <span>${student.fees}</span>
													</div>
												</div>
												<div class="col-xl-3">
													<div class="mb-3">
														<label class="form-label">Paid Fee:</label> <span>${student.paidFees}</span>
													</div>
												</div>
												<div class="col-xl-3">
													<div class="mb-3">
														<label class="form-label">Payment Status:</label> <span>${student.paymentStatus}</span>
													</div>
												</div>
												<div class="col-xl-3">
													<div class="mb-3">
														<label class="form-label">Pending Fee:</label> <span>${student.pendingFees}</span>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>



				<script type="module">
                                       import { Tab, initMDB } from "mdb-ui-kit"; // MDBootstrap UI Kit
                                       initMDB({ Tab });
                                      </script>

				<ul class="nav nav-tabs mb-3" id="ex1" role="tablist">
					<li class="nav-item" role="presentation"><a
						data-mdb-toggle="tab" class="nav-link active" id="ex1-tab-1"
						href="#ex1-tabs-1" role="tab" aria-controls="ex1-tabs-1"
						aria-selected="true">Attendance</a></li>
					<li class="nav-item" role="presentation"><a
						data-mdb-toggle="tab" class="nav-link" id="ex1-tab-2"
						href="#ex1-tabs-2" role="tab" aria-controls="ex1-tabs-2"
						aria-selected="false">Assignment</a></li>
					<li class="nav-item" role="presentation"><a
						data-mdb-toggle="tab" class="nav-link" id="ex1-tab-3"
						href="#ex1-tabs-3" role="tab" aria-controls="ex1-tabs-3"
						aria-selected="false">Mock</a></li>
			<li class="nav-item" role="presentation">
        <a data-mdb-toggle="tab" class="nav-link" id="ex1-tab-4" href="#ex1-tabs-4" role="tab" aria-controls="ex1-tabs-4" aria-selected="true">Payment History</a>
    </li>
    
</ul>	


         	<!-- Attendance tab content -->
				<div class="tab-pane fade show active mb-0" id="ex1-tabs-1"
					role="tabpanel" aria-labelledby="ex1-tab-1" >
					<c:forEach var="batch" items="${student.batches}">
						<%-- <h4>Batch: ${batch.name}</h4> --%>

						<table class="table">
							<thead>
								<tr>
									<th class="batch-column">Batch</th>
									<th>Date</th>
									<c:forEach var="date" items="${attendanceHistoryDates}">
										<th>${date}</th>
									</c:forEach>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td class="batch-column">${batch.name}</td>
									<td>Attendance</td>
									<c:forEach var="date" items="${attendanceHistoryDates}">
										<td class="attendance-status" data-student-id="${student.id}"
											data-date="${date}" data-batch-id="${batch.id}"></td>
									</c:forEach>
								</tr>
							</tbody>
						</table>
					</c:forEach>
				</div>
					
				
				
				
	<div class="tab-pane fade" id="ex1-tabs-2" role="tabpanel"
					aria-labelledby="ex1-tab-2" style="margin-top: -5rem;">
					<c:forEach var="batch" items="${student.batches}">
						<table class="table table-bordered table-fixed">
							<thead>
								<tr>
									<th class="batch-column">Batch</th>
									<c:forEach var="topic" items="${topicIdToNameMap}">
										<c:set var="hasRemark" value="false" />
										<c:forEach var="status" items="${statusList}">
											<c:if
												test="${status.batchId == batch.id && status.topicId == topic.key && status.status != ''}">
												<c:set var="hasRemark" value="true" />
											</c:if>
										</c:forEach>
										<c:if test="${hasRemark}">
											<th class="topic-column">${topic.value}</th>
										</c:if>
									</c:forEach>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td class="batch-column">${batch.name}</td>
									<!-- Use batch name in the first column -->
									<c:forEach var="topic" items="${topicIdToNameMap}">
										<c:set var="assignmentStatus" value="" />
										<c:forEach var="status" items="${statusList}">
											<c:if
												test="${status.studentId == student.id && status.topicId == topic.key && status.batchId == batch.id}">
												<c:set var="assignmentStatus" value="${status.status}" />
											</c:if>
										</c:forEach>
										<c:if test="${!assignmentStatus.isEmpty()}">
											<td class="topic-column">${assignmentStatus.trim()}</td>
										</c:if>
									</c:forEach>
								</tr>
							</tbody>
						</table>
					</c:forEach>
				</div>
                    <div class="tab-pane fade" id="ex1-tabs-3" role="tabpanel"
					aria-labelledby="ex1-tab-3">Assignment data content</div>
										
						
				
						
						       <!-- payment history -->
				 <div class="tab-pane fade" id="ex1-tabs-4" role="tabpanel" aria-labelledby="ex1-tab-4" style="margin-top: -7rem;">
    <div class="table-responsive">
        <table id="paymentHistoryTable" class="table table-bordered table-striped">
            <thead class="thead-light">
                <tr>
                    <th>Student ID</th>
                    <th>Fees</th>
                    <th>Discount</th>
                    <th>Paid Fees</th>
                    <th>Pending Fees</th>
                    <th>Payment Status</th>
                    <th>Online Payment</th>
                    <th>Cash Payment</th>
                    <th>Payment Date</th>
                    <th>Due Date</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="payment" items="${paymentHistory}">
                    <tr>
                        <td>${payment.studentId}</td>
                        <td>${payment.fees}</td>
                        <td>${payment.discount}</td>
                        <td>${payment.paidFees}</td>
                        <td>${payment.pendingFees}</td>
                        <td>${payment.paymentStatus}</td>
                        <td>${payment.onlinePayment}</td>
                        <td>${payment.cashPayment}</td>
                        <td>${payment.paymentDate}</td>
                        <td>${payment.dueDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div> 
						

			</div>
		</div>
	</div>
</div>

<script>
								document.addEventListener("DOMContentLoaded", function() {
									
								    var attendanceHistoryJson = '${attendanceHistoryJson}'; 
								    if (attendanceHistoryJson === '' || attendanceHistoryJson === 'null') {
								        console.error('Attendance data not defined or empty!');
								        return;
								    }
								
								    try {
								        const attendanceData = JSON.parse(attendanceHistoryJson);
								
								        document.querySelectorAll('.attendance-status').forEach(cell => {
								            const studentId = cell.getAttribute('data-student-id');
								            const date = cell.getAttribute('data-date');
								            const batchId = cell.getAttribute('data-batch-id');
								
								            if (attendanceData[batchId] && attendanceData[batchId][date]) {
								                const status = attendanceData[batchId][date];
								                cell.textContent = status === 'PRESENT' ? 'P' : status === 'ABSENT' ? 'A' : '-'; 
								            } else {
								                cell.textContent = '-'; 
								            }
								        });
								    } catch (error) {
								        console.error('Error parsing attendance data:', error);
								    }
								});
								
								
								
	</script>

 <script>
function togglepaymentHistoryTable() {
    const paymentHistoryTable = document.getElementById("payRow");
    if (paymentHistoryTable.style.display === "none" || paymentHistoryTable.style.display === "") {
        paymentHistoryTable.style.display = "block";
    } else {
        paymentHistoryTable.style.display = "none";
    }
}
</script>

<jsp:include page="../modules/footer.jsp" />
