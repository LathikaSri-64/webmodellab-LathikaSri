<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String successMessage = (String) session.getAttribute("successMessage");
    String flashError = (String) session.getAttribute("errorMessage");
    if (successMessage != null) {
        session.removeAttribute("successMessage");
    }
    if (flashError != null) {
        session.removeAttribute("errorMessage");
    }

    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage == null) {
        errorMessage = flashError;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="page-wrapper">
    <div class="card auth-card">
        <h1>Create Account</h1>
        <p class="subtitle">Register a new user to access the dashboard and CRUD pages.</p>

        <% if (successMessage != null) { %>
        <div class="message success"><%= successMessage %></div>
        <% } %>

        <% if (errorMessage != null) { %>
        <div class="message error"><%= errorMessage %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/register" method="post">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" placeholder="Enter your name" value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>">

            <label for="email">Email</label>
            <input type="email" id="email" name="email" placeholder="Enter your email" value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">

            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Minimum 6 characters">

            <button type="submit">Register</button>
        </form>

        <p class="footer-text">
            Already have an account?
            <a href="<%= request.getContextPath() %>/login.jsp">Login here</a>
        </p>
    </div>
</div>
</body>
</html>
