<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Enter OTP</title>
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

        input[type="text"] {
            padding: 10px;
            width: 200px;
            border: 1px solid #ccc;
            border-radius: 6px;
            margin-bottom: 20px;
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
        }

        input[type="submit"]:hover {
            background-color: #005f99;
        }
    </style>
    
</head>
<body>
        <h2>Enter OTP</h2>

        <form action="PassVerifyOTP" method="post">
            <input type="text" name="otp" placeholder="Enter your OTP" required>
            <input type="submit" value="Verify OTP">
        </form>

        <p id="timer" style="margin-top: 10px; font-size: 14px; color: #007acc;">Time remaining: 60 seconds</p>
        <button id="resendBtn" onclick="resendOTP()" disabled style="margin-top: 10px;">Resend OTP</button>

   
            <% String otpStatus = (String) request.getAttribute("otpStatus"); 
               System.out.println("otpStatus="+otpStatus);
               String email = (String) session.getAttribute("userEmail");
               System.out.print("emailentre="+email);
               String usertype = (String) session.getAttribute("user_type");
               System.out.println("Usertypeenter:"+usertype);%>
            <% if (otpStatus != null) { %>
            <script>
            Swal.fire({
                title: "<%= otpStatus.equals("OTP Verified") ? "Success!" : "Invalid OTP" %>",
                text: "<%= otpStatus %>",
                icon: "<%= otpStatus.equals("OTP Verified") ? "success" : "OTP Verfiyed" %>",
                confirmButtonText: "OK"
            }).then(() => {
                <% if ("OTP Verified".equals(otpStatus)) { %>
                    window.location.href = "updatepassword.jsp";
                <% } %>
            });
            </script>
            <% } %>
           <script>
            var countdown = 60; // seconds
            var timerEl = document.getElementById('timer');
            var resendBtn = document.getElementById('resendBtn');

            var interval = setInterval(function () {
                if (countdown > 0) {
                    timerEl.textContent = "Time remaining: " + countdown + " seconds";
                    countdown--;
                } else {
                    timerEl.textContent = "OTP expired. Please resend.";
                    resendBtn.disabled = false;
                    clearInterval(interval);
                }
            }, 1000);

            // ✅ WORKING resendOTP FUNCTION
            function resendOTP() {
                resendBtn.disabled = true;
                countdown = 60;
                timerEl.textContent = "Resending OTP...";

                fetch("PasswordOTP", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: "ajax=true&userEmail=" + encodeURIComponent("<%= email %>")
                })
                .then(response => response.text())
                .then(data => {
                    Swal.fire({
                        icon: 'success',
                        title: 'OTP Resent!',
                        text: 'A new OTP has been sent to your email.'
                    });

                    // Restart the timer
                    var resendInterval = setInterval(function () {
                        if (countdown > 0) {
                            timerEl.textContent = "Time remaining: " + countdown + " seconds";
                            countdown--;
                        } else {
                            timerEl.textContent = "OTP expired. Please resend.";
                            resendBtn.disabled = false;
                            clearInterval(resendInterval);
                        }
                    }, 1000);
                })
                .catch(error => {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Could not resend OTP. Try again later.'
                    });
                    console.error("Resend error:", error);
                });
            }
      </script>
</body>
</html>
