<%
    // doctor is going to login patient desk
%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.*, javax.servlet.http.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor → Patient Desk | Send OTP</title>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <!-- 🌟 BEAUTIFUL UI (Same Color Theme) -->
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(120deg, #d1e9ff, #f0faff);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .card {
            background: white;
            width: 400px;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 12px 28px rgba(0,0,0,0.12);
            text-align: center;
        }

        h2 {
            margin-top: 0;
            margin-bottom: 25px;
            color: #007acc;
            font-size: 24px;
            letter-spacing: 0.5px;
        }

        .input-group {
            display: flex;
            justify-content: center;
            margin-bottom: 20px;
            border: 1px solid #bcd7f5;
            border-radius: 10px;
            overflow: hidden;
            background: #f8fbff;
        }

        .input-group input {
            padding: 12px;
            font-size: 16px;
            border: none;
            outline: none;
            width: 65%;
            background: transparent;
        }

        .input-group span {
            background: #eaf3ff;
            padding: 12px 15px;
            color: #444;
            font-size: 15px;
            border-left: 1px solid #bcd7f5;
        }

        .btn {
            background: #007acc;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
            width: 100%;
        }

        .btn:hover {
            background: #006bb3;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        }

        .note {
            margin-top: 15px;
            font-size: 14px;
            color: #666;
        }
    </style>
</head>

<body>

<div class="card">

    <h2>Enter Patient Gmail Username</h2>

    <form action="SendOTP" method="post" onsubmit="return appendGmail()">

        <div class="input-group">
            <input type="text" id="emailUser" name="emailUser" required placeholder="Gmail username">
            <span>@gmail.com</span>
        </div>

        <input type="hidden" name="email" id="userEmail">

        <button type="submit" class="btn">Send OTP</button>
    </form>

    <div class="note">
        Enter only the username, domain will be added automatically.
    </div>

</div>


<!-- Append Gmail Logic -->
<script>
    function appendGmail() {
        const userPart = document.getElementById("emailUser").value.trim();

        if (userPart === "") {
            Swal.fire("Enter Email!", "Email field cannot be empty.", "warning");
            return false;
        }

        if (!/^[A-Za-z0-9._]+$/.test(userPart)) {
            Swal.fire("Invalid Format!", "Only letters, numbers, dot, underscore allowed.", "error");
            return false;
        }

        document.getElementById("userEmail").value = userPart + "@gmail.com";
        return true;
    }
</script>


<!-- SweetAlert Status -->
<%
    String status = (String) request.getAttribute("status");
    if (status != null) {
%>

<script>
    Swal.fire({
        title: "<%= status.equals("success") ? "OTP Sent!" : "Error" %>",
        text: "<%= 
                status.equals("success") ? "Check the patient's email." :
                status.equals("emailNotFound") ? "Email not registered." :
                status.equals("errorSending") ? "Failed to send OTP." :
                "Database error. Try again."
              %>",
        icon: "<%= status.equals("success") ? "success" : "error" %>"
    }).then(() => {
        <% if ("success".equals(status)) { %>
            window.location.href = "EnterOTP.jsp";
        <% } %>
    });
</script>

<% } %>

</body>
</html>
