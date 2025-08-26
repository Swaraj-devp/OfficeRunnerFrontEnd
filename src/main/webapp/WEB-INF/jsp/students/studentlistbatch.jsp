<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<!-- Include DataTables CSS -->
<link rel="stylesheet"
    href="https://cdn.datatables.net/1.11.5/css/jquery.dataTables.min.css" />

<style>
body {
    background-color: rgba(242, 246, 249, 1) !important;
}

.dynamic-input {
    width: 100%;
    padding: 5px;
    border: 1px solid #ccc;
    border-radius: 4px;
    box-sizing: border-box;
}
</style>

<jsp:include page="../modules/header.jsp" />

<div class="container-fluid">
    <div class="row">
        <div class="col-md-2"></div>
        <div class="col-md-10">
            <div class="card mt-2">
                <div class="card-header">
                    <h5 class="mb-0">Student Batch List</h5>
                </div>
                <div class="card-body" style="max-height: 400px; overflow-y: auto;">
                    <div style="overflow-x: auto;">
                        <form action="/assignment/assignmentStatus" method="POST" id="assignmentListForm" onsubmit="handleSubmit(event)">
                            <table id="studentTable" class="table table-bordered table-striped">
                                <thead class="thead-light">
                                    <tr>
                                        <th>Student Name</th>
                                        <c:forEach var="st" items="${list}">
                                            <th>${st.topic}</th>
                                        </c:forEach>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="student" items="${studlist}">
                                        <tr>
                                            <td>${student.name}</td>
                                            <c:forEach var="st" items="${list}">
                                                <td>
                                                    <c:set var="studentStatus" value="" />                                                
                                                    <c:forEach var="status" items="${statuslist}">
                                                        <c:if test="${status.studentId == student.id && status.topicId == st.id}">
                                                            <c:set var="studentStatus" value="${status.status}" />
                                                        </c:if>
                                                    </c:forEach>
                                                    
                                                    <input type="text" class="dynamic-input"
                                                        name="${batchId}_${student.id}_${st.id}_status"
                                                        placeholder="Enter Remark"
                                                        value="${studentStatus.trim()}" />
                                                </td>
                                            </c:forEach>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>

                            <div class="d-flex justify-content-start">
                                <button type="submit" class="btn btn-primary btn-sm">Add Status</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
    $(document).ready(function() {
        $('.dynamic-input').each(function() {
            $(this).data('original-value', $(this).val());
        });

        $('.dynamic-input').on('input', function() {
            var originalValue = $(this).data('original-value');
            var currentValue = $(this).val();

            if (currentValue.trim() !== originalValue.trim()) {
                $(this).removeAttr('disabled'); 
            } else {
                $(this).attr('disabled', 'disabled');
            }
        });
    });

    function filterEmptyInputs() {
        $('.dynamic-input').each(function() {
            if (!this.value.trim()) {
                $(this).attr('disabled', 'disabled');
            }
        });

        return true;
    }

    function handleSubmit(event) {
        event.preventDefault(); 

        if (filterEmptyInputs()) {
            Swal.fire({
                title: "Status Added Successfully",
                text: "You clicked the button!",
                icon: "success",
                timer: 3000,
                showConfirmButton: true
            }).then(() => {
                document.getElementById("assignmentListForm").submit();
            });
        }
    }
</script>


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
            "order": [[3, "asc"]]
        });

        $('.dynamic-input').on('input', function() {
            this.style.width = (this.value.length + 1) + 'ch';
        });
    });
</script>
<jsp:include page="../modules/footer.jsp" />


