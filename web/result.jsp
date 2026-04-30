<%-- result.jsp --%>
<%@page import="quiz.Question"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Quiz Result</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; padding: 20px; text-align: center;}
        .container { background-color: white; padding: 20px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); max-width: 600px; margin: auto; }
        .result { margin-bottom: 20px; }
        .explanation { font-size: 14px; color: #555; }
        .exit-btn { margin-top: 20px; padding: 10px 25px; background-color: #008b8b; border: none; color: white; font-size: 16px; border-radius: 8px; cursor: pointer; }
        .exit-btn:hover { background-color: #006666;  }
    </style>
</head>
<body>
    <div class="container">
        <h2>Quiz Result</h2><br>
        <p><strong>Name:</strong> <%= request.getParameter("name") %></p>
        <p><strong>Date of Exam:</strong> <%= request.getParameter("examDate") %></p><br>

        <%
            List<Question> questions = (List<Question>) session.getAttribute("questions");
            int score = 0;
            for (int i = 0; i < questions.size(); i++) {
                String userAns = request.getParameter("ans" + i);
                Question q = questions.get(i);
                boolean correct = (userAns != null && userAns.equals(q.getCorrectOption()));
                if (correct) score++;
        %>
        <div class="result">
            <p><strong>Question <%= i+1 %>:</strong> <%= q.getText() %></p>
            <p>Your Answer: <%= (userAns != null) ? userAns : "Not Answered" %> | Correct Answer: <%= q.getCorrectOption() %></p>
            <p class="explanation">Explanation: <%= q.getExplanation() %></p>
        </div>
        <% } %>
        <h3>Total Score: <%= score %> / 20</h3>
        
        <!-- EXIT BUTTON -->
        <button class="exit-btn" onclick="exitQuiz()">Exit</button>
    </div>    
        <script>
            function exitQuiz() {
                window.location.href = "index.html";   // Redirect to instructions page
            }
        </script>
    
</body>
</html>