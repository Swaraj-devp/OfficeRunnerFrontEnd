<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<jsp:include page="../modules/header.jsp" />

<div class="main-content app-content">
	<div class="container-fluid my-5">
		<!-- Start:: row-1 -->
		<div class="row">
			<div class="col-xl-12">
				<div class="card custom-card">
					<div class="card-header justify-content-between">
						<div class="card-title">Mock</div>
					</div>
					<div class="card-body">
						<form id="mockForm" action="/mock" method="post" onsubmit="return confirmAdd(event)">
						
							<div class="row">
								<!-- Batch Selection -->
								<div class="col-xl-6">
									<div class="mb-3">
										<label for="batchId" class="form-label">Batch:</label>
										<select class="form-control" id="id" name="batch">
											<option value="">Select Batch</option>
											<c:forEach var="t" items="${batch}">
												<option value="${t.id}">${t.name}</option>
											</c:forEach>
										</select>
									</div>
								</div> 

								<!-- Topic Input -->
								<div class="col-xl-6">
									<div class="mb-3">
										<label for="topics" class="form-label">Topics:</label> 
										<input type="text" class="form-control" id="topic" name="topic" placeholder="Enter topics separated by commas">
									</div>
								</div>

								<!-- Submit Button -->
								<div class="col-xl-12">
									<input type="submit" class="btn btn-primary" value="Add" />
								</div>
							</div>
						</form>

					</div>
				</div>
			</div>
		</div>
	</div>
</div>
<script>
function confirmAdd(event) {
    event.preventDefault(); 

    Swal.fire({
        title: "Mock Added Succesfully",
        text: "You clicked the button!",
        icon: "success",
        timer: 3000,
        showConfirmButton: true 
    }).then(() => {
       
        document.getElementById("mockForm").submit();
    });
}
</script>
<jsp:include page="../modules/footer.jsp" /> 
