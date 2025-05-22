<%@page import="dto.DoctorDTO"%>
<%@page import="dao.DoctorDetails"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Doctor Profile</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
        }

        body {
            background: url('photos/view.jpg') no-repeat center center/cover;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
        }

        .profile-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.15);
            padding: 2.5rem;
            width: 100%;
            max-width: 700px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 2.5rem;
            border-bottom: 2px solid #EDF2F5;
            padding-bottom: 1.5rem;
        }

        .profile-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
        }

        .form-group {
            margin-bottom: 1.2rem;
        }

        label {
            display: block;
            font-size: 1.5rem;
            color: #576696;
            margin-bottom: 0.4rem;
            font-weight: 500;
        }

        .info-field {
            background: #EDF2F5;
            border-radius: 6px;
            padding: 0.8rem 1rem;
            width: 100%;
            border: none;
            font-size: 1.3rem;
            color: #15232B;
            line-height: 1.4;
        }

        .logout-btn {
            position: fixed;
            top: 1.5rem;
            right: 1.5rem;
            color: #576696;
            text-decoration: none;
            font-weight: 600;
            z-index: 100;
            background: rgba(255,255,255,0.95);
            padding: 10px 20px;
            border-radius: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: 0.3s ease;
        }

        .logout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        }

        h2 {
            color: #162731;
            margin: 0;
            font-size: 1.8rem;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <a href="logout.jsp" class="logout-btn">Sign Out</a>
    
    <div class="profile-card">
        <div class="header">
            <h2>Doctor Profile</h2>
        </div>
        
        <div class="profile-content">
            <%
                String doctorname = (String)session.getAttribute("doctorname"); 
                System.out.println("doctorname view:"+doctorname);
                 
                String RegistrationID = (String)session.getAttribute("RegistrationID");
                System.out.println("reg id view:"+RegistrationID);
          
                if(doctorname == null || RegistrationID == null) {
                    response.sendRedirect("DoctorHome.jsp");
                } else {
                    DoctorDetails dDAO = new DoctorDetails();
                    DoctorDTO doctor = dDAO.getDoctorData(RegistrationID);
                    if(doctor == null) {
            %>
                        <h2>No Records Found for <%=doctorname%></h2>
            <%
                    } else {
            %>
                        <div class="form-group">
                            <label>Registration ID</label>
                            <div class="info-field"><%=RegistrationID%></div>
                        </div>

                        <div class="form-group">
                            <label>Doctor Name</label>
                            <div class="info-field"><%=doctorname%></div>
                        </div>

                        <div class="form-group">
                            <label>Username</label>
                            <div class="info-field"><%=doctor.getUsername()%></div>
                        </div>
                        <div class="form-group">
                            <label>Doctordob:</label>
                            <div class="info-field"><%=doctor.getDoctordob()%></div>
                        </div>
                        <div class="form-group">
                            <label>Email Address</label>
                            <div class="info-field"><%=doctor.getDoctormail()%></div>
                        </div>

                        <div class="form-group">
                            <label>Contact Number</label>
                            <div class="info-field"><%=doctor.getDoctorcontact()%></div>
                        </div>

                        <div class="form-group">
                            <label>Aadhaar Number</label>
                            <div class="info-field"><%=doctor.getDoctoradhaar()%></div>
                        </div>

                        <div class="form-group">
                            <label>Gender</label>
                            <div class="info-field"><%=doctor.getDoctorgen()%></div>
                        </div>

                        <div class="form-group">
                            <label>Medical License Number</label>
                            <div class="info-field"><%=doctor.getDoctorlicense()%></div>
                        </div>

                        <div class="form-group">
                            <label>Specialization</label>
                            <div class="info-field"><%=doctor.getDoctorspecialization()%></div>
                        </div>

                        <div class="form-group">
                            <label>Years of Experience</label>
                            <div class="info-field"><%=doctor.getDoctorexp()%></div>
                        </div>

                        <div class="form-group">
                            <label>Home Address</label>
                            <div class="info-field"><%=doctor.getDoctoraddress()%></div>
                        </div>

                        <div class="form-group">
                            <label>Work Address</label>
                            <div class="info-field"><%=doctor.getDoctorworkaddress()%></div>
                        </div>
            <%
                    }
                }
            %>
        </div>
    </div>
</body>
</html>