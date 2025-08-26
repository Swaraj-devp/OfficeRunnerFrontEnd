<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">

<!-- Include DataTables CSS -->
<link rel="stylesheet"
	href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
body {
	background-color: rgba(242, 246, 249, 1) !important;
}
</style>
<jsp:include page="../modules/header.jsp" />
<div class="container-fluid">
	<div class="row">
		<div class="col-md-2"></div>
		<div class="col-md-10">
			<div class="card mt-2">
				<div class="card-header">
					<h5 class="mb-0">Batch List</h5>
				</div>
				<div class="card-body" style="max-height: 400px; overflow-y: auto;">
					<div style="overflow-x: auto;">
						<table id="batchTable" class="table table-bordered table-striped">
							<thead class="thead-light">
								<tr>
									<th>Name</th>
									<th>Subject</th>
									<th>Duration</th>
									<th>Start Date</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="batch" items="${batchlist}">
									<tr>
										<td><a href="/batches/batchprofile/id/${batch.id}"> <c:choose>
													<c:when test="${not empty batch.name}">
                                                        ${batch.name}
                                                    </c:when>
													<c:otherwise>
                                                        N/A
                                                    </c:otherwise>
												</c:choose>
										</a></td>
										<td><c:choose>
												<c:when test="${not empty batch.subjects}">
													<c:forEach items="${batch.subjects}" var="subject">
                                                        ${subject.name} <br />
													</c:forEach>
												</c:when>
												<c:otherwise>
                                                    N/A
                                                </c:otherwise>
											</c:choose></td>
										<td><c:choose>
												<c:when test="${not empty batch.duration}">
                                                    ${batch.duration}
                                                </c:when>
												<c:otherwise>
                                                    N/A
                                                </c:otherwise>
											</c:choose></td>
										<td><c:choose>
												<c:when test="${not empty batch.startDate}">
                                                    ${batch.startDate}
                                                </c:when>
												<c:otherwise>
                                                    N/A
                                                </c:otherwise>
											</c:choose></td>
										<td><a
											href="${pageContext.request.contextPath}/batches/update-batch-form/${batch.id}">
												<i class="fas fa-edit"></i>
										</a> <a
											href="${pageContext.request.contextPath}/batches/student-batch-form/${batch.id}">
												<i class="fa-solid fa-clipboard"></i>
										</a> <a
											href="${pageContext.request.contextPath}/students/batch/${batch.id}"
											title="Attendance" style="margin-left: 5px;"> <i
												class="fas fa-calendar-alt"></i>
										</a> <a
											href="${pageContext.request.contextPath}/mock/mock-topic-form/${batch.id}">
												<i class="fa-regular fa-file"></i>
										</a></td>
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

<jsp:include page="../modules/footer.jsp" />

<!-- Include jQuery and DataTables JS -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script
	src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script>
	$(document).ready(function() {
		$('#batchTable').DataTable({
			"paging" : true,
			"lengthChange" : true,
			"searching" : true,
			"ordering" : true,
			"info" : true,
			"autoWidth" : false,
			"pageLength" : 10,
			"order" : [ [ 3, "asc" ] ]
		});
	});
</script>
