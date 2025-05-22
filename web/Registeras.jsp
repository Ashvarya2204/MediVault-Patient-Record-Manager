<%-- 
    Document   : Registeras
    Created on : 27 Apr, 2025, 10:19:37 AM
    Author     : jidab
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
   <form action="Registeras" method="post" >
    <tr>
        <td>
            <strong>Register as :</strong>
            <td><input type="radio" id="patient" name="registeras" value="patient">
            <lable for="patient">Patient</lable>
            <input type="radio" id="doctor" name="registeras" value="doctor">
            <lable for="doctor">Doctor</lable></td>
        </td>
    </tr>
    <tr>
           <td></td>
            <td><input type="Submit" value="Submit"></td>
     </tr>
</form>
    </body>
</html>
