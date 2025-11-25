<%@ page import="java.sql.*" %>
<%@ include file="security_guard.jsp" %>
<% String activePage = "list_tasks"; // Set active page for sidebar highlight %>
<%@ include file="sidebar.jsp" %>
<html>
<head>
    <title>View My Duties</title>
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

    <h2>My To-Do List (<%= currentFullName %>)</h2>

    <%
        // --- PART 1: Handle Status Update (Update Operation) ---
        String updateIdParam = request.getParameter("update_id");
        String newStatusParam = request.getParameter("new_status");

        if (updateIdParam != null && newStatusParam != null) {
            int updateId = -1;
            boolean newStatus = Boolean.parseBoolean(newStatusParam);
            try {
                // 1. Validate input ID
                updateId = Integer.parseInt(updateIdParam);

                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/todolistdb","root","admin");
                    PreparedStatement ps = con.prepareStatement(
                        // UPDATE query includes filtering by user_id to ensure a user only updates their own tasks
                        "UPDATE tasks SET is_completed=? WHERE task_id=? AND user_id = ?")
                ) {
                    ps.setBoolean(1, newStatus);
                    ps.setInt(2, updateId);
                    ps.setInt(3, currentUserId); // Restriction: must belong to the logged-in user

                    if (ps.executeUpdate() > 0)
                        out.println("<p class='success'>Task ID " + updateId + " status updated!</p>");
                    else
                        out.println("<p class='error'>Task ID " + updateId + " not found or does not belong to you.</p>");
                }
            } catch (NumberFormatException e) {
                out.println("<p class='error'>Invalid ID received for update.</p>");
            } catch (Exception e) {
                out.println("<p class='error'>Update Database Error: " + e.getMessage() + "</p>");
            }
        }
        // -----------------------------------------------------
    %>

    <table>
    <tr>
        <th>ID</th><th>Task Description</th><th>Due Date</th><th>Status</th><th>Action</th>
    </tr>

    <%
    // --- PART 2: Display Tasks (Read Operation) ---
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        try (Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/todolistdb","root","admin");
            PreparedStatement ps = con.prepareStatement(
                // SELECT query includes filtering by user_id
                "SELECT * FROM tasks WHERE user_id = ? ORDER BY is_completed ASC, due_date ASC");
        ) {
            ps.setInt(1, currentUserId); // Filter by current user
            ResultSet rs = ps.executeQuery();

            while(rs.next()){
                int taskId = rs.getInt("task_id");
                String description = rs.getString("description");
                Date dueDate = rs.getDate("due_date");
                boolean isCompleted = rs.getBoolean("is_completed");

                // Set styles based on status
                String rowClass = isCompleted ? "completed" : "";
                String statusText = isCompleted ? "DONE" : "PENDING";
                String actionText = isCompleted ? "Mark PENDING" : "Mark DONE";
                boolean newStatus = !isCompleted; // Toggle status
    %>
    <tr class="<%= rowClass %>">
        <td><%= taskId %></td>
        <td><%= description %></td>
        <td><%= dueDate != null ? dueDate.toString() : "N/A" %></td>
        <td><%= statusText %></td>
        <td>
            <!-- The link sends the task ID and the NEW desired status back to this page via URL parameters (GET) -->
            <a href="list_tasks.jsp?update_id=<%= taskId %>&new_status=<%= newStatus %>">
                <button><%= actionText %></button>
            </a>
        </td>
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