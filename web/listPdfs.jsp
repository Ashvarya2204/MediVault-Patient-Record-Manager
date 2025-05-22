<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Available PDFs</title>
    <style>
        table { border-collapse: collapse; width: 80%; margin: auto; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background: #f4f4f4; }
    </style>
</head>
<body>
    <h2 style="text-align:center;">Uploaded PDF Files</h2>
    <table>
        <tr><th>Filename</th><th>Download</th></tr>
        <%
            List<String> files = (List<String>) request.getAttribute("files");
            if (files != null) {
                for (String name : files) {
        %>
        <tr>
            <td><%= name %></td>
            <td><a href="DownloadPdf?filename=<%= java.net.URLEncoder.encode(name, "UTF-8") %>">Download</a></td>
        </tr>
        <%     }
            }
        %>
    </table>
    <p style="text-align:center;">
        <a href="uploadPdf.jsp">Upload another PDF</a>
    </p>
</body>
</html>
