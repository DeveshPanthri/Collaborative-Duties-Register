<%
    // Invalidate the current session, removing all user data (user_id, username, etc.)
    session.invalidate();
%>
<html>
<head>
    <title>Logged Out</title>
    <link rel="stylesheet" href="style.css">
    <!-- Auto-redirects the user to login.jsp after 3 seconds -->
    <meta http-equiv="refresh" content="3;url=login.jsp" />
    <style>
        /* Ensures the logout page uses the full page structure but hides the complex sidebar elements */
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
            text-align: center;
        }
        .logout-message {
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
            background-color: #ffffff;
        }
        .logout-message h2 {
            border-bottom: 2px solid #007a33;
            padding-bottom: 15px;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>

<!-- Minimal Sidebar Placeholder (Visual consistency) -->
<div class="sidebar">
    <h1>Task Manager</h1>
    <p style="font-size: 0.85em; color: #555; margin-top: 50px;">
        Session ended.
    </p>
</div>

<!-- MAIN CONTENT AREA -->
<div class="main-content">
    <div class="logout-message">
        <h2>Logged Out Successfully</h2>

        <p class='success'>You have been signed out. Redirecting to the login page...</p>

        <p style="margin-top: 25px;"><a href="login.jsp" style="color: #007a33; text-decoration: none; font-weight: bold;">Click here to log in immediately.</a></p>
    </div>
</div>

</body>
</html>