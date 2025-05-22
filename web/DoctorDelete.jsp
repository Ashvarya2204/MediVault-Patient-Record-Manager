<%-- 
    Document   : DoctorDelete
    Created on : 6 May, 2025, 1:22:09 PM
    Author     : jidab
--%>

<%@page import="Modle.DoctorDeletion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Record</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body style="background: #e0f7fa;">
<%
    String doctorname = (String) session.getAttribute("doctorname");
    System.out.println("doctorname delete"+doctorname);

    String RegistrationID = (String) session.getAttribute("RegistrationID");
    System.out.println("reg id delete"+RegistrationID);


    if (doctorname == null || RegistrationID == null) {
        response.sendRedirect("DoctorHome.jsp");
        return;
    }

    DoctorDeletion dd = new DoctorDeletion();
    boolean deleted = dd.isDelete(RegistrationID);
%>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        Swal.fire({
            icon: '<%= deleted ? "success" : "error" %>',
            title: '<%= deleted ? "Record Deleted" : "Deletion Failed" %>',
            text: '<%= deleted ? "Record for " + doctorname + " has been successfully deleted." : "No records found for " + doctorname + "." %>',
            showConfirmButton: true,
            confirmButtonText: 'Go to Dashboard',
            allowOutsideClick: false
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = "DoctorHome.jsp";
            }
        });
    });
</script>
</body>
</html>
