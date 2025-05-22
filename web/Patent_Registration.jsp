<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Patient Registration Desk</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
        <style>
            /* Add the password container styles from doctor's form */
            .password-container {
                position: relative;
                margin-bottom: 5px;
            }
            
            .toggle-password {
                position: absolute;
                top: 50%;
                right: 10px;
                transform: translateY(-50%);
                cursor: pointer;
                color: #576696;
            }
            
            .show-password-text {
                color: #576696;
                cursor: pointer;
                font-size: 0.9rem;
                text-align: right;
                text-decoration: underline;
                display: block;
                margin-top: 5px;
            }

            /* Keep existing patient form styles */
            body {
                background: linear-gradient(rgba(230, 247, 255, 0.9), rgba(230, 247, 255, 0.9)),
                            url('photos/register.jpg');
                background-size: cover;
                background-repeat: no-repeat;
                background-attachment: fixed;
                margin: 0;
                padding: 20px;
                min-height: 100vh;
                font-family: 'Arial', sans-serif;
            }

            .form-container {
                background: rgba(255, 255, 255, 0.95);
                width: 550px;
                margin: 20px auto;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 0 20px rgba(0,0,0,0.1);
                border: 1px solid #ccefff;
            }

            h1 {
                color: #162731;
                text-align: center;
                margin-bottom: 25px;
                font-size: 1.8em;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            td {
                padding: 10px;
                vertical-align: middle;
            }

            input[type="text"],
            input[type="email"],
            input[type="tel"],
            input[type="password"],
            input[type="date"] {
                width: 100%;
                padding: 8px;
                border: 1px solid #d1e9ff;
                border-radius: 4px;
                box-sizing: border-box;
                background: #f5fbff;
                font-size: 14px;
            }

            input[type="radio"] {
                margin-right: 5px;
                transform: scale(1.1);
            }

            .btn-submit {
                background: #576696;
                color: white;
                padding: 10px 25px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                transition: background 0.3s ease;
                font-size: 14px;
            }

            .btn-submit:hover {
                background: #475577;
            }

            .required::after {
                content: "*";
                color: red;
                margin-left: 3px;
            }
            .tagline{
                 font-size: 1.3em;
                text-align: center;
                 margin-bottom: 25px;
            }
        </style>
    </head>
    <body>
        <a href="logout.jsp" style="float: right; text-decoration: none; color: #162731;">
            <h3>Sign out</h3>
        </a>
        
        <div class="form-container">
            <h1>Patient Registration Desk</h1>
            <div class="tagline">Join MediVault and manage your health records</div>
            <form action="PatientChecker1" method="post" onsubmit="return validateForm()">
                <table>
                    <tr>
                        <td><span class="required">Username:</span></td>
                        <td>
                            <input type="text" id="username" name="username" 
                                   onblur="validateUsernameFormat(this)" 
                                   oninput="this.classList.remove('validation-error')" 
                                   required>
                        </td>
                    </tr>
                    
                    <tr>
                        <td><span class="required">Patient Name:</span></td>
                        <td><input type="text" name="patientname" required></td>
                    </tr>
                    
                    <tr>
                        <td><label class="required">Email:</label></td>
                        <td><input type="email" id="patientmail" name="patientmail" 
                                   onblur="addEmailSuffix(this)" 
                                   value="<%= session.getAttribute("patientmail") != null ? session.getAttribute("patientmail") : "" %>" 
                                   required></td>
                    </tr>
                    
                    <tr>
                        <td><label class="required">Contact:</label></td>
                        <td><input type="tel" name="patientcontact" 
                                   oninput="formatPhone(this)" 
                                   maxlength="12" 
                                   value="<%= session.getAttribute("patientcontact") != null ? session.getAttribute("patientcontact") : "" %>" 
                                   required></td>
                    </tr>
                    
                    <tr>
                        <td><span class="required">Aadhaar:</span></td>
                        <td><input type="text" id="patientadhaar" name="patientadhaar" 
                                   oninput="formatAadhaar(this)" 
                                   onblur="checkField('aadhaar', 'patientadhaar')" 
                                   maxlength="14" 
                                   value="<%= session.getAttribute("patientadhaar") != null ? session.getAttribute("patientadhaar") : "" %>" 
                                   required></td>
                    </tr>
                    
                    <tr>
                        <td><span class="required">Gender:</span></td>
                        <td>
                            <input type="radio" id="Male" name="patientgen" value="Male" 
                                <%= "Male".equals(session.getAttribute("patientgen")) ? "checked" : "" %> required>
                            <label for="Male">Male</label>
                            <input type="radio" id="Female" name="patientgen" value="Female" 
                                <%= "Female".equals(session.getAttribute("patientgen")) ? "checked" : "" %>>
                            <label for="Female">Female</label>
                        </td>
                    </tr>
                    
                    <tr>
                        <td><span class="required">Date of Birth:</span></td>
                        <td><input type="date" name="patientdob" required></td>
                    </tr>
                    
                    <tr>
                        <td><span class="required">Blood Group:</span></td>
                        <td>
                            <select name="patientblood" style="width: 100%; padding: 8px; background: #f5fbff; border: 1px solid #d1e9ff;">
                                <option value="A+">A+</option>
                                <option value="A-">A-</option>
                                <option value="B+">B+</option>
                                <option value="B-">B-</option>
                                <option value="AB+">AB+</option>
                                <option value="AB-">AB-</option>
                            </select>
                        </td>
                    </tr>
                    
                    <tr>
                        <td><span class="required">Address:</span></td>
                        <td><input type="text" name="patientadd" required></td>
                    </tr>
                    
                  <tr>
                        <td><span class="required">Password:</span></td>
                        <td>
                            <div class="password-container">
                                <input type="password" name="password" id="password" required>
                                <i class="fa fa-eye toggle-password" id="eyeIcon"></i>
                            </div>
                            <span class="show-password-text" id="showLabel">Show Password</span>
                        </td>
                    </tr>

                    <tr>
                        <td><span class="required">Confirm Password:</span></td>
                        <td>
                            <div class="password-container">
                                <input type="password" name="password1" id="password1" required>
                                <i class="fa fa-eye toggle-password" id="eyeIcon1"></i>
                            </div>
                            <span class="show-password-text" id="showLabel1">Show Password</span>
                        </td>
                    </tr>

                    
                    <tr>
                        <td></td>
                        <td style="padding-top: 20px;">
                            <input type="submit" class="btn-submit" value="Register">
                            <input type="reset" class="btn-submit" value="Clear" style="margin-left: 15px;">
                        </td>
                    </tr>
                </table>
            </form>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script>
            // Password Toggle Functionality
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

            // Add event listeners for both password fields
            document.getElementById('eyeIcon').addEventListener('click', () => {
                togglePasswordVisibility('password', 'eyeIcon', 'showLabel');
            });
            document.getElementById('showLabel').addEventListener('click', () => {
                togglePasswordVisibility('password', 'eyeIcon', 'showLabel');
            });
            document.getElementById('eyeIcon1').addEventListener('click', () => {
                togglePasswordVisibility('password1', 'eyeIcon1', 'showLabel1');
            });
            document.getElementById('showLabel1').addEventListener('click', () => {
                togglePasswordVisibility('password1', 'eyeIcon1', 'showLabel1');
            });
            
            let usernameValidationInProgress = false;

            function validateUsername(username) {
                const regex = /^(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{3,}$/;
                return regex.test(username);
            }

            function validateUsernameFormat(input) {
                if (usernameValidationInProgress) return;
                usernameValidationInProgress = true;
                
                const username = input.value.trim();
                if (username === "") {
                    usernameValidationInProgress = false;
                    return true;
                }

                if (!validateUsername(username)) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Invalid Username Format',
                        html: 'Username must contain:<br>• Minimum 3 characters<br>• At least 1 uppercase letter<br>• At least 1 number<br>• At least 1 special character<br>Example: A1!',
                        confirmButtonColor: '#576696'
                    }).then(() => {
                        usernameValidationInProgress = false;
                        input.focus();
                    });
                    return false;
                }
                
                usernameValidationInProgress = false;
                return true;
            }

           function validateForm() 
           {
                const username = document.getElementById('username').value.trim();
                if (!validateUsername(username)) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Invalid Username Format',
                        html: 'Username must contain:<br>• Minimum 3 characters<br>• At least 1 uppercase letter<br>• At least 1 number<br>• At least 1 special character<br>Example: A1!',
                        confirmButtonColor: '#576696'
                    });
                    return false;
                }

                const password = document.getElementById("password").value;
                const confirmPassword = document.getElementById("password1").value;

                const pattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{4,}$/;

                // Check if both fields match the pattern
                if (!pattern.test(password) || !pattern.test(confirmPassword)) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Weak Password',
                        html: 'Password must have:<br>• Minimum 4 characters<br>• 1 uppercase<br>• 1 lowercase<br>• 1 digit<br>• 1 special character',
                        confirmButtonColor: '#0288d1'
                    });
                    return false;
                }

                // Check if passwords match
                if (password !== confirmPassword) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Passwords Do Not Match',
                        text: 'Please ensure both password fields are the same.',
                        confirmButtonColor: '#0288d1'
                    });
                    return false;
                }

                // Phone validation
                const phoneInput = document.getElementsByName("patientcontact")[0];
                const phone = phoneInput.value.replace(/-/g, '');
                if (phone.length !== 10 || isNaN(phone)) {
                    Swal.fire("Invalid Phone", "Phone number must be 10 digits!", "error");
                    return false;
                }

                // Aadhaar validation
                const aadhaarInput = document.getElementsByName("patientadhaar")[0];
                const aadhaar = aadhaarInput.value.replace(/-/g, '');
                if (aadhaar.length !== 12 || isNaN(aadhaar)) {
                    Swal.fire("Invalid Aadhaar", "Aadhaar must be 12 digits!", "error");
                    return false;
                }

                return true;
            }


            function formatPhone(input) {
                let numbers = input.value.replace(/\D/g, '');
                if (numbers.length > 10) numbers = numbers.substring(0, 10);
                input.value = numbers.replace(/(\d{3})(\d{3})(\d{4})/, '$1-$2-$3');
            }

            function formatAadhaar(input) {
                let numbers = input.value.replace(/\D/g, '');
                if (numbers.length > 12) numbers = numbers.substring(0, 12);
                input.value = numbers.replace(/(\d{4})(\d{4})(\d{4})/, '$1-$2-$3');
            }

            function addEmailSuffix(input) {
                if (!input.value.includes('@') && input.value.length > 0) {
                    input.value += '@gmail.com';
                }
            }
 </script>
            <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
            %>
          <script>
               <% if (error.equals("2")) { %>
                    Swal.fire({
                        icon: 'warning',
                        title: 'Username Exists',
                        text: 'The username is already registered. Please use another.',
                    });
                <% } else if (error.equals("3")) { %>
                    Swal.fire({
                        icon: 'warning',
                        title: 'Aadhaar Exists',
                        text: 'This Aadhaar number is already registered.',
                    });
                <% } %>
                 </script>
            <% } %>
    </body>
</html>