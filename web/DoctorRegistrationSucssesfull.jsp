<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Registration Successful</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- SweetAlert2 CDN -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body {
            background: #f4f6f8;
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
            color: #2e7d32;
        }

        h2 {
            color: #555;
        }
    </style>
</head>
<body>
<%
    String doctorname = (String) session.getAttribute("doctorname");
    System.out.println("doctorname scess"+doctorname);
    String RegistrationID = (String) session.getAttribute("RegistrationID");
    System.out.println("reg id scess:"+RegistrationID);

    if (doctorname == null) {
        response.sendRedirect("Doctor_Registration.jsp");
    }
%>

<div class="signout">
    <a href="logout.jsp">Sign Out</a>
</div>

<div class="container">
    <h1>Hello, <%= doctorname %></h1>
    <h2>Your Registration ID is <%= RegistrationID %></h2>  
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        Swal.fire({
            icon: 'success',
            title: 'Registration Complete',
            text: 'Welcome, <%= doctorname %>! Your registration is successful.Your registrationid is <%=RegistrationID%>',
            showConfirmButton: true,
            confirmButtonText: 'Go to Dashboard',
            allowOutsideClick: false
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = "DoctorHome.jsp"; // Typo? Correct if needed
            }
        });
    });
</script>

</body>
</html>
