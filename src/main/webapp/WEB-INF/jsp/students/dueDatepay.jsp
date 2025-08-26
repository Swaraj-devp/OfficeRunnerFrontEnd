<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<!-- Include DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css" />

<jsp:include page="../modules/header.jsp" />

<div class="container-fluid mt-2">
    <div class="row">
        <div class="col-md-2">
            <!-- Sidebar code can go here -->
        </div>
        <div class="col-md-10">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Today's Payment Count: ${paymentCount}</h5>
                </div>
                <div class="card-body">
                    <table id="studentTable" class="table table-bordered table-striped">
                        <thead class="thead-light">
                            <tr>
                                <th>Name</th>
                                <th>Pending Fees</th>
                                <th>Contact</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="student" items="${dueDatePayment}">
                                <tr>
                                    <td>${student.name}</td>
                                    <td>${student.pendingFees}</td>
                                    <td>${student.contact}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />

<!-- Include jQuery and DataTables JS -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
<script>
    $(document).ready(function() {
        $('#studentTable').DataTable({
            "paging": true,
            "lengthChange": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "autoWidth": false,
            "pageLength": 10,
            "order": [[ 2, "desc" ]]  
        });
    });
</script>
