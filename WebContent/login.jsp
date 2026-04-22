<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("loggedInUser") != null) {
        response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
        return;
    }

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
    <title>Login</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="page-wrapper">
    <div class="card auth-card">
        <h1>Login</h1>
        <p class="subtitle">Enter your account credentials to continue.</p>

        <% if (successMessage != null) { %>
        <div class="message success"><%= successMessage %></div>
        <% } %>

        <% if (errorMessage != null) { %>
        <div class="message error"><%= errorMessage %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/login" method="post">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" placeholder="Enter your email" value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">

            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Enter your password">

            <button type="submit">Login</button>
        </form>

        <p class="footer-text">
            Don't have an account?
            <a href="<%= request.getContextPath() %>/register.jsp">Register here</a>
        </p>
    </div>
</div>
</body>
</html>
