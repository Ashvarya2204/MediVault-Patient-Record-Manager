<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Password</title>

    <!-- Font Awesome for eye icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- SweetAlert -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to bottom right, #e0f7fa);
            margin: 0;
            padding: 40px;
            color: #333;
        }

        table {
            background-color: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin: auto;
        }

        .required {
            font-weight: bold;
            color: #0277bd;
        }

        .password-container {
            position: relative;
        }

        .password-container input[type="password"],
        .password-container input[type="text"] {
            padding-right: 35px;
            padding: 10px;
            width: 250px;
            border-radius: 6px;
            border: 1px solid #90caf9;
        }

        .toggle-password {
            position: absolute;
            top: 50%;
            right: 10px;
            transform: translateY(-50%);
            cursor: pointer;
            color: #0288d1;
        }

        .show-password-text {
            font-size: 12px;
            color: #0288d1;
            cursor: pointer;
            margin-top: 5px;
            display: inline-block;
        }

        .btn-submit {
            background-color: #4fc3f7;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            color: white;
            cursor: pointer;
            font-weight: bold;
        }

        .btn-submit:hover {
            background-color: #039be5;
        }
    </style>
</head>
<body>
<%
               String email = (String) session.getAttribute("userEmail");
               System.out.print("emailupdate="+email);
               String usertype = (String) session.getAttribute("user_type");
               System.out.println("Usertypeupdate:"+usertype);  
%>

<form action="UpdatePassword" method="post" onsubmit="return validateForm();">
    <table>
        <tr>
            <td><span class="required">Password:</span></td>
            <td>
                <div class="password-container">
                    <input type="password" name="password" id="password" required
                           pattern="(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}"
                           title="Min 8 characters, 1 uppercase, 1 lowercase, 1 number, 1 special character.">
                    <i class="fa fa-eye toggle-password" id="eyeIcon1"></i>
                </div>
                <span class="show-password-text" id="showLabel1">Show Password</span>
            </td>
        </tr>

        <tr>
            <td><span class="required">Confirm Password:</span></td>
            <td>
                <div class="password-container">
                    <input type="password" name="password1" id="password1" required>
                    <i class="fa fa-eye toggle-password" id="eyeIcon2"></i>
                </div>
                <span class="show-password-text" id="showLabel2">Show Password</span>
            </td>
        </tr>

        <tr>
            <td></td>
            <td style="padding-top: 20px;">
                <input type="submit" class="btn-submit" value="Submit">
                <input type="reset" class="btn-submit" value="Clear" style="margin-left: 15px;">
            </td>
        </tr>
    </table>
</form>
    <%
    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    session.removeAttribute("message");
    session.removeAttribute("messageType");
%>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <% if (message != null) { %>
        <script>
            Swal.fire({
                icon: '<%= "success".equals(messageType) ? "success" : "error" %>',
                title: '<%= message %>',
                confirmButtonText: "OK"
            })..then(() => {
                    <% if ("success".equals(messageType)) { %>
                        window.location.href = "Login.jsp";
                     <% } %>
                });
            </script>
            <% } %>
            <script>
  
    // Toggle visibility
        function togglePasswordVisibility(inputId, eyeId, labelId) {
        const passwordInput = document.getElementById(inputId);
        const eyeIcon = document.getElementById(eyeId);
        const showLabel = document.getElementById(labelId);

        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            eyeIcon.classList.replace('fa-eye', 'fa-eye-slash');
            showLabel.textContent = 'Hide Password';
        } else {
            passwordInput.type = 'password';
            eyeIcon.classList.replace('fa-eye-slash', 'fa-eye');
            showLabel.textContent = 'Show Password';
        }
    }

    // Attach events
    document.getElementById('eyeIcon1').addEventListener('click', () => {
        togglePasswordVisibility('password', 'eyeIcon1', 'showLabel1');
    });

    document.getElementById('showLabel1').addEventListener('click', () => {
        togglePasswordVisibility('password', 'eyeIcon1', 'showLabel1');
    });

    document.getElementById('eyeIcon2').addEventListener('click', () => {
        togglePasswordVisibility('password1', 'eyeIcon2', 'showLabel2');
    });

    document.getElementById('showLabel2').addEventListener('click', () => {
        togglePasswordVisibility('password1', 'eyeIcon2', 'showLabel2');
    });

    // Form validation
    function validateForm() {
        const password = document.getElementById("password").value;
        const confirmPassword = document.getElementById("password1").value;

        const pattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$/;

        if (password !== confirmPassword) {
            Swal.fire("Error", "Passwords do not match!", "error");
            return false;
        }

        if (!pattern.test(password)) {
            Swal.fire({
                icon: 'error',
                title: 'Weak Password',
                html: 'Password must have:<br>• Min 4 characters<br>• 1 uppercase<br>• 1 lowercase<br>• 1 digit<br>• 1 special character',
                confirmButtonColor: '#0288d1'
            });
            return false;
        }

        return true;
    }
</script>
</body>
</html>
