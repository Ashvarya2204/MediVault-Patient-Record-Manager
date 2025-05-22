<%-- 
    Document   : DoctorDetails
    Created on : 7 Feb, 2025, 5:02:16 PM
    Author     : jidab
--%>

<%@page import="java.util.Iterator"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dto.DoctorDTO"%>
<%@page import="dao.DoctorDetails"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Doctor Details</title>
    </head>
    <body>
        <a href="logout.jsp"><h3>Sign Out</h3></a>
        <h1>Hello Admin..!</h1>
        <h2>All the Records are here</h2>
        <%
            DoctorDetails ob1 = new DoctorDetails();
           ArrayList<DoctorDTO> D1 = ob1.getAllDoctorDetails();
            
           Iterator<DoctorDTO> i = D1.iterator(); //used to print the date got from DAO page on this page
        %>
           <table>
               <tr>
                   <td><strong>Doctor Name</strong></td>
                   <td><strong>Doctor MailID</strong></td>
                   <td><strong>Doctor Contact</strong></td>
                   <td><strong>Doctor Adhaarnumber</strong></td>
                   <td><strong>Doctor Gender</strong></td>
                   <td><strong>Doctor Licensenumber</strong></td>
                   <td><strong>Doctor Sepicalization</strong></td>
                   <td><strong>Doctor Experience</strong></td>
                   <td><strong>Doctor Home Address</strong></td>
                   <td><strong>Doctor Work Place Address</strong></td>
                   <td><strong>Doctor Password</strong></td>
               </tr>
                <%
                    while(i.hasNext())
                   {
                      DoctorDTO d1 = i.next();
                %>
                <tr>
                    <td><strong><%=d1.getDoctorname()%></strong></td>
                    <td><strong><%=d1.getDoctormail()%></strong></td>
                    <td><strong><%=d1.getDoctorcontact()%></strong></td>
                    <td><strong><%=d1.getDoctoradhaar()%></strong></td>
                    <td><strong><%=d1.getDoctorgen()%></strong></td>
                    <td><strong><%=d1.getDoctorlicense()%></strong></td>
                    <td><strong><%=d1.getDoctorspecialization()%></strong></td>
                    <td><strong><%=d1.getDoctorexp()%></strong></td>
                    <td><strong><%=d1.getDoctoraddress()%></strong></td>
                    <td><strong><%=d1.getDoctorworkaddress()%></strong></td>
                    <td><strong><%=d1.getPassword()%></strong></td>
                </tr>
                <%
                    }
                %>
           </table>
    </body>
</html>
