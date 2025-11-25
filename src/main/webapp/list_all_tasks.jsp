<%@ page import="java.sql.*" %>
<%@ include file="security_guard.jsp" %>
<% String activePage = "list_all_tasks"; // Set active page for sidebar highlight %>
<%@ include file="sidebar.jsp" %>
<html>
<head>
    <title>Group Duties Register</title>
    <link rel="stylesheet" href="style.css">
    <style>
        /* Define the main content area layout, since body/sidebar/main-content styles are mostly in CSS */
        body {
            max-width: none;
            padding: 0;
            margin: 0;
            display: flex;
            min-height: 100vh;
        }
        .main-content {
            flex-grow: 1;
            padding: 30px;
            background-color: #ffffff;
        }
    </style>
</head>
<body>

<!-- MAIN CONTENT AREA -->
<div class="main-content">

    <h2>Collaborative Duties Register</h2>

    <table>
    <tr>
        <th>ID</th><th>Assigned To</th><th>Task Description</th><th>Due Date</th><th>Status</th>
    </tr>

    <%
    // --- Display ALL Tasks (Group Read Operation) ---
    try{
        // 1. Load the JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // 2. Use try-with-resources for automatic resource closing
        try (Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/todolistdb","root","admin");
            PreparedStatement ps = con.prepareStatement(
                // SQL JOIN: Links the tasks table (t) with the users table (u) to retrieve the full_name
                "SELECT t.*, u.full_name FROM tasks t JOIN users u ON t.user_id = u.user_id ORDER BY t.is_completed ASC, t.due_date ASC");
            ResultSet rs = ps.executeQuery()
        ) {
            while(rs.next()){
                String description = rs.getString("description");
                Date dueDate = rs.getDate("due_date");
                boolean isCompleted = rs.getBoolean("is_completed");
                String assignedTo = rs.getString("full_name");

                String rowClass = isCompleted ? "completed" : "";
                String statusText = isCompleted ? "DONE" : "PENDING";

                // Highlight the currently logged-in user's tasks
                String backgroundStyle = "";
                if (rs.getInt("user_id") == currentUserId) {
                    assignedTo += " (YOU)";
                    // Uses the corporate light green highlight
                    backgroundStyle = "style='background-color: #e6ffe6;'";
                }
    %>
    <tr class="<%= rowClass %>" <%= backgroundStyle %>>
        <td><%= rs.getInt("task_id") %></td>
        <td><%= assignedTo %></td>
        <td><%= description %></td>
        <td><%= dueDate != null ? dueDate.toString() : "N/A" %></td>
        <td><%= statusText %></td>
    </tr>
    <%
            }
        }

    }catch(Exception e){
        out.println("<p class='error'>Database Error: " + e.getMessage() + "</p>");
    }
    %>

    </table>

</div>
</body>
</html>