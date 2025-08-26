<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">


<div class="modal fade" id="customerBillsPaidTodayModal" tabindex="-1"
	aria-labelledby="customerBillsPaidTodayModalLabel" aria-hidden="true">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="customerBillsPaidTodayModalLabel">Birthday Students</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<!-- Use JSTL forEach to iterate over birthday students -->
				<c:if test="${fn:length(birthdayStudents) > 0}">
					<table class="table table-striped">
						<thead>
							<tr>
								<th>#</th>
								<th>Name</th>
								<th>Celebration</th>
								<th>WhatsApp</th>
							</tr>
	  				</thead>
						<tbody>
							<c:forEach var="student" items="${birthdayStudents}" varStatus="status">
								<tr>
									<td>${status.index + 1}</td>
									<td>${student.name}</td>
									<td><span class="celebration-emoji">&#x1F389;</span></td>
									
									
									<td>
										<a href="https://web.whatsapp.com/send?phone=91${student.contact}&text=Hello%20${student.name},%0A%0AWishing%20you%20a%20very%20Happy%20Birthday!%20Have%20a%20wonderful%20year%20ahead.%0A%0ABest%20wishes,%0AYour%20Team"
							   target="_blank" class="whatsapp-link" style="margin-top: -8px;margin-left: 15px;">
							   <i class="fab fa-whatsapp" style="color: #25D366;"></i> 
							   Send Birthday Wish
							</a>

									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</c:if>
				<!-- If no students have a birthday today -->
				<c:if test="${fn:length(birthdayStudents) == 0}">
					<p>No Students' Birthday today.</p>
				</c:if>
			</div>
		</div>
	</div>
</div>

