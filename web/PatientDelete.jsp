<%-- 
    Document   : PatientDelete
    Created on : 6 May, 2025, 1:22:25 PM
    Author     : jidab
--%>

<%@page import="Modle.PatientDeletion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Patient Record</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body style="background: #e0f7fa;">
<%
    String RegistrationID = (String) session.getAttribute("RegistrationID");
    System.out.println("registrationid delete"+RegistrationID);

    String patientname = (String) session.getAttribute("patientname");
    System.out.println("Patientname delete"+patientname);


    if (patientname == null || RegistrationID == null) {
        response.sendRedirect("PatientHome.jsp");
        return;
    }

    PatientDeletion pd = new PatientDeletion();
    boolean deleted = pd.isDelete(RegistrationID);
%>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        Swal.fire({
            icon: '<%= deleted ? "success" : "error" %>',
            title: '<%= deleted ? "Record Deleted" : "Deletion Failed" %>',
            text: '<%= deleted ? "Record for " + patientname + " has been successfully deleted." : "No records found for " + patientname + "." %>',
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
