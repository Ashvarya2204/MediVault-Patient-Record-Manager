<%-- 
    Document   : DisplayPage
    Created on : 10 May, 2025, 2:57:12 PM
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
       <%
    String patientname = (String)session.getAttribute("patientname");
    System.out.println(patientname);
    String RegistrationID = (String)session.getAttribute("registrationID");
    if (patientname == null) {
        response.sendRedirect("Patent_Registration.jsp");
        return;
    }
      %>
        <div class="container">
    <h1>Hello, <%= patientname %></h1>
    <h2>Your Registration ID is <%= RegistrationID %></h2>
    <h2>You have registered successfully</h2>
</div>
    </body>
</html>
