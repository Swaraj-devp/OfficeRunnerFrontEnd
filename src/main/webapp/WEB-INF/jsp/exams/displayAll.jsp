<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<!-- Include DataTables CSS -->
<link rel="stylesheet"
	href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css" />

<jsp:include page="../modules/header.jsp" />
<div class="container-fluid mt-2">
	<div class="row">
		<div class="col-md-2">
			<!-- Sidebar code can go here -->
		</div>
		<div class="col-md-10 ">
			<div class="card">
				<div class="card-header">
					<h5 class="mb-0">Exam List</h5>
					<!-- Card header -->
				</div>
				<div class="card-body">
					<table id="ExamTable" class="table table-bordered table-striped">
						<thead class="thead-light">
							<tr>
								<th>Exam ID</th>
								<th>Exam Name</th>
								<th>Subject</th>
								<th>Update</th>
								<th>Questions</th>
							</tr>
						</thead>
						<tbody>
			<c:forEach var="exam" items="${exams}">
				<tr>
					<td>${exam.examId}</td>
					<td>${exam.examName}</td>
					<td>${exam.subject}</td>
					<td><a
						href="<c:url value='/exams/update-exam-form/${exam.examId}' />">
							<i class="fas fa-edit"></i>
					</a> <a href="<c:url value='/exams/delete/${exam.examId}' />"> <i
							class="fas fa-trash" style="color: red"></i>
					</a></td>
					<td><a
						href="<c:url value='/questions/examId/${exam.examId}' />">Get
							questions</a></td>
				</tr>
			</c:forEach>
		</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>
</div>



<!-- <!-- Include jQuery and DataTables JS -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script
	src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script>
	$(document).ready(function() {
		$('#ExamTable').DataTable({
			"paging" : true,
			"lengthChange" : true,
			"searching" : true,
			"ordering" : true,
			"info" : true,
			"autoWidth" : false,
			"pageLength" : 10,
			"order" : [ [ 2, "desc" ] ]
		});
	});
</script> 















<jsp:include page="../modules/footer.jsp" />
