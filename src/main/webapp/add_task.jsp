<%@ page import="java.sql.*" %>
<%@ include file="security_guard.jsp" %>
<% String activePage = "add_task"; // Set active page for sidebar highlight %>
<%@ include file="sidebar.jsp" %>
<html>
<head>
    <title>Add Task</title>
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

    <h2>Add New Task for **<%= currentFullName %>**</h2>

    <p class="back-link"><a href="index.jsp">Back to Main Menu</a></p>

    <form method="post">
        Task Description: <input type="text" name="description" required><br>
        Due Date: <input type="date" name="due_date"><br>
        <button type="submit">Save Task</button>
    </form>

<%
if(request.getMethod().equalsIgnoreCase("POST")){
    String description = request.getParameter("description");
    String dueDate = request.getParameter("due_date");

    // Set dueDate to NULL if the input field was left empty
    if(dueDate == null || dueDate.trim().isEmpty()){
        dueDate = null;
    }

    try{
        // 1. Load the JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // 2. Use try-with-resources for automatic resource closing
        try (Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/todolistdb","root","admin");
            // 3. Use PreparedStatement and include user_id in the INSERT query
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO tasks(description, due_date, user_id) VALUES(?,?,?)")
        ) {
            ps.setString(1, description);
            ps.setString(2, dueDate);
            ps.setInt(3, currentUserId); // Assign task to the current logged-in user

            int row = ps.executeUpdate();

            if(row > 0)
                out.println("<p class='success'>Task assigned to you successfully!</p>");
            else
                out.println("<p class='error'>Failed to assign task.</p>");

        }

    }catch(Exception e){
        out.println("<p class='error'>A database error occurred: " + e.getMessage() + "</p>");
    }
}
%>

</div>
</body>
</html>