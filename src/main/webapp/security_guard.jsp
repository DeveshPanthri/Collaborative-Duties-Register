<%
    // Check if the user ID is stored in the session
    // This value is is set in login.jsp upon successful authentication.
    if (session.getAttribute("user_id") == null) {
        // If the session attribute is missing, the user is not logged in.
        // Redirect them immediately to the login page.
        response.sendRedirect("login.jsp");
        return; // Stop execution of the current page
    }

    // If execution reaches this point, the user is authenticated.
    // Define logged-in user variables for easy use in other JSPs
    int currentUserId = (Integer)session.getAttribute("user_id");
    String currentUsername = (String)session.getAttribute("username");
    // Also retrieve the full name for the welcome message
    String currentFullName = (String)session.getAttribute("full_name");
%>