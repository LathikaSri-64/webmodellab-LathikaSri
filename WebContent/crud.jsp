<%@ page import="java.util.List" %>
<%@ page import="model.Item" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        session.setAttribute("errorMessage", "Please log in to access CRUD operations.");
        response.sendRedirect(request.getContextPath() + "/login.jsp");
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

    List<Item> items = (List<Item>) request.getAttribute("items");
    Item editItem = (Item) request.getAttribute("editItem");
    boolean isEditMode = editItem != null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Item CRUD</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<div class="page-wrapper">
    <div class="card crud-card">
        <div class="top-bar">
            <div>
                <h1>Item Management</h1>
                <p class="subtitle">Create, view, edit, and delete only your own items.</p>
            </div>
            <div class="nav-links">
                <a href="<%= request.getContextPath() %>/dashboard.jsp">Dashboard</a>
                <a href="<%= request.getContextPath() %>/logout">Logout</a>
            </div>
        </div>

        <% if (successMessage != null) { %>
        <div class="message success"><%= successMessage %></div>
        <% } %>

        <% if (errorMessage != null) { %>
        <div class="message error"><%= errorMessage %></div>
        <% } %>

        <div class="form-section">
            <h2><%= isEditMode ? "Update Item" : "Add New Item" %></h2>
            <form action="<%= request.getContextPath() %>/items" method="post">
                <input type="hidden" name="action" value="<%= isEditMode ? "update" : "create" %>">

                <% if (isEditMode) { %>
                <input type="hidden" name="id" value="<%= editItem.getId() %>">
                <% } %>

                <label for="title">Title</label>
                <input type="text" id="title" name="title" placeholder="Enter item title"
                       value="<%= isEditMode ? editItem.getTitle() : "" %>">

                <label for="description">Description</label>
                <textarea id="description" name="description" rows="4" placeholder="Enter item description"><%= isEditMode ? editItem.getDescription() : "" %></textarea>

                <button type="submit"><%= isEditMode ? "Update Item" : "Add Item" %></button>

                <% if (isEditMode) { %>
                <a class="secondary-button" href="<%= request.getContextPath() %>/items">Cancel Edit</a>
                <% } %>
            </form>
        </div>

        <div class="table-section">
            <h2>Your Items</h2>
            <table>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <% if (items != null && !items.isEmpty()) { %>
                    <% for (Item item : items) { %>
                    <tr>
                        <td><%= item.getId() %></td>
                        <td><%= item.getTitle() %></td>
                        <td><%= item.getDescription() %></td>
                        <td>
                            <a class="table-link" href="<%= request.getContextPath() %>/items?action=edit&id=<%= item.getId() %>">Edit</a>
                            <a class="table-link delete-link"
                               href="<%= request.getContextPath() %>/items?action=delete&id=<%= item.getId() %>"
                               onclick="return confirm('Are you sure you want to delete this item?');">Delete</a>
                        </td>
                    </tr>
                    <% } %>
                <% } else { %>
                <tr>
                    <td colspan="4">No items found. Add your first item using the form above.</td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
