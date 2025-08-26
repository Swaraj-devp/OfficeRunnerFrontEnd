<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">

<jsp:include page="../modules/header.jsp" />

<div class="container" style="margin-top: 100px; margin-left: 270px">
	<h3>Attendance for Batch: ${batchId}</h3>

	<form id="attendanceForm"
		action="${pageContext.request.contextPath}/attendance/save"
		method="post">
		<input type="hidden" name="batchId" value="${batchId}" />

		<div class="form-group">
			<label for="attendanceDate">Select Date:</label> <input type="date"
				id="attendanceDate" name="attendanceDate" class="form-control"
				required>
		</div>
		<table class="table table-bordered">
			<thead>
				<tr>
					<th>Student Name</th>
					<th>Mark Attendance</th>

					<c:forEach var="date" items="${attendanceHistoryDates}">
						<th>${date}</th>
					</c:forEach>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="student" items="${students}">
					<tr id="studentRow_${student.id}">
						<td>${student.name}</td>
						<td>
							<div class="form-check form-check-inline">
								<input type="radio" class="form-check-input"
									name="studentAttendance[${student.id}]" value="PRESENT"
									required> <label class="form-check-label">Present</label>
							</div>
							<div class="form-check form-check-inline">
								<input type="radio" class="form-check-input"
									name="studentAttendance[${student.id}]" value="ABSENT" required>
								<label class="form-check-label">Absent</label>
							</div>
						</td>

						<c:forEach var="date" items="${attendanceHistoryDates}">
							<td class="attendance-status" data-student-id="${student.id}"
								data-date="${date}"></td>
						</c:forEach>
					</tr>
				</c:forEach>
			</tbody>
		</table>

		<div class="mt-2">
			<button type="submit" class="btn btn-primary">Submit
				Attendance</button>
		</div>
	</form>
</div>

<script>
const attendanceHistoryJson = JSON.parse('${attendanceHistoryJson}');
document.querySelectorAll('.attendance-status').forEach(cell => {
    const studentId = cell.getAttribute('data-student-id');
    const date = cell.getAttribute('data-date');
    if (attendanceHistoryJson[studentId] && attendanceHistoryJson[studentId][date]) {
        cell.textContent = attendanceHistoryJson[studentId][date] === 'PRESENT' ? 'P' : 'A';
    } else {
        cell.textContent = '-';
    }
});

document.getElementById('attendanceForm').onsubmit = function (e) {
    e.preventDefault();

    const formData = new FormData(e.target);
    const batchId = formData.get('batchId');
    const attendanceDate = formData.get('attendanceDate');

    let studentAttendance = {};
    formData.forEach((value, key) => {
        if (key.startsWith('studentAttendance')) {
            studentAttendance[key.split('[')[1].split(']')[0]] = value;
        }
    });

    const jsonPayload = {
        batchId: parseInt(batchId, 10),
        attendanceDate: attendanceDate,
        studentAttendance: studentAttendance
    };

    fetch('/attendance/save', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(jsonPayload)
    }).then(response => {
        return response.text();
    }).then(data => {
        if (data.includes("Attendance saved successfully")) {
            alert("Attendance saved successfully");
            window.location.href = "/students/result";
        } else {
            alert("Failed to save attendance: " + data);
        }
    }).catch(error => {
        console.error('Error:', error);
        alert('Error saving attendance.');
    });
};
</script>



<jsp:include page="../modules/footer.jsp" />
