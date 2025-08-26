<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<jsp:include page="../modules/header.jsp" />

<style type="text/css">
*, ::after, ::before {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Roboto', 'Open Sans', sans-serif;
}

:root {
    --clr-bluish: #3c5077;
    --clr-bluish-2: #036099;
    --clr-white: #fff;
    --clr-light-gray: #333;
    --clr-green: #33d692;
}

.popup {
    height: 250px;
    width: 300px;
    background-color: white;
    color: black;
    border-radius: 8px;
    text-align: center;
    padding: 20px;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%) scale(0.05);
    visibility: hidden;
    transition: 0.5s;
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
}

.popup p {
    margin-top: 20px;
    font-size: 20px;
}

.popup h2 {
    margin-top: 10px;
    font-size: 40px;
}

.popup .material-symbols-outlined {
    font-size: 4rem;
    border: 2px solid black;
    border-radius: 3rem;
    background-color: #036099;
    color: white;
    box-shadow: 0 10px 3px rgba(0, 0, 0, 0.2);
    margin-top: -20%;
}

.popup button {
    width: 100%;
    margin-top: 30px;
    padding: 5px 0;
    background: #053a88;
    color: white;
    border: 0;
    outline: none;
    border-radius: 8px;
    cursor: pointer;
    box-shadow: 0 5px 3px rgba(0, 0, 0, 0.2);
}

.popup-open {
    visibility: visible;
    transform: translate(-50%, -50%) scale(1);
}
</style>

<!-- New JSP logic for both adding and removing new questions -->
<!-- Logic Starts from here -->
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Update Exam</div>
                    </div>
                    <div class="card-body">
                        <form id="examForm" action="/exams" method="post">
                            <div class="row">
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="examName" class="form-label">Exam Name:</label>
                                        <input type="text" class="form-control" id="examName" name="examName" placeholder="Enter Exam Name here">
                                    </div>
                                </div>
                                <div class="col-xl-6">
                                    <div class="mb-3">
                                        <label for="subject" class="form-label">Subject:</label>
                                        <input type="text" class="form-control" id="subject" name="subject" placeholder="Enter Subject here">
                                    </div>
                                </div>
                            </div>
                            <div id="questions-container">
                                <div class="row question-set">
                                    <div class="col-xl-6">
                                        <div class="mb-3">
                                            <label for="question" class="form-label">Question:</label>
                                            <input type="text" class="form-control" id="question" name="question" placeholder="Write Question here">
                                        </div>
                                    </div>
                                    <div class="col-xl-6">
                                        <div class="mb-3">
                                            <label for="a" class="form-label">Option A:</label>
                                            <input type="text" class="form-control" id="a" name="optionA" placeholder="Enter Option A">
                                        </div>
                                    </div>
                                    <div class="col-xl-6">
                                        <div class="mb-3">
                                            <label for="b" class="form-label">Option B:</label>
                                            <input type="text" class="form-control" id="b" name="optionB" placeholder="Enter Option B">
                                        </div>
                                    </div>
                                    <div class="col-xl-6">
                                        <div class="mb-3">
                                            <label for="c" class="form-label">Option C:</label>
                                            <input type="text" class="form-control" id="c" name="optionC" placeholder="Enter Option C">
                                        </div>
                                    </div>
                                    <div class="col-xl-6">
                                        <div class="mb-3">
                                            <label for="d" class="form-label">Option D:</label>
                                            <input type="text" class="form-control" id="d" name="optionD" placeholder="Enter Option D">
                                        </div>
                                    </div>
                                    <div class="col-xl-6">
                                        <div class="mb-3">
                                            <label for="answer" class="form-label">Answer:</label>
                                            <input type="text" class="form-control" id="answer" name="answer" placeholder="Enter Answer here">
                                        </div>
                                    </div>
                                    <div class="col-xl-12">
                                        <button type="button" class="btn btn-danger remove-question" onclick="removeQuestion(this)">-</button>
                                    </div>
                                </div>
                            </div>
                            <div class="col-xl-12">
                                <button type="button" class="btn btn-secondary" onclick="addQuestion()">+</button>
                                <button class="btn btn-primary" type="submit">Submit</button>
                            </div>
                        </form>
                        <div class="popup success-popup">
                            <h2 style="color: green">Thanks!</h2>
                            <p>Exam added successfully!</p>
                            <button type="button">OK</button>
                        </div>
                        <div class="popup error-popup">
                            <h2 style="color: red">Oops!</h2>
                            <p>Something went wrong!</p>
                            <button type="button">OK</button>
                        </div>
                    </div>
                </div>
            </div>
            <div class="card-footer d-none border-top-0"></div>
        </div>
    </div>
</div>
 
<!-- Logic Ends here -->

