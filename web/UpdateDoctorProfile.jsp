<%@page import="dto.DoctorDTO"%>
<%@page import="dao.DoctorDetails"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Doctor Profile</title>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <style>
            body {
                margin: 0;
                min-height: 100vh;
                background-image: url('photos/update.jpg');
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
                background-attachment: fixed;
                font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
                font-size: 1.3rem;
                padding: 20px;
            }

            .form-container {
                max-width: 600px;
                margin: 40px auto;
                background: rgba(255,255,255,0.95);
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.1);
                font-size: 1.3rem;
                backdrop-filter: blur(5px);
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            td {
                padding: 12px;
                vertical-align: top;
            }

            input[type="text"],
            input[type="email"],
            input[type="tel"] ,
            input[type="date"]{
                width: 100%;
                padding: 8px;
                border: 1px solid #ddd;
                border-radius: 4px;
                box-sizing: border-box;
                font-size: 1.3rem;
            }

            input[type="submit"], 
            input[type="reset"] {
                background: #576696;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                margin-right: 10px;
                font-size: 1.3rem;
                transition: background 0.3s ease;
            }

            input[type="submit"]:hover,
            input[type="reset"]:hover {
                background: #475074;
            }

            .logout-link {
                position: fixed;
                top: 20px;
                right: 20px;
                color: #576696;
                text-decoration: none;
                z-index: 1000;
                background: rgba(255,255,255,0.9);
                padding: 8px 15px;
                border-radius: 4px;
            }
            
            h2 {
                color: #162731;
                margin: 0;
                font-size: 1.8rem;
                font-weight: 600;
                text-align: center;
            }
            
            .header {
                text-align: center;
                margin-bottom: 2.5rem;
                border-bottom: 2px solid #EDF2F5;
                padding-bottom: 1.5rem;
            }

            label {
                display: block;
                margin-bottom: 5px;
                color: #4a5568;
            }
            .password-container {
            position: relative;
            margin-bottom: 5px;
        }

        .toggle-password {
            position: absolute;
            top: 38px;
            right: 15px;
            cursor: pointer;
            color: #576696;
        }

        .show-password-text {
            color: #576696;
            cursor: pointer;
            font-size: 0.9rem;
            display: block;
            text-align: right;
            text-decoration: underline;
        }

        .show-password-text:hover {
            color: #475074;
        }
        </style>
    </head>
    <body>
        <a href="logout.jsp" class="logout-link"><h3>Sign out</h3></a>
        
        <div class="form-container">
            <%
                String doctorname = (String) session.getAttribute("doctorname");
                System.out.println("doctorname update:"+doctorname);

                String RegistrationID = (String) session.getAttribute("RegistrationID");
                System.out.println("reg id update:"+RegistrationID);

                if (doctorname == null || RegistrationID == null) {
                    response.sendRedirect("DoctorHome.jsp");
                } else {
                    DoctorDetails dDAO = new DoctorDetails();
                    DoctorDTO d1 = dDAO.getDoctorData(RegistrationID);
                    if (RegistrationID == null) {
            %>
                        <h2>No Records Found for <%=doctorname%></h2>
            <%
                    } else {
            %>
            <div class="header">
                <h2>Update Profile</h2>
            </div>
            
            <form action="UpdateDoctor" method="post" onsubmit="return validateForm()">
                <table>
                    <tr>
                        <td><label>Registration ID:</label></td>
                        <td>
                            <input type="text" value="<%=RegistrationID%>" disabled>
                            <input type="hidden" name="registrationid" value="<%=RegistrationID%>">
                        </td>
                    </tr>
                    <tr>
                        <td><label>Doctor Name:</label></td>
                        <td><input type="text" name="doctorname" value="<%=doctorname%>" required></td>
                    </tr>
                    <tr>
                    <td><span class="required">Username:</span></td>
                    <td><input type="text" id="username" name="username" 
                        onblur="validateUsernameFormat(this)"oninput="this.classList.remove('validation-error')"required></td>
                   </tr>
                    <tr>
                        <td><label>Date of birth:</label></td>
                        <td><input type="date" name="doctordob" value="<%=d1.getDoctordob()%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Email:</label></td>
                        <td>
                            <input type="email" name="doctormail" 
                                   value="<%=d1.getDoctormail()%>" 
                                   onblur="addEmailSuffix(this)"
                                   required>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Contact:</label></td>
                        <td>
                            <input type="tel" name="doctorcontact" 
                                   value="<%=d1.getDoctorcontact()%>" 
                                   oninput="formatPhone(this)"
                                   required>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Aadhaar Number:</label></td>
                        <td>
                            <input type="text" name="doctoradhaar" 
                                   value="<%=d1.getDoctoradhaar()%>" 
                                   oninput="formatAadhaar(this)"
                                   required>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Gender:</label></td>
                        <td>
                            <input type="radio" id="Male" name="doctorgen" value="Male" <%=d1.getDoctorgen().equals("Male") ? "checked" : ""%>>
                            <label for="Male">Male</label>
                            <input type="radio" id="Female" name="doctorgen" value="Female" <%=d1.getDoctorgen().equals("Female") ? "checked" : ""%>>
                            <label for="Female">Female</label>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Medical License:</label></td>
                        <td><input type="text" name="doctorlicense" value="<%=d1.getDoctorlicense()%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Specialization:</label></td>
                        <td><input type="text" name="doctorspecialization" value="<%=d1.getDoctorspecialization()%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Experience (Years):</label></td>
                        <td><input type="text" name="doctorexp" value="<%=d1.getDoctorexp()%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Home Address:</label></td>
                        <td><input type="text" name="doctoraddress" value="<%=d1.getDoctoraddress()%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Work Address:</label></td>
                        <td><input type="text" name="doctorworkaddress" value="<%=d1.getDoctorworkaddress()%>" required></td>
                    </tr>
                    <tr>
                        <td></td>
                        <td style="padding-top: 30px;">
                            <a href="Password.jsp"><h3>Update Password</h3></a>
                            <input type="reset" value="Clear" class="btn">
                            <input type="submit" value="Update Profile" class="btn">
                        </td>
                    </tr>
                </table>
            </form>
            <% 
                    }
                }
            %>
        </div>

        <script>
           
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
            function validateForm() {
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
                // Phone validation
                const phone = document.getElementsByName("doctorcontact")[0].value.replace(/-/g, '');
                if(phone.length !== 10 || isNaN(phone)) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Invalid Phone',
                        text: 'Phone number must be 10 digits!',
                    });
                    return false;
                }

                // Aadhaar validation
                const aadhaar = document.getElementsByName("doctoradhaar")[0].value.replace(/-/g, '');
                if(aadhaar.length !== 12 || isNaN(aadhaar)) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Invalid Aadhaar',
                        text: 'Aadhaar must be 12 digits!',
                    });
                    return false;
                }

                return true;
            }
             function validateUsername(username) {
                // Regex pattern: Min 3 chars, 1 uppercase, 1 number, 1 special character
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
                checkField('username', 'username');
                return true;
               }
            function formatPhone(input) {
                let numbers = input.value.replace(/\D/g, '');
                if(numbers.length > 10) numbers = numbers.substring(0,10);
                input.value = numbers.replace(/(\d{3})(\d{3})(\d{4})/, '$1-$2-$3');
            }

            function formatAadhaar(input) {
                let numbers = input.value.replace(/\D/g, '');
                if(numbers.length > 12) numbers = numbers.substring(0,12);
                input.value = numbers.replace(/(\d{4})(\d{4})(\d{4})/, '$1-$2-$3');
            }

            function addEmailSuffix(input) {
                if(!input.value.includes('@') && input.value.length > 0) {
                    input.value += '@gmail.com';
                }
            }
        </script>
        </script>
            <%
                String error = (String) session.getAttribute("error");
                if (error != null) {
                    session.removeAttribute("error");
            %>
            <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
            <script>
                Swal.fire({
                    icon: 'error',
                    title: 'Registration Error',
                    text: '<%= error %>'
                });
            </script>
            <%
                }
            %>
    </body>
</html>