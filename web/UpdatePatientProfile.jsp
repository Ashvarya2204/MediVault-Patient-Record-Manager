<%@page import="dto.PatientDTO"%>
<%@page import="dao.PatientDetails"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Patient Profile</title>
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
            input[type="tel"],
            input[type="date"],
            input[type="password"],
            select {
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
            .top-buttons {
                position: fixed;
                top: 20px;
                left: 0;
                right: 0;
                width: 100%;
                display: flex;
                justify-content: space-between;
                padding: 0 30px;
                z-index: 1000;
            }

            .home-link, .logout-link {
                color: #576696;
                text-decoration: none;
                background: rgba(255,255,255,0.9);
                padding: 8px 15px;
                border-radius: 4px;
                transition: background 0.3s ease;
            }

            .home-link:hover, .logout-link:hover {
                background: #e1e6f5;
            }

        </style>
    </head>
    <body>
        
        <div class="top-buttons">
            <a href="PatientHome.jsp" class="home-link"><h3>Home</h3></a>
            <a href="logout.jsp" class="logout-link"><h3>Sign out</h3></a>
        </div>

        <div class="form-container">
            <%
                String patientname = (String) session.getAttribute("patientname");
                     System.out.println("Patientname update"+patientname);

                String RegistrationID = (String) session.getAttribute("RegistrationID");
                        System.out.println("registrationid update"+RegistrationID);

                if (patientname == null || RegistrationID == null) {
                    response.sendRedirect("PatientHome.jsp");
                } else {
                    PatientDetails pDAO = new PatientDetails();
                    PatientDTO p1 = pDAO.getPatientData(RegistrationID);
                    if (RegistrationID == null) {
            %>
                        <h2>No Records Found for <%=patientname%></h2>
            <%
                    } else {
            %>
            <div class="header">
                <h2>Update Patient Profile</h2>
            </div>
            
            <form action="UpdatePatient" method="post" onsubmit="return validateForm()">
                <table>
                    <tr>
                        <td><label>Registration ID:</label></td>
                        <td>
                            <input type="text" value="<%=RegistrationID%>" disabled>
                            <input type="hidden" name="registrationid" value="<%=RegistrationID%>">
                        </td>
                    </tr>
                    <tr>
                        <td><label>Patient Name:</label></td>
                        <td><input type="text" name="patientname" value="<%=patientname%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Username:</label></td>
                        <td><input type="text" name="username" value="<%=p1.getUsername()%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Email:</label></td>
                        <td>
                            <input type="email" name="patientmail" 
                                   value="<%=p1.getPatientmail()%>" 
                                   onblur="addEmailSuffix(this)"
                                   required>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Contact:</label></td>
                        <td>
                            <input type="tel" name="patientcontact" 
                                   value="<%=p1.getPatientcontact()%>" 
                                   oninput="formatPhone(this)"
                                   required>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Aadhaar Number:</label></td>
                        <td>
                            <input type="text" name="patientadhaar" 
                                   value="<%=p1.getPatientadhaar()%>" 
                                   oninput="formatAadhaar(this)"
                                   required>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Gender:</label></td>
                        <td>
                            <input type="radio" id="Male" name="patientgen" value="Male" <%=p1.getPatientgen().equals("Male") ? "checked" : ""%>>
                            <label for="Male">Male</label>
                            <input type="radio" id="Female" name="patientgen" value="Female" <%=p1.getPatientgen().equals("Female") ? "checked" : ""%>>
                            <label for="Female">Female</label>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Date of Birth:</label></td>
                        <td><input type="date" name="patientdob" value="<%=p1.getPatientdob()%>" required></td>
                    </tr>
                    <tr>
                        <td><label>Blood Group:</label></td>
                        <td>
                            <input list="bloodGroups" name="patientblood" value="<%=p1.getPatientblood()%>" required>
                            <datalist id="bloodGroups">
                                <option value="A+">
                                <option value="A-">
                                <option value="B+">
                                <option value="B-">
                                <option value="AB+">
                                <option value="AB-">
                                <option value="O+">
                                <option value="O-">
                            </datalist>
                        </td>
                    </tr>
                    <tr>
                        <td><label>Address:</label></td>
                        <td><input type="text" name="patientadd" value="<%=p1.getPatientadd()%>" required></td>
                    </tr>
                   
                    <tr>
                        <td></td>
                        <td style="padding-top: 30px;">
                            <a href="Password.jsp"><h3>Update Password</h3></a>
                            <input type="reset" value="Clear">
                            <input type="submit" value="Update Profile">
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
             function togglePasswordVisibility() {
                const password = document.getElementById('password');
                const eyeIcon = document.getElementById('eyeIcon');
                const showLabel = document.getElementById('showLabel');

                if (password.type === 'password') {
                    password.type = 'text';
                    eyeIcon.classList.replace('fa-eye', 'fa-eye-slash');
                    showLabel.textContent = 'Hide Password';
                } else {
                    password.type = 'password';
                    eyeIcon.classList.replace('fa-eye-slash', 'fa-eye');
                    showLabel.textContent = 'Show Password';
                }
            }

        // Add event listeners to both elements
        document.getElementById('eyeIcon').addEventListener('click', togglePasswordVisibility);
        document.getElementById('showLabel').addEventListener('click', togglePasswordVisibility);

            function validateForm() {
                // Phone validation
                const phone = document.getElementsByName("patientcontact")[0].value.replace(/-/g, '');
                if(phone.length !== 10 || isNaN(phone)) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Invalid Phone',
                        text: 'Phone number must be 10 digits!',
                    });
                    return false;
                }

                // Aadhaar validation
                const aadhaar = document.getElementsByName("patientadhaar")[0].value.replace(/-/g, '');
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
    </body>
</html>