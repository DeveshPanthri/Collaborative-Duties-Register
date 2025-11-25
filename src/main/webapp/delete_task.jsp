<%@ page import="java.sql.*" %>
<%@ include file="security_guard.jsp" %>
<% String activePage = "delete_task"; // Set active page for sidebar highlight %>
<%@ include file="sidebar.jsp" %>
<html>
<head>
    <title>Delete Task</title>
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
        /* Specific styling for the delete form */
        .delete-form-group {
            margin-bottom: 20px;
            display: flex;
            flex-direction: column;
            width: 300px; /* Match standard input width */
        }
        .delete-form-group label {
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
    </style>
</head>
<body>

<!-- MAIN CONTENT AREA -->
<div class="main-content">

    <h2>Excommunicate Record by ID</h2>

    <p>Warning: This action is permanent and only affects tasks you own.</p>

    <form method="post">
        <div class="delete-form-group">
            <label for="task-id-input">Task ID:</label>
            <input type="number" id="task-id-input" name="task_id" required placeholder="Enter ID number to delete">
        </div>
        <button type="submit">DELETE TASK</button>
    </form>

    <%
    if(request.getMethod().equalsIgnoreCase("POST")){
        String idParam = request.getParameter("task_id");
        int id;

        // --- Input Validation: Ensure ID is a valid number ---
        try {
            id = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            out.println("<p class='error'>Invalid ID format. Please enter a number.</p>");
            return;
        }

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/todolistdb","root","admin");
                PreparedStatement ps = con.prepareStatement(
                    // DELETE query must include both task_id and user_id for security
                    "DELETE FROM tasks WHERE task_id=? AND user_id=?")
            ) {
                ps.setInt(1, id);
                ps.setInt(2, currentUserId); // Restrict deletion to the logged-in user's tasks


                int row = ps.executeUpdate();

                if(row > 0)
                    out.println("<p class='success'>Task ID " + id + " deleted successfully!</p>");
                else
                    out.println("<p class='error'>Deletion failed. Task ID " + id + " not found or does not belong to you.</p>");

            }

        }catch(Exception e){
            out.println("<p class='error'>A database error occurred: " + e.getMessage() + "</p>");
        }
    }
    %>

</div>
</body>
</html>