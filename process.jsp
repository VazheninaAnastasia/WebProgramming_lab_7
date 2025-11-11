<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.Cookie" %>
<%
    // Получаем параметры из формы
    String userName = request.getParameter("userName");
    String bgColor = request.getParameter("bgColor");
    
    // Сохраняем в Cookie
    if (userName != null && !userName.trim().isEmpty()) {
        Cookie userNameCookie = new Cookie("userName", userName);
        userNameCookie.setMaxAge(60 * 60 * 24 * 30); // 30 дней
        response.addCookie(userNameCookie);
    }
    
    if (bgColor != null && !bgColor.trim().isEmpty()) {
        Cookie bgColorCookie = new Cookie("bgColor", bgColor);
        bgColorCookie.setMaxAge(60 * 60 * 24 * 30); // 30 дней
        response.addCookie(bgColorCookie);
    }
    
    // Получаем информацию из сессии
    HttpSession userSession = request.getSession();
    Integer visitCount = (Integer) userSession.getAttribute("visitCount");
    String lastVisit = (String) userSession.getAttribute("lastVisit");
    
    // Получаем все Cookie для отображения
    Cookie[] cookies = request.getCookies();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Информация о пользователе</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: <%= bgColor != null ? bgColor : "white" %>;
            transition: background-color 0.5s ease;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            background-color: white;
        }
        .info-section {
            margin-bottom: 20px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .cookie-section {
            background-color: #f0f8ff;
        }
        .session-section {
            background-color: #f0fff0;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        .back-button {
            background-color: #6c757d;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .back-button:hover {
            background-color: #545b62;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Информация о пользователе</h1>
        
 
        
        <!-- Секция сессии -->
        <div class="info-section session-section">
            <h2>Переменные сессии</h2>
            <table>
                <tr>
                    <th>Имя переменной</th>
                    <th>Значение</th>
                </tr>
                <tr>
                    <td>Количество посещений</td>
                    <td><%= visitCount != null ? visitCount : "0" %></td>
                </tr>
                <tr>
                    <td>Последнее посещение</td>
                    <td><%= lastVisit != null ? lastVisit : "Не установлено" %></td>
                </tr>
                <tr>
                    <td>Создание сессии</td>
                    <td>
                        <%= new java.text.SimpleDateFormat("dd.MM.yyyy HH:mm:ss")
                               .format(new java.util.Date(userSession.getCreationTime())) %>
                    </td>
                </tr>
            </table>
        </div>
        
        <!-- Текущие данные пользователя -->
        <div class="info-section">
            <h2>Текущие данные</h2>
            <p><strong>Имя пользователя:</strong> <%= userName != null ? userName : "Не указано" %></p>
            <p><strong>Выбранный цвет:</strong> <%= bgColor != null ? bgColor : "Не указан" %></p>
        </div>
        
        <a href="index.jsp" class="back-button">Вернуться на главную</a>
    </div>
</body>
</html>