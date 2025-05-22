<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Registration Successful</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- SweetAlert2 CDN -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body {
            background: #eef2f3;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
        }
        .signout {
            position: absolute;
            top: 20px;
            right: 20px;
        }
        .signout a {
            background-color: #c62828;
            color: #fff;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
        }
        .container {
            display: flex;
            height: 100vh;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            text-align: center;
        }
        h1 {
            color: #00796b;
        }
        h2 {
            color: #444;
        }
    </style>
</head>
<body>
<%
    String patientname = (String)session.getAttribute("patientname");
    System.out.println(patientname);
    String RegistrationID = (String)session.getAttribute("RegistrationID");
     System.out.println(RegistrationID);
    if (patientname == null) {
        response.sendRedirect("Patent_Registration.jsp");
    }
%>
<div class="signout">
    <a href="logout.jsp">Sign Out</a>
</div>
<div class="container">
    <h1>Hello, <%= patientname %></h1>
    <h2>Your Registration ID is <%= RegistrationID %></h2>
</div>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        Swal.fire({
            icon: 'success',
            title: 'Registration Complete',
            text: 'Welcome, <%= patientname %>! Your registration is successful.Your registrationid is <%=RegistrationID%>',
            showConfirmButton: true,
            confirmButtonText: 'Go to Dashboard',
            allowOutsideClick: false
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = "PatientHome.jsp";
            }  
        });
    });
</script>
</body>
</html>
