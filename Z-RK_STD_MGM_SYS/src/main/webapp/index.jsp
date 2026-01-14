<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>

<style>
    body {
        margin: 0;
        height: 100vh;
        font-family: Arial, sans-serif;

        /* Full background image */
        background: url("images/njz.jpg");
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;

        display: flex;
        justify-content: center;
        align-items: center;
    }

    /* Slightly transparent container */
    .container {
        background-color: rgba(255, 255, 255, 0.25); /* slight white background */
        padding: 25px 30px;
        width: 320px;
        text-align: center;
        border-radius: 12px;
        animation: fadeIn 1s ease-in;
        box-shadow: 0 8px 20px rgba(0,0,0,0.25); /* subtle shadow to separate from image */
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(15px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    h1 {
        
        
    color: #ffffff; /* white text for contrast */
    font-size: 30px; /* bigger font */
    font-weight: 700; /* bold */
    margin-bottom: 25px;
    text-shadow: 2px 2px 8px rgba(0,0,0,0.8); /* stronger shadow for readability */
    letter-spacing: 1px; /* slightly spaced letters for elegance */
    background-color: rgba(0,0,0,0.2); /* subtle semi-transparent box behind text */
    padding: 10px 20px;
    border-radius: 8px;
    display: inline-block;
    }

    a {
        display: block;
        margin: 12px auto;
        padding: 12px;
        width: 180px;
        text-decoration: none;
        color: white;
        background: linear-gradient(135deg, #60a5fa, #3b82f6);
        border-radius: 25px;
        font-size: 14px;
        transition: all 0.3s ease;
        box-shadow: 0 4px 10px rgba(0,0,0,0.4);
    }

    a:hover {
        transform: scale(1.05);
        box-shadow: 0 6px 15px rgba(0,0,0,0.5);
    }
    
   
}
</style>
</head>

<body>

<div class="container">
    <h1>RK Student Management System</h1>
     <%
String succ = request.getParameter("succ");
String err  = request.getParameter("err");

if (succ != null) {
%>
    <div style="
        background-color: #d1fae5;
        color: #065f46;
        padding: 12px;
        margin: 15px auto;
        width: 320px;
        text-align: center;
        border-radius: 8px;
        font-weight: bold;">
        ✅ <%= succ %>
    </div>
<%
}

if (err != null) {
%>
    <div style="
        background-color: #fee2e2;
        color: #991b1b;
        padding: 12px;
        margin: 15px auto;
        width: 320px;
        text-align: center;
        border-radius: 8px;
        font-weight: bold;">
        ❌ <%= err %>
    </div>
<%
}
%>
    

    <a href="addStudent.jsp">➕ Add Student</a>
    <a href="ListStudents">📋 View Students</a>
</div>

</body>
</html>
