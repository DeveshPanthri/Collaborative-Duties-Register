<%@ page import="java.sql.*" %>
<%@ include file="security_guard.jsp" %>
<% String activePage = "index"; // Set active page for sidebar highlight %>
<%@ include file="sidebar.jsp" %>
<html>
<head>
    <title>The Scribe's Register</title>
    <link rel="stylesheet" href="style.css">
    <style>
        /* Note: Most summary-box styles are in style.css, but inline styles are used
           here for specific layout definition in this single file template. */

        /* --- LAYOUT STYLES --- */
        body {
            /* Reset body width for full page layout */
            max-width: none;
            padding: 0;
            margin: 0;
            display: flex; /* Use flex to manage sidebar */
            min-height: 100vh;
            background-color: #f7f9fc; /* Light background for the overall page */
        }

        .main-content {
            flex-grow: 1;
            padding: 30px;
            background-color: #ffffff; /* White background for main area */
        }

        /* --- SUMMARY BOX (CONTENT) STYLES - Duplicated here to ensure styling when CSS file might be missing --- */
        .summary-box {
            border: 2px solid #007a33;
            padding: 25px;
            margin-top: 40px;
            border-radius: 8px;
            background-color: #e6f2e6;
            color: #333333;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            font-style: normal;
        }
        .summary-box h3 {
            color: #007a33;
            margin-top: 0;
            border-bottom: 1px solid #b3d9b3;
            padding-bottom: 10px;
        }
        .task-count {
            font-size: 3em;
            font-weight: bold;
            color: #007a33;
            display: block;
            margin-top: 10px;
            text-align: center;
        }

        /* General page elements */
        h1 {
            border-bottom: none;
            margin-bottom: 5px;
        }
        p {
            margin-bottom: 20px;
        }

    </style>
</head>
<body>

<!-- SIDEBAR IS INCLUDED VIA sidebar.jsp -->

<!-- MAIN CONTENT AREA -->
<div class="main-content">

    <h2>My Overview</h2>

<%
    // --- JDBC Block to Fetch User's Pending Task Count ---
    int totalPending = 0;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        try (Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/todolistdb","root","admin");
            PreparedStatement ps = con.prepareStatement(
                "SELECT COUNT(task_id) AS pending_count FROM tasks WHERE is_completed = FALSE AND user_id = ?")
        ) {
            ps.setInt(1, currentUserId); // Filter by the logged-in user's ID
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                totalPending = rs.getInt("pending_count");
            }
        }
    } catch (Exception e) {
        // Graceful error display if the database connection fails
        out.println("<div class='error'>Database Error: " + e.getMessage() + "</div>");
    }
%>

    <div class="summary-box">
        <h3>Outstanding Edicts for <%= currentFullName %></h3>
        <p>There are exactly **<%= totalPending %>** duties currently recorded in your log as UNFULFILLED.</p>
        <span class="task-count"><%= totalPending %></span>
    </div>

    <!-- The Quick Access section has been removed as requested. -->

</div>

</body>
</html>