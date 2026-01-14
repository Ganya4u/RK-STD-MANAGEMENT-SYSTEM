<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>

<style>
    body {
        margin: 0;
        height: 100vh;
        font-family: Arial, sans-serif;

        /* Background image same as home page */
        background: url("images/njz.jpg");
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;

        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        background-color: rgba(255, 255, 255, 0.25); /* slightly transparent */
        padding: 25px 30px;
        width: 350px;
        text-align: center;
        border-radius: 12px;
        animation: fadeIn 1s ease-in;
        box-shadow: 0 8px 20px rgba(0,0,0,0.25);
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

    input[type="text"], input[type="email"] {
        width: 90%;
        padding: 10px;
        margin: 10px 0;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
    }

    input[type="submit"], a {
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
        border: none;
        cursor: pointer;
    }

    input[type="submit"]:hover, a:hover {
        transform: scale(1.05);
        box-shadow: 0 6px 15px rgba(0,0,0,0.5);
    }
</style>
</head>

<body>

<div class="container">
    <h1>Add Student</h1>
   
    

    <form action="AddStudent" method="post">
        <input type="text" name="name" placeholder="Student Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="course" placeholder="Course" required>
        <input type="text" name="phone" placeholder="Phone Number" required>

        <input type="submit" value="Add Student">
    </form>

    <a href="index.jsp">⬅ Back to Home</a>
</div>

</body>
</html>
