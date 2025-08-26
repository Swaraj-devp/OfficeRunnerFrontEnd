<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<jsp:include page="../modules/header.jsp" />

<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Batch Details</div>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <!-- Name field -->
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="name" class="form-label">Name:</label>
                                    <p class="form-control-plaintext" id="name" name="name">${batch.name}</p>
                                </div>
                            </div>
                            <!-- Subjects field -->
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="subjects" class="form-label">Subjects:</label>
                                    <ul class="form-control-plaintext" id="subjects" name="subjects">
                                        <c:forEach var="subject" items="${batch.subjects}">
                                            <li>${subject.name}</li>
                                        </c:forEach>
                                    </ul>
                                </div>
                            </div>
                            <!-- Duration field -->
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="duration" class="form-label">Duration:</label>
                                    <p class="form-control-plaintext" id="duration" name="duration">${batch.duration}</p>
                                </div>
                            </div>
                            <!-- Start Date field -->
                            <div class="col-xl-6">
                                <div class="mb-3">
                                    <label for="startDate" class="form-label">Start Date:</label>
                                    <p class="form-control-plaintext" id="startDate" name="startDate">${batch.startDate}</p>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-xl-12">
                                <div class="mb-6">
                                    <ul class="nav nav-tabs mb-3" id="ex1" role="tablist">
                                        <li class="nav-item" role="presentation">
                                            <a class="nav-link" id="studentListTab" onclick="toggleStudentTable()" href="javascript:void(0)" role="tab">Student List</a>
                                        </li>
                                        <li class="nav-item" role="presentation"><a data-mdb-toggle="tab" class="nav-link" id="ex1-tab-3" href="#ex1-tabs-3" role="tab" aria-controls="ex1-tabs-3" aria-selected="false">Mock</a></li>
                                        <li class="nav-item" role="presentation"><a data-mdb-toggle="tab" class="nav-link" id="ex1-tab-2" href="#ex1-tabs-2" role="tab" aria-controls="ex1-tabs-2" aria-selected="false">Assignment</a></li>
                                        <li class="nav-item" role="presentation"><a data-mdb-toggle="tab" class="nav-link" id="ex1-tab-3" href="#ex1-tabs-3" role="tab" aria-controls="ex1-tabs-3" aria-selected="false">Attendance</a></li>
                                    </ul>

                                    <div class="container-fluid">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div id="studentRow" class="card" style="display: none;">
                                                    <div class="card-header">
                                                        <h5 class="mb-0">Student List</h5>
                                                    </div>
                                                    <div class="card-body">
                                                        <!-- Student Table -->
                                                        <table id="studentTable" class="table table-bordered table-striped">
                                                            <thead class="thead-light">
                                                                <tr>
                                                                    <th>Name</th>
                                                                    <th>Contact</th>
                                                                   
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <c:forEach var="student" items="${studentlist}">
                                                                    <tr>
                                                                        <td>${student.name}</td>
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

                                    <script>
                                        function toggleStudentTable() {
                                            var studentRow = document.getElementById('studentRow');
                                            if (studentRow.style.display === 'none' || studentRow.style.display === '') {
                                                studentRow.style.display = 'block'; // Show the student list
                                            } else {
                                                studentRow.style.display = 'none'; // Hide the student list
                                            }
                                        }
                                    </script>
                                </div>
                            </div>
                        </div>
                    </div> 
                </div> 
            </div> 
        </div>
    </div> 
</div> 

<jsp:include page="../modules/footer.jsp" />
