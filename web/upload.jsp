<%@page import="java.sql.*"%>
<%@page import="db.DBConnector"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>User Reports</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e6f7ff;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 80%;
            margin: 50px auto;
            background-color: #ffffff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #007acc;
        }

        form {
            margin-bottom: 30px;
            text-align: center;
        }

        input[type="file"] {
            padding: 10px;
        }

        input[type="submit"] {
            background-color: #007acc;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #005f99;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        table, th, td {
            border: 1px solid #ccc;
        }

        th, td {
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #d0eaff;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn-download {
            background-color: #28a745;
            color: white;
        }

        .btn-delete {
            background-color: #dc3545;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Your Uploaded Reports</h2>

        <!-- Upload Form -->
        <form action="UploadPDF" method="post" enctype="multipart/form-data">
            <input type="file" name="pdfFile" accept="application/pdf" required>
            <input type="submit" value="Upload PDF">
        </form>

        <!-- SweetAlert for Messages -->
        <%
            String msg = (String) session.getAttribute("message");
            String msgType = (String) session.getAttribute("messageType");
            if (msg != null && msgType != null) {
                session.removeAttribute("message");
                session.removeAttribute("messageType");
        %>
            <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
            <script>
                Swal.fire({
                    icon: '<%= msgType %>',
                    title: '<%= msgType.equals("success") ? "Success" : "Error" %>',
                    text: '<%= msg %>'
                });
            </script>
        <%
            }
        %>

        <!-- PDF List Table -->
        <%
            String email = (String) session.getAttribute("userEmail");
            if (email != null) {
                try {
                    Connection conn = DBConnector.getConnection();
                    String query = "SELECT id, file_name FROM uploaded_files WHERE user_email=?";
                    PreparedStatement ps = conn.prepareStatement(query);
                    ps.setString(1, email);
                    ResultSet rs = ps.executeQuery();
        %>
            <table>
                <tr>
                    <th>File Name</th>
                    <th>Download</th>
                    <th>Delete</th>
                </tr>
                <%
                    while (rs.next()) {
                        String fileName = rs.getString("file_name");
                        int id = rs.getInt("id");
                %>
                <tr>
                    <td><%= fileName %></td>
                    <td>
                        <a href="DownloadPDF?fileName=<%= fileName %>" class="btn btn-download">Download</a>
                    </td>
                    <td>
                        <form action="DeletePDF" method="post" style="display:inline;">
                            <input type="hidden" name="fileId" value="<%= id %>">
                            <input type="hidden" name="fileName" value="<%= fileName %>">
                            <input type="submit" class="btn btn-delete" value="Delete">
                        </form>
                    </td>
                </tr>
                <%
                    }
                    rs.close();
                    ps.close();
                } catch (Exception e) {
                    out.println("<p style='color:red;'>Error loading files.</p>");
                    e.printStackTrace();
                }
            } else {
                out.println("<p style='color:red;'>Please log in first.</p>");
            }
        %>
            </table>
    </div>
</body>
</html>
