    <%@ page import="javax.servlet.*, javax.servlet.http.*, javax.servlet.annotation.*" %>

    <%@page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Upload Reports - MediVault</title>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <style>
          body { font-family: Arial, sans-serif; background-color:#e6f7ff; margin:0; padding:0; }
          .container{ width:80%; margin:40px auto; background:#fff; padding:25px; border-radius:12px; box-shadow:0 8px 18px rgba(0,0,0,0.06);}
          h2{ text-align:center; color:#007acc; margin:0 0 18px 0; }
          .meta { display:flex; justify-content:space-between; align-items:center; margin-bottom:16px; }
          .meta .small { color:#666; font-size:14px; }
          form { display:flex; flex-direction:column; gap:10px; align-items:flex-start; }
          label { font-weight:600; color:#333; }
          input[type=file], textarea { width:100%; padding:10px; border-radius:6px; border:1px solid #cfe8ff; background:#f8fbff; }
          textarea { min-height:70px; resize:vertical; }
          .actions { width:100%; display:flex; justify-content:flex-end; gap:10px; margin-top:10px; }
          .btn { background:#007acc;color:#fff;padding:10px 18px;border:none;border-radius:8px; cursor:pointer; }
          .btn:disabled{ opacity:0.6; cursor:not-allowed; }
          .note { color:#666; font-size:13px; margin-top:6px; }
          .info-box { background:#f0f9ff; border:1px solid #d6f0ff; padding:12px; border-radius:8px; width:100%; }
        </style>
    </head>
    <body>

    <%
        String doctormail = (String) session.getAttribute("doctormail");
        String patientmail = (String) session.getAttribute("patientmail");

        if (doctormail == null) {
    %>
    <script>
        Swal.fire({ icon:'error', title:'Not Logged In', text:'Doctor not logged in. Please login first.' })
            .then(()=>{ window.location='Login.jsp'; });
    </script>
    <%
            return;
        }

        if (patientmail == null) {
    %>
    <script>
        Swal.fire({ icon:'error', title:'No Patient Selected', text:'Please verify patient first.' })
            .then(()=>{ window.location='Patientdesk.jsp'; });
    </script>
    <%
            return;
        }
    %>


    <div class="container">
        <h2>Doctor Report Upload Panel</h2>

        <div class="meta">
            <div class="small">Doctor: <strong><%= doctormail %></strong></div>
            <div class="small">Uploading for Patient: <strong><%= patientmail %></strong></div>
        </div>

        <form action="UploadPDF" method="post" enctype="multipart/form-data" onsubmit="return validateFile()">

            <div class="info-box">
                <label>Attach PDF Report</label><br>
                <input type="file" name="pdfFile" id="pdfFile" accept="application/pdf" required>
                <div class="note">Only PDF files allowed.</div>
            </div>

            <div style="width:100%;">
                <label>Doctor's Notes (optional)</label>
                <textarea name="reportNotes" placeholder="Enter notes (optional)"></textarea>
            </div>

            <div class="actions">
                <a href="DoctorHome.jsp" style="text-decoration:none; padding:10px 14px; border-radius:8px; background:#eaf6ff; color:#007acc;">Back</a>
                <button type="submit" class="btn">Upload Report</button>
            </div>
        </form>
    </div>

    <script>
    function validateFile(){
        let f = document.getElementById("pdfFile");
        if(!f.value){
            Swal.fire("No File", "Please select a PDF file.", "warning");
            return false;
        }
        if(!f.value.toLowerCase().endsWith(".pdf")){
            Swal.fire("Invalid File", "Only PDF files allowed.", "error");
            return false;
        }
        return true;
    }
    </script>

    <%
        // SHOW SUCCESS / ERROR MESSAGE FROM SERVLET
        String msg = (String) session.getAttribute("message");
        String msgType = (String) session.getAttribute("messageType");

        if (msg != null) {
            session.removeAttribute("message");
            session.removeAttribute("messageType");
    %>
    <script>
        Swal.fire({
            icon: '<%= msgType %>',
            title: '<%= msgType.equals("success") ? "Success" : "Error" %>',
            text: '<%= msg.replace("'", "\\'") %>'
        });
    </script>
    <%
        }
    %>

    </body>
    </html>
