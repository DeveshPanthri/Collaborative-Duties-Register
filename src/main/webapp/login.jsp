<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Scribe Login</title>
    <link rel="stylesheet" href="style.css">
    <style>
        /* Ensure the login page uses the full page structure but hides the complex sidebar elements */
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
        .login-card {
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
            background-color: #ffffff;
        }
        .login-card h2 {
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
        Please log in to continue.
    </p>
</div>

<!-- MAIN CONTENT AREA -->
<div class="main-content">
    <div class="login-card">
        <h2>Login to The Register</h2>

        <form method="post">
            Username: <input type="text" name="username" required><br>
            Password: <input type="password" name="password" required><br>
            <button type="submit">Login</button>
        </form>

        <p style="margin-top: 25px;"><a href="register.jsp" style="color: #007a33; text-decoration: none; font-weight: bold;">Need an account? Register Here.</a></p>

        <%
        if(request.getMethod().equalsIgnoreCase("POST")){
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
                out.println("<p class='error'>Username and Password are required.</p>");
                return;
            }

            try{
                Class.forName("com.mysql.cj.jdbc.Driver");

                try (Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/todolistdb","root","admin");
                    PreparedStatement ps = con.prepareStatement(
                        "SELECT user_id, full_name FROM users WHERE username=? AND password=?")
                ) {
                    ps.setString(1, username);
                    ps.setString(2, password);

                    ResultSet rs = ps.executeQuery();

                    if(rs.next()){
                        // Authentication SUCCESSFUL: Store user info in session
                        session.setAttribute("user_id", rs.getInt("user_id"));
                        session.setAttribute("username", username);
                        session.setAttribute("full_name", rs.getString("full_name"));

                        // Redirect to the main index page
                        response.sendRedirect("index.jsp");
                        return;
                    } else {
                        out.println("<p class='error'>Login Failed. Invalid username or password.</p>");
                    }

                }

            }catch(Exception e){
                out.println("<p class='error'>A database error occurred during login: " + e.getMessage() + "</p>");
            }
        }
        %>
    </div>
</div>
</body>
</html>