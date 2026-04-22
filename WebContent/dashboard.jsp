<%@ page import="dao.ItemDAO" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        session.setAttribute("errorMessage", "Please log in to access the dashboard.");
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String successMessage = (String) session.getAttribute("successMessage");
    String errorMessage = (String) session.getAttribute("errorMessage");
    if (successMessage != null) {
        session.removeAttribute("successMessage");
    }
    if (errorMessage != null) {
        session.removeAttribute("errorMessage");
    }

    ItemDAO itemDAO = new ItemDAO();
    int totalItems = itemDAO.getItemCountByUserId(loggedInUser.getId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="page-wrapper">
    <div class="card dashboard-card">
        <div class="top-bar">
            <div>
                <h1>Dashboard</h1>
                <p class="subtitle">Welcome, <strong><%= loggedInUser.getName() %></strong></p>
            </div>
            <a class="logout-link" href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>

        <% if (successMessage != null) { %>
        <div class="message success"><%= successMessage %></div>
        <% } %>

        <% if (errorMessage != null) { %>
        <div class="message error"><%= errorMessage %></div>
        <% } %>

        <div class="stats-box">
            <h2>Your Summary</h2>
            <p><strong>Name:</strong> <%= loggedInUser.getName() %></p>
            <p><strong>Email:</strong> <%= loggedInUser.getEmail() %></p>
            <p><strong>Total Items:</strong> <%= totalItems %></p>
        </div>

        <div class="actions">
            <a class="action-button" href="<%= request.getContextPath() %>/items">Open CRUD Page</a>
        </div>
    </div>
</div>
</body>
</html>
