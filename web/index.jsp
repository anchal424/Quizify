<%-- index.jsp --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Quiz Start Page</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .container { background-color: white; padding: 40px; border-radius: 15px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 60%; max-width: 700px; min-height: 400px; }
        .container h2{ font-size: 28px; margin-bottom: 20px; text-align: center; }
        label{ font-size: 18px; display: block; margin-top: 10px auto; text-align:center; }
        input { display: block; margin: 10px auto; padding: 10px; width: 40%; max-width: 250px; font-size: 15px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 5px; }
        button { padding: 10px 20px; background-color: #4CAF50; color: white; border: none; cursor: pointer; margin: 15px auto; display: block; }
        button:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Enter Details to Start Quiz</h2>
        <form action="quiz.jsp" method="post">
            <label for="name">Name:</label><br>
            <input type="text" id="name" name="name" required><br><br>
            <label for="examDate">Date of Exam:</label><br>
            <input type="date" id="examDate" name="examDate" required><br><br>
            <button type="submit">Start Quiz</button>
        </form>
    </div>
</body>
</html>