<script>
document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('examForm');
    const successPopup = document.querySelector('.success-popup');
    const errorPopup = document.querySelector('.error-popup');
    const successButton = successPopup.querySelector('button');
    const errorButton = errorPopup.querySelector('button');

    form.addEventListener('submit', async (event) => {
        event.preventDefault();

        const formData = getFormData();
        if (!formData) {
            errorPopup.querySelector('h2').textContent = 'Oops!';
            errorPopup.style.color = 'red';
            errorPopup.querySelector('p').textContent = 'Please fill out all fields!';
            errorPopup.classList.add('popup-open');
            return;
        }

        try {
            const response = await fetch('http://localhost:9191/exams/update-exam-form', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(formData)
            });
     
            if (response.ok) {
                successPopup.querySelector('h2').textContent = 'Thanks!';
                successPopup.style.color = 'green';
                successPopup.querySelector('p').textContent = 'Exam created successfully';
                successPopup.classList.add('popup-open');
            } else {
                throw new Error('Network response was not ok');
            }
        } catch (error) {
            errorPopup.querySelector('h2').textContent = 'Oops!';
            errorPopup.style.color = 'red';
            errorPopup.querySelector('p').textContent = 'unable to add exam';
            errorPopup.classList.add('popup-open');
        }
    });

    successButton.addEventListener('click', () => {
        successPopup.classList.remove('popup-open');
        form.reset();
    });

    errorButton.addEventListener('click', () => {
        errorPopup.classList.remove('popup-open');
    });
});

function getFormData() {
    const examName = document.getElementById('examName').value;
    const subject = document.getElementById('subject').value;
    const questionSets = document.querySelectorAll('.question-set');
    const questions = [];

    questionSets.forEach((set, index) => {
        const question = document.getElementById(`question${index}`).value;
        const optionA = document.getElementById(`optionA${index}`).value;
        const optionB = document.getElementById(`optionB${index}`).value;
        const optionC = document.getElementById(`optionC${index}`).value;
        const optionD = document.getElementById(`optionD${index}`).value;
        const answer = document.getElementById(`answer${index}`).value;

        if (!question || !optionA || !optionB || !optionC || !optionD || !answer) {
            console.error('Incomplete data in question set ' + index);
            return null;
        }

        questions.push({ question, optionA, optionB, optionC, optionD, answer });
    });

    return { examName, subject, questions };
}

function addQuestion() {
    const questionsContainer = document.getElementById('questions-container');
    const questionSets = document.querySelectorAll('.question-set');
    const newIndex = questionSets.length;

    const questionSetTemplate = `
        <div class="row question-set">
            <div class="col-xl-6">
                <div class="mb-3">
                    <label for="question${newIndex}" class="form-label">Question:</label>
                    <input type="text" class="form-control" id="question${newIndex}" name="questions[${newIndex}][question]" placeholder="Write Question here">
                </div>
            </div>
            <div class="col-xl-6">
                <div class="mb-3">
                    <label for="optionA${newIndex}" class="form-label">Option A:</label>
                    <input type="text" class="form-control" id="optionA${newIndex}" name="questions[${newIndex}][optionA]" placeholder="Enter Option A">
                </div>
            </div>
            <div class="col-xl-6">
                <div class="mb-3">
                    <label for="optionB${newIndex}" class="form-label">Option B:</label>
                    <input type="text" class="form-control" id="optionB${newIndex}" name="questions[${newIndex}][optionB]" placeholder="Enter Option B">
                </div>
            </div>
            <div class="col-xl-6">
                <div class="mb-3">
                    <label for="optionC${newIndex}" class="form-label">Option C:</label>
                    <input type="text" class="form-control" id="optionC${newIndex}" name="questions[${newIndex}][optionC]" placeholder="Enter Option C">
                </div>
            </div>
            <div class="col-xl-6">
                <div class="mb-3">
                    <label for="optionD${newIndex}" class="form-label">Option D:</label>
                    <input type="text" class="form-control" id="optionD${newIndex}" name="questions[${newIndex}][optionD]" placeholder="Enter Option D">
                </div>
            </div>
            <div class="col-xl-6">
                <div class="mb-3">
                    <label for="answer${newIndex}" class="form-label">Answer:</label>
                    <input type="text" class="form-control" id="answer${newIndex}" name="questions[${newIndex}][answer]" placeholder="Enter Answer here">
                </div>
            </div>
            <div class="col-xl-12">
                <button type="button" class="btn btn-danger remove-question" onclick="removeQuestion(this)">-</button>
            </div>
        </div>
    `;

    const newQuestionSet = document.createElement('div');
    newQuestionSet.innerHTML = questionSetTemplate;
    questionsContainer.appendChild(newQuestionSet);
    updateRemoveButtons();
}

function removeQuestion(button) {
    const questionSet = button.closest('.question-set');
    questionSet.remove();
    updateRemoveButtons();
}

function updateRemoveButtons() {
    const questionSets = document.querySelectorAll('.question-set');
    const removeButtons = document.querySelectorAll('.remove-question');
    if (questionSets.length > 1) {
        removeButtons.forEach(button => button.style.display = 'inline-block');
    } else {
        removeButtons.forEach(button => button.style.display = 'none');
    }
}

updateRemoveButtons();
</script>
