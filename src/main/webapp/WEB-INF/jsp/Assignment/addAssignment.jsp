<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<jsp:include page="../modules/header.jsp" />
<!-- SweetAlert2 CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <!-- Start:: row-1 -->
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Assignment</div>
                    </div>
                    <div class="card-body">
                        <form id="assignmrntForm" action="/assignment" method="post" onsubmit="return confirmAdd(event)">
                            <div class="row">
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="batchId" class="form-label">Batch:</label> 
                                        <select class="form-control" id="id" name="id">
                                            <option value="Default">Select Batch</option>
                                            <c:forEach var="te" items="${batch}">
                                                <option value="${te.id}">${te.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="contact" class="form-label">Topics:</label> 
                                        <input type="text" class="form-control" id="topic" name="topic" placeholder="Enter contact">
                                    </div>
                                </div>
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
        title: "Assignment Added Succesfully",
        text: "You clicked the button!",
        icon: "success",
        timer: 3000,
        showConfirmButton: true 
    }).then(() => {
       
        document.getElementById("assignmrntForm").submit();
    });
}
</script>

<jsp:include page="../modules/footer.jsp" />
