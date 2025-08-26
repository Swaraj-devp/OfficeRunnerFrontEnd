<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
</head>
<body>
	<jsp:include page="../modules/header.jsp" />
    <div style="margin-top:100px;margin-left:270px;">
        <form method="post" action="<c:url value='/submit-exam/submit' />">
        <input type="hidden" name="examId" value="${examId}">
           <c:forEach var="question" items="${questions}" varStatus="status">
        <div class="card mb-4">
            <div class="card-header">
                Question ${status.index +1}: ${question.question}
            </div> 
            <div class="card-body">
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="selectedAnswers[${status.index}].selectedOption" value="${question.optionA}" id="optionA_${question.questionId}">
                    <label class="form-check-label" for="optionA_${question.questionId}">
                        ${question.optionA}
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="selectedAnswers[${status.index}].selectedOption" value="${question.optionB}" id="optionB_${question.questionId}">
                    <label class="form-check-label" for="optionB_${question.questionId}">
                        ${question.optionB}
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="selectedAnswers[${status.index}].selectedOption" value="${question.optionC}" id="optionC_${question.questionId}">
                    <label class="form-check-label" for="optionC_${question.questionId}">
                        ${question.optionC}
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="selectedAnswers[${status.index}].selectedOption" value="${question.optionD}" id="optionD_${question.questionId}">
                    <label class="form-check-label" for="optionD_${question.questionId}">
                        ${question.optionD}
                    </label>
                </div>
                <input type="hidden" name="selectedAnswers[${status.index}].questionId" value="${question.questionId}">
            </div>
        </div>
    </c:forEach>
            <button type="submit" class="btn btn-primary">Submit Exam</button>
        </form>
    </div>
    <jsp:include page="../modules/footer.jsp" />
    
</body>
</html>