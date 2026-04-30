<%-- quiz.jsp ( direct call for timer) --%>
<%@page import="quiz.Question"%>
<%@page import="quiz.Quiz"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Core Java Quiz</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content:center; align-items: center; height: 100vh; margin: 0; }
        .container { background-color: white; padding: 40px; border-radius: 15px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 60%; max-width: 700px; max-height: 400px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .title { margin: 0; }
        #timer { font-size: 20px; color: red; }
        .question { margin-bottom: 20px; }
        .options { margin-left: 20px; }
        .options input[type="radio"] { margin-right: 5px; }
        button { padding: 10px 20px; margin: 5px; background-color: #2196F3; color: white; border: none; cursor: pointer; border-radius: 5px; }
        button:hover { background-color: #0b7dda; }
        button:disabled { background-color: #ccc; cursor: not-allowed; }
        .buttons { text-align: center; margin-top: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2 class="title">Core Java MCQ Quiz (20 Marks)</h2><br><br>
            <div id="timer"></div>
        </div>
        <form id="quizForm" action="result.jsp" method="post">
            <input type="hidden" name="name" value="<%= request.getParameter("name") %>">
            <input type="hidden" name="examDate" value="<%= request.getParameter("examDate") %>">
            <%
                Quiz quiz = new Quiz();
                List<Question> questions = quiz.getQuestions();
                session.setAttribute("questions", questions);
                for (int i = 0; i < questions.size(); i++) {
                    Question q = questions.get(i);
            %>
            <div id="q<%= i %>" class="question" style="display: <%= (i == 0) ? "block" : "none" %>;">
                <p><strong>Question <%= i+1 %>:</strong> <%= q.getText() %></p>
                <div class="options">
                    <label><input type="radio" name="ans<%= i %>" value="A"> A. <%= q.getOptionA() %></label><br><br>
                    <label><input type="radio" name="ans<%= i %>" value="B"> B. <%= q.getOptionB() %></label><br><br>
                    <label><input type="radio" name="ans<%= i %>" value="C"> C. <%= q.getOptionC() %></label><br><br>
                    <label><input type="radio" name="ans<%= i %>" value="D"> D. <%= q.getOptionD() %></label><br><br>
                </div>
            </div>
            <% } %>
            <div class="buttons">
                <button type="button" id="prevBtn" onclick="prevQuestion()">Previous</button>
                <button type="button" id="nextBtn" onclick="nextQuestion()">Next</button>
                <button type="submit">Submit Quiz</button>
            </div>
        </form>
    </div>
    <script type="text/javascript">
        let timeLeft = 1200; // 20 minutes in seconds
        let timerId;
        function startTimer() {
            console.log('Starting timer...'); // Debug log
            document.getElementById('timer').innerHTML = 'Time Left: 20:00'; // Initial display
            timerId = setInterval(function() {
                timeLeft--;
                let minutes = Math.floor(timeLeft / 60);
                let seconds = timeLeft % 60;
                document.getElementById('timer').innerHTML = 'Time Left: ' + minutes + ':' + (seconds < 10 ? '0' : '') + seconds;
                console.log('Time updated: ' + minutes + ':' + seconds); // Debug log
                if (timeLeft <= 0) {
                    clearInterval(timerId);
                    document.getElementById('quizForm').submit();
                }
            }, 1000);
        }

        let currentQuestion = 0;
        const totalQuestions = 20;
        function showQuestion(index) {
            for (let i = 0; i < totalQuestions; i++) {
                document.getElementById('q' + i).style.display = (i === index) ? 'block' : 'none';
            }
            document.getElementById('prevBtn').disabled = (index === 0);
            document.getElementById('nextBtn').disabled = (index === totalQuestions - 1);
        }
        function nextQuestion() {
            if (currentQuestion < totalQuestions - 1) {
                currentQuestion++;
                showQuestion(currentQuestion);
            }
        }
        function prevQuestion() {
            if (currentQuestion > 0) {
                currentQuestion--;
                showQuestion(currentQuestion);
            }
        }

        // Call directly since script is at the end
        startTimer();
        showQuestion(0);
    </script>
</body>
</html>