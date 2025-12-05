    <%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Enter OTP</title>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                background: linear-gradient(120deg,#d1e9ff,#f0faff);
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }

            .otp-card {
                background: #ffffff;
                width: 380px;
                padding: 35px 30px;
                border-radius: 14px;
                text-align: center;
                box-shadow: 0 8px 18px rgba(0,0,0,0.15);
                animation: fadeIn 0.6s ease-in-out;
            }

            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(10px); }
                to   { opacity: 1; transform: translateY(0); }
            }

            h2 {
                color: #007acc;
                margin-bottom: 20px;
                font-size: 24px;
            }

            .otp-input {
                letter-spacing: 8px;
                text-align: center;
                font-size: 22px;
                padding: 12px;
                width: 220px;
                border: 2px solid #c5dfff;
                border-radius: 10px;
                font-weight: bold;
                outline: none;
            }

            .otp-input:focus {
                border-color: #007acc;
                box-shadow: 0 0 8px rgba(0,122,204,0.3);
            }

            .btn {
                background: #007acc;
                color: white;
                padding: 12px 22px;
                border: none;
                border-radius: 8px;
                font-size: 15px;
                cursor: pointer;
                margin-top: 18px;
                width: 80%;
                transition: 0.2s;
            }

            .btn:hover {
                background: #005fa3;
            }

            #timer {
                font-size: 15px;
                margin-top: 15px;
                color: #007acc;
                font-weight: bold;
            }

            #resendBtn {
                margin-top: 10px;
                background: #e8f3ff;
                border: 1px solid #b6d6ff;
                padding: 8px 20px;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
            }

            #resendBtn:disabled {
                opacity: 0.5;
                cursor: not-allowed;
            }
        </style>
    </head>

    <body>

    <div class="otp-card">
        <h2>Enter OTP</h2>

        <form action="VerifyOTP" method="post" onsubmit="return validateOTP()">
            <input type="text" id="otp" name="otp" maxlength="6" class="otp-input" placeholder="••••••" required>
            <br>
            <button type="submit" class="btn">Verify OTP</button>
        </form>

        <p id="timer">Time remaining: 60 seconds</p>

        <button id="resendBtn" onclick="resendOTP()" disabled>Resend OTP</button>
    </div>


    <script>
        var countdown = 60;
        var timerEl = document.getElementById("timer");
        var resendBtn = document.getElementById("resendBtn");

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

        function validateOTP() {
            var otp = document.getElementById("otp").value.trim();
            if (!/^\d{6}$/.test(otp)) {
                Swal.fire("Invalid OTP", "OTP must be exactly 6 digits.", "error");
                return false;
            }
            return true;
        }

                    function resendOTP() {
            fetch("SendOTP", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: "resend=true"
            })
            .then(res => res.text())
            .then(data => {

                if (data === "resent") {
                    Swal.fire("OTP Resent!", "Check patient's email again.", "success");
                } else {
                    Swal.fire("Error", "Failed to resend OTP.", "error");
                }

                let btn = document.getElementById("resendBtn");
                let timer = document.getElementById("timer");
                let timeLeft = 60;

                btn.disabled = true;

                let countdown = setInterval(() => {
                    if (timeLeft > 0) {
                        timer.innerHTML = "Resend available in " + timeLeft + "s";
                        timeLeft--;
                    } else {
                        clearInterval(countdown);
                        btn.disabled = false;
                        timer.innerHTML = "You can resend now.";
                    }
                }, 1000);

            })
            .catch(err => {
                Swal.fire("Error", "Something went wrong.", "error");
            });
        }
    </script>


    <%
        String verifyStatus = (String) request.getAttribute("verifyStatus");
        if (verifyStatus != null) {
    %>
    <script>
        Swal.fire({
            title: "<%= verifyStatus.equals("success") ? "OTP Verified!" : "Verification Failed" %>",
            text: "<%= verifyStatus.equals("success") ? "Redirecting..." :
                       verifyStatus.equals("expired") ? "OTP expired. Please resend." :
                       "Invalid OTP. Please try again." %>",
            icon: "<%= verifyStatus.equals("success") ? "success" : "error" %>"
        }).then(() => {
            <% if ("success".equals(verifyStatus)) { %>
                window.location.href = "viewReports.jsp?from=doctor&patientmail=<%= session.getAttribute("patientmail") %>";
            <% } %>
        });
    </script>
    <% } %>

    </body>
    </html>
