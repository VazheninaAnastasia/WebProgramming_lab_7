<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Date, java.text.SimpleDateFormat" %>
<%
    // Обработка сессии
    HttpSession currentSession = request.getSession(true);
    
    // Получение или инициализация счетчика посещений
    Integer visitCount = (Integer) currentSession.getAttribute("visitCount");
    if (visitCount == null) {
        visitCount = 1;
    } else {
        visitCount++;
    }
    currentSession.setAttribute("visitCount", visitCount);
    
    // Сохранение даты последнего обращения
    String lastVisit = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
    currentSession.setAttribute("lastVisit", lastVisit);
    
    // Обработка cookies
    String userName = "";
    String bgColor = "white";
    
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("userName".equals(cookie.getName())) {
                userName = cookie.getValue();
            } else if ("bgColor".equals(cookie.getName())) {
                bgColor = cookie.getValue();
            }
        }
    }
%>
<html>
<head>
    <title>User Preferences</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f5f5f5;
        }
        .container {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            max-width: 500px;
            margin: 0 auto;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input, select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        button {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        .session-info {
            background-color: #e9ecef;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Настройки пользователя</h2>
        
        <div class="session-info">
            <p><strong>Статистика сессии:</strong></p>
            <p>Количество посещений: <%= visitCount %></p>
            <p>Последнее посещение: <%= lastVisit %></p>
        </div>
        
        <form action="process.jsp" method="post">
            <div class="form-group">
                <label for="userName">Имя пользователя:</label>
                <input type="text" id="userName" name="userName" 
                       value="<%= userName %>" required>
            </div>
            
            <div class="form-group">
                <label for="bgColor">Цвет фона:</label>
                <select id="bgColor" name="bgColor">
                    <option value="white" <%= "white".equals(bgColor) ? "selected" : "" %>>Белый</option>
                    <option value="lightblue" <%= "lightblue".equals(bgColor) ? "selected" : "" %>>Голубой</option>
                    <option value="lightgreen" <%= "lightgreen".equals(bgColor) ? "selected" : "" %>>Зеленый</option>
                    <option value="lightyellow" <%= "lightyellow".equals(bgColor) ? "selected" : "" %>>Желтый</option>
                    <option value="lightcoral" <%= "lightcoral".equals(bgColor) ? "selected" : "" %>>Коралловый</option>
                </select>
            </div>
            
            <button type="submit">Сохранить и продолжить</button>
        </form>
    </div>
</body>
</html>