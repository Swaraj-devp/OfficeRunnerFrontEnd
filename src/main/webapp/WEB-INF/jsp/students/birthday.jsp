<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<jsp:include page="../modules/header.jsp" />

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">


<style>
   
    .popup-overlay {
        display: none; /* Hidden by default */
        position: fixed; 
        top: 0; 
        left: 0; 
        width: 100%; 
        height: 100%; 
        background: rgba(0, 0, 0, 0.5); 
        z-index: 9999; 
        justify-content: center; 
        align-items: center;
    }

    /* Style for the popup window */
    .popup-content {
        background-color: #fff; 
        padding: 20px; 
        border-radius: 8px; 
        width: 60%;
       
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
        position: relative; 
        z-index: 9999;
       
    }

    .popup-header {
        background-color: #f4f4f4; 
        border-bottom: 1px solid #ddd; 
        padding: 15px; 
        font-weight: bold; 
        font-size: 1.25rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
        
    }

    .popup-header .close-btn {
        cursor: pointer;
        background-color: #ff5c5c; 
        border: none; 
        border-radius: 50%; 
        width: 30px; 
        height: 30px; 
        font-size: 18px; 
        text-align: center; 
        line-height: 30px;
        color: #fff;
    }

    .birthday-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    .birthday-table th, .birthday-table td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #ddd;
        font-size: 1.1rem;
    }

    .birthday-table th {
        background-color: #f4f4f4;
        font-weight: bold;
    }

    .celebration-emoji {
        font-size: 1.75rem;
    }

    .happy-birthday-text {
        font-weight: bold;
        color: #036099;
    }

    .no-birthday-message {
        font-size: 1.25rem;
        margin-top: 20px;
        text-align: center;
    }
</style>

<!-- Popup -->
<div class="popup-overlay" id="popupOverlay">
    <div class="popup-content">
        <div class="popup-header">
            <span>Today's Birthday Students</span>
            <button class="close-btn" onclick="togglePopup()">�</button>
        </div>
        <div class="popup-body">
            <c:choose>
                <c:when test="${not empty birthdayStudents}">
                    <table class="birthday-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Name</th>
                                <th>Celebration</th>
                                <th>   <i class="fab fa-whatsapp" style="color: #25D366; font-size: 30px; position: center;"></i></th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="student" items="${birthdayStudents}" varStatus="status">
                                <tr>
                                    <td>${status.index + 1}</td>
                                    <td>${student.name}</td>
                                    <td><span class="celebration-emoji">&#x1F389;</span></td>
                                    <td class="happy-birthday-text">
                                        <a class="whatsapp-link" 
                                           href="https://web.whatsapp.com/send?phone=91${student.contact}&text=Happy%20Birthday%20${student.name}%21%20Wishing%20you%20all%20the%20best."
                                           target="_blank">
                                            Happy Birthday!
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <p class="no-birthday-message">No students have birthdays today!</p>
                </c:otherwise>
            </c:choose>

        </div>
    </div>
</div>

<script>
    
    function togglePopup() {
        var popupOverlay = document.getElementById("popupOverlay");
        if (popupOverlay.style.display === "flex") {
            popupOverlay.style.display = "none";
        } else {
            popupOverlay.style.display = "flex";
        }
    }

   
    window.onload = function() {
        togglePopup();
    };
</script>

<jsp:include page="../modules/footer.jsp" />
              
  
  
  
  
  
  
  
  
  
  
  