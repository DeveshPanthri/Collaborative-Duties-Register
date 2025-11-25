<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Scribe Registration</title>
    <link rel="stylesheet" href="style.css">
    <style>
        /* Ensure the register page uses the full page structure but hides the complex sidebar elements */
        body {
            max-width: none;
            padding: 0;
            margin: 0;
            display: flex;
            min-height: 100vh;
            background-color: #f7f9fc;
        }
        .main-content {
            flex-grow: 1;
            padding: 60px 30px; /* Center content vertically */
            background-color: #ffffff;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }
        .register-card {
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
            background-color: #ffffff;
        }
        .register-card h2 {
            border-bottom: 2px solid #007a33;
            padding-bottom: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
    </style>
</head>
<body>

<!-- Minimal Sidebar Placeholder (Visual consistency) -->
<div class="sidebar">
    <h1>Task Manager</h1>
    <p style="font-size: 0.85em; color: #555; margin-top: 50px;">
        Register your new account.
    </p>
</div>

<!-- MAIN CONTENT AREA -->
<div class="main-content">
    <div class="register-card">
        <h2>Register a New Scribe</h2>

        <form method="post">
            Full Name: <input type="text" name="full_name" required><br>
            Username: <input type="text" name="username" required><br>
            Password: <input type="password" name="password" required><br>
            <button type="submit">Register</button>
        </form>

        <p style="margin-top: 25px;"><a href="login.jsp" style="color: #007a33; text-decoration: none; font-weight: bold;">Already have an account? Login Here.</a></p>

        <%
        if(request.getMethod().equalsIgnoreCase("POST")){
            String fullName = request.getParameter("full_name");
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            if (fullName == null || fullName.isEmpty() || username == null || username.isEmpty() || password == null || password.isEmpty()) {
                out.println("<p class='error'>All fields are required for registration.</p>");
                return;
            }

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");

                try (Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/todolistdb","root","admin");
                    PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO users(username, password, full_name) VALUES(?,?,?)")
                ) {
                    ps.setString(1, username);
                    ps.setString(2, password);
                    ps.setString(3, fullName);

                    ps.executeUpdate();

                    out.println("<p class='success'>Registration successful! You may now <a href='login.jsp'>login</a>.</p>");

                }

            }catch(SQLIntegrityConstraintViolationException e){
                // Catches error if username is already in use (unique constraint)
                out.println("<p class='error'>Registration failed: The username **" + username + "** is already taken. Please choose another.</p>");
            }catch(Exception e){
                out.println("<p class='error'>A database error occurred during registration: " + e.getMessage() + "</p>");
            }
        }
        %>
    </div>
</div>
</body>
</html>