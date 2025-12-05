<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%@ page import="db.DBConnector" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Reports</title>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
      body{ background:linear-gradient(to right,#dbeafe,#e0f2fe); font-family:'Segoe UI',sans-serif; }
      .topbar{ width:100%; padding:15px; display:flex; justify-content:space-between; }
      .btn-small{ padding:8px 15px; background:#0d6efd; color:white; text-decoration:none; border-radius:10px; }
      .container{ width:80%; margin:30px auto; background:#fff; border-radius:20px; padding:30px; box-shadow:0 0 20px rgba(0,0,0,0.1); }
      .btn-download, .btn-del, .btn-notes, .btn-upload{ background:#0d6efd; color:#fff; padding:5px 12px; border-radius:10px; text-decoration:none; margin:5px; display:inline-block; }
      .btn-del{ background:#dc3545; }
      .btn-notes{ background:#6610f2; }
    </style>
</head>
<body>

<%
    HttpSession session = request.getSession();
    String sessPatient = (String) session.getAttribute("patientmail");
    String sessDoctor = (String) session.getAttribute("doctormail");

    String pageSource = request.getParameter("from"); // "patient" or "doctor"
    boolean isPatientMode = "patient".equals(pageSource);
    boolean isDoctorMode = "doctor".equals(pageSource);

    if (!isPatientMode && !isDoctorMode) {
%>
<script>
    Swal.fire({ icon:'error', title:'Access Denied!', text:'Please log in first.' })
    .then(()=>{ window.location='Login.jsp'; });
</script>
<%
        return;
    }

    String emailToSearch = isPatientMode ? sessPatient : sessPatient; // doctor uses session patient (after OTP)
    if (emailToSearch == null) {
%>
<script>
    Swal.fire({ icon:'error', title:'No patient selected', text:'Please verify patient first.' })
    .then(()=>{ window.location='Patientdesk.jsp'; });
</script>
<%
        return;
    }
%>

<!-- TOP NAV BAR -->
<div class="topbar">
    <a class="btn-small" href="<%= isPatientMode ? "PatientHome.jsp" : "DoctorHome.jsp" %>">Home</a>
    <a class="btn-small" href="Logout">Logout</a>
</div>

<div class="container">
    <h2><%= isPatientMode ? "My Medical Reports" : ("Reports for Patient: " + emailToSearch) %></h2>
    <hr>

    <% if (isDoctorMode) { %>
        <a class="btn-upload" href="upload.jsp">Upload New Report</a>
    <% } %>

    <%
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBConnector.getConnection();
            ps = con.prepareStatement("SELECT id, file_name, upload_time, report_notes FROM uploaded_files WHERE user_email = ?");
            ps.setString(1, emailToSearch);
            rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) {
    %>
                <div style="text-align:center; padding:20px;">No reports found.</div>
    <%
            } else {
    %>

    <table width="100%" border="1" style="border-collapse:collapse;">
        <tr style="background:#d0eaff;">
            <th>Report File</th>
            <th>Upload Time</th>
            <th>Doctor Notes</th>
            <th>Action</th>
        </tr>

    <%
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String fileName = rs.getString("file_name");
                    String uploadTime = rs.getString("upload_time");
                    String notes = rs.getString("report_notes");
    %>

        <tr>
            <td><%= fileName %></td>
            <td><%= uploadTime %></td>
            <td><%= (notes != null && !notes.isEmpty()) ? notes : "No Notes" %></td>

            <td>
                <!-- DOWNLOAD allowed for both -->
                <a class="btn-download" href="DownloadPDF?fileId=<%= id %>">Download</a>

                <% if (isDoctorMode) { %>
                    <a class="btn-del" href="DeleteReport?fileId=<%= id %>" onclick="return confirm('Delete this report?')">Delete</a>
                    <a class="btn-notes" href="addNotes.jsp?fileId=<%= id %>">Add Notes</a>
                <% } %>
            </td>
        </tr>

    <%   } // while
         } // else
        } catch (Exception e) { e.printStackTrace(); } finally {
            try { if (rs != null) rs.close(); } catch(Exception ex){}
            try { if (ps != null) ps.close(); } catch(Exception ex){}
            try { if (con != null) con.close(); } catch(Exception ex){}
        }
    %>

    </table>
</div>

</body>
</html>
