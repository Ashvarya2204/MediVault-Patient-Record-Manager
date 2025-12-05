//this page will be used for forget password or update password opt sending only


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forgot Password - Send OTP</title>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(120deg, #d1e9ff, #f0faff);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }

        h2 {
            color: #007acc;
            margin-bottom: 20px;
        }

        form {
            background-color: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .email-container {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }

        .email-container input[type="text"] {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px 0 0 6px;
            outline: none;
            font-size: 16px;
        }

        .email-container span {
            background-color: #f0f0f0;
            padding: 10px;
            border: 1px solid #ccc;
            border-left: none;
            border-radius: 0 6px 6px 0;
            font-size: 16px;
        }

        input[type="submit"] {
            background-color: #007acc;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #005f99;
        }
    </style>
</head>
<body>
    <h2></h2>
    <form action="PasswordOTP" method="post" onsubmit="return appendGmail()">
        <div class="email-container">
            <input type="text" id="emailUser" required placeholder="Enter Gmail Here">
            <span>@gmail.com</span>
        </div>
        <input type="hidden" name="userEmail" id="userEmail">
        <input type="submit" value="Send OTP">
    </form>

    <script>
        function appendGmail() {
            const userPart = document.getElementById('emailUser').value.trim();
            const fullEmail = userPart + "@gmail.com";
            document.getElementById('userEmail').value = fullEmail;
            return true;
        }
    </script>

    <%-- SweetAlert feedback based on status --%>
    <%
        String status = (String) request.getAttribute("status");
        System.out.print("stautspass="+status);
        String usertype = (String) session.getAttribute("user_type");
        System.out.print("usertypepass="+usertype);
        String email=request.getParameter("userEmail");
        System.out.print("emailpass="+email);

    %>
     <script>

            <% if (status != null) { %>
                Swal.fire({
                    title: "<%= status.equals("success") ? "OTP Sent Successfully!" : "Error" %>",
                    text: "<%= 
                        status.equals("success") ? "Please check your email." : 
                        status.equals("emailNotFound") ? "Email not found. Try again." : 
                        status.equals("errorSending") ? "Error sending email. Try later." : 
                        status.equals("dbError") ? "Database error occurred!" : 
                        "Unknown error." 
                    %>",
                    icon: "<%= status.equals("success") ? "success" : "error" %>",
                    confirmButtonText: "OK"
                }).then(() => {
                    <% if ("success".equals(status)) { %>
                        window.location.href = "PassEnterOPT.jsp";
                    <% } %>
                });
                </script>
            <% } %>
      <script>
            function resendOTP() {
                fetch('PasswordOTP', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: 'ajax=true'
                })
                .then(function(response) {
                    return response.text();
                })
                .then(function(data) {
                    Swal.fire({
                        icon: 'success',
                        title: 'OTP Resent!',
                        text: 'Check your email again.'
                    });

                    var resendBtn = document.getElementById("resendBtn");
                    var timerEl = document.getElementById("timer");
                    var countdown = 60;

                    resendBtn.disabled = true;
                    var interval = setInterval(function() {
                        if (countdown > 0) {
                            timerEl.textContent = "Time remaining: " + countdown + " seconds";
                            countdown--;
                        } else {
                            timerEl.textContent = "OTP expired. Please resend.";
                            resendBtn.disabled = false;
                            clearInterval(interval);
                        }
                    }, 1000);
                })
                .catch(function(error) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Resend Failed',
                        text: 'Please try again later.'
                    });
                    console.error("Resend error:", error);
                });
            }
        </script>  
</body>
</html>
