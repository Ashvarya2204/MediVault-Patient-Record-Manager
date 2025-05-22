<%-- 
    Document   : PatientDetails
    Created on : 8 Feb, 2025, 12:10:05 PM
    Author     : jidab
--%>
<%@page import="java.util.Iterator"%>
<%@page import="dto.PatientDTO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dao.PatientDetails"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All PAtient Details</title>
    </head>
    <body>
        <a href="logout.jsp"><h3>Sign Out</h3></a>
        <h1>Hello Admin..!</h1>
        <h2>All the Records are here</h2>
        <%
            PatientDetails ob1 = new PatientDetails();
            ArrayList<PatientDTO> P1 = ob1.getAllPatientDetails(); 
            Iterator<PatientDTO> i = P1.iterator(); 
        %>
         <table>
               <tr>
                   <td><strong>Patient Name</strong></td>
                   <td><strong>Patient MailID</strong></td>
                   <td><strong>Patient Contact</strong></td>
                   <td><strong>Patient Adhaarnumber</strong></td>
                   <td><strong>Patient Gender</strong></td>
                   <td><strong>Patient Birth of date</strong></td>
                   <td><strong>Patient Blood Group</strong></td>
                   <td><strong>Patient Address</strong></td>
                   <td><strong>Patient Password</strong></td>
               </tr>
                <%
                    while(i.hasNext())
                   {
                      PatientDTO p1 = i.next();
                %>
                <tr>
                    <td><strong><%=p1.getPatientname()%></strong></td>
                    <td><strong><%=p1.getPatientmail()%></strong></td>
                    <td><strong><%=p1.getPatientcontact()%></strong></td>
                    <td><strong><%=p1.getPatientadhaar()%></strong></td>
                    <td><strong><%=p1.getPatientgen()%></strong></td>
                    <td><strong><%=p1.getPatientdob()%></strong></td>
                    <td><strong><%=p1.getPatientblood()%></strong></td>
                    <td><strong><%=p1.getPatientadd()%></strong></td>
                    <td><strong><%=p1.getPassword()%></strong></td>
                </tr>
                <%
                    }
                %>
           </table>
    </body>
</html>
