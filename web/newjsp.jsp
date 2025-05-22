<%-- 
    Document   : newjsp
    Created on : 8 May, 2025, 12:45:53 PM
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
       String error = request.getParameter("error");
       if (error != null) {
%>
    <script>
        <% if (error.equals("1")) { %>
            Swal.fire({
                icon: 'error',
                title: 'Password Mismatch',
                text: 'Password and Confirm Password do not match.',
            });
        <% } else if (error.equals("2")) { %>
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
        <% 
        <% } %>
    </script>
<%
    }
%>

    </body>
</html>
