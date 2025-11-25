<%@ page import="java.sql.*" %>
<%!
    // This scriptlet variable is used to determine if the current link is active.
    // It must be set by the including page (e.g., list_tasks.jsp sets activePage = "list_tasks").
    String activePage = "";
    String currentUserName = "";
    String currentFullName = "";
%>
<%
    // This is defined by security_guard.jsp, included right before this file.
    if (session.getAttribute("username") != null) {
        currentUserName = (String)session.getAttribute("username");
        currentFullName = (String)session.getAttribute("full_name");
    }
%>

<div class="sidebar">
    <h1>Task Manager</h1>

    <p style="font-size: 0.85em; color: #555;">
        Welcome, <%= currentUserName %>.<br>
        <a href="logout.jsp" style="color: #cc0000; font-weight: bold; margin-right: 0; font-size: 1em; display: inline;">[Logout]</a>
    </p>

    <div class="menu">
        <a href="index.jsp" class="<%= activePage.equals("index") ? "active" : "" %>" style="color: #007a33;">Dashboard (Home)</a>
        <a href="add_task.jsp" class="<%= activePage.equals("add_task") ? "active" : "" %>" style="color: #007a33;">Enter New Duty</a>
        <a href="list_tasks.jsp" class="<%= activePage.equals("list_tasks") ? "active" : "" %>" style="color: #007a33;">View My Duties</a>
        <a href="delete_task.jsp" class="<%= activePage.equals("delete_task") ? "active" : "" %>" style="color: #007a33;">Excommunicate Record</a>

        <!-- Group View link emphasized as a separate list item -->
        <a href="list_all_tasks.jsp" class="<%= activePage.equals("list_all_tasks") ? "active group-link" : "group-link" %>">View ALL Scribes' Duties</a>
    </div>

</div>