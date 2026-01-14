<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.stud.controllers.models.Student" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: url("images/njz.jpg") no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .container {
        background-color: rgba(255,255,255,0.85);
        padding: 25px 30px;
        border-radius: 12px;
        width: 400px;
        text-align: center;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }
    table, th, td {
        border: 1px solid #ccc;
    }
    th, td {
        padding: 8px;
        text-align: left;
    }
    th {
        background-color: #3b82f6;
        color: white;
    }
    a {
        display: block;
        margin-top: 20px;
        color: white;
        background-color: #60a5fa;
        text-decoration: none;
        padding: 10px;
        border-radius: 8px;
    }
</style>
</head>
<body>
<div class="container">
    <h2>All Students</h2>

    <%
        List<Student> students = (List<Student>) request.getAttribute("students");
        if (students == null || students.isEmpty()) {
    %>
        <p>No students found.</p>
    <%
        } else {
    %>
    <table>
        <tr>
            <th>Name</th>
            <th>Phone</th>
        </tr>
        <%
            for (Student s : students) {
        %>
        <tr>
            <td><%= s.getName() %></td>
            <td><%= s.getPhone() %></td>
        </tr>
        <%
            }
        %>
    </table>
    <%
        }
    %>

    <a href="index.jsp">⬅ Back to Home</a>
</div>
</body>
</html>
