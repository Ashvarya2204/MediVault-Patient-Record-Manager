<%@page import="dao.PatientDetails"%>
<%@page import="dto.PatientDTO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Patient Profile</title>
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
                .top-buttons {
            position: fixed;
            top: 20px;
            left: 0;
            right: 0;
            width: 100%;
            display: flex;
            justify-content: space-between;
            padding: 0 30px;
            z-index: 1000;
        }

        .home-link, .logout-link {
            color: #576696;
            text-decoration: none;
            background: rgba(255,255,255,0.9);
            padding: 8px 15px;
            border-radius: 4px;
            transition: background 0.3s ease;
        }

        .home-link:hover, .logout-link:hover {
            background: #e1e6f5;
        }

    </style>
</head>
<body>
        <div
        class="top-buttons">
            <a href="PatientHome.jsp" class="home-link"><h3>Home</h3></a>
            <a href="logout.jsp" class="logout-link"><h3>Sign out</h3></a>
        </div>
    
    <div class="profile-card">
        <div class="header">
            <h2>Patient Profile</h2>
        </div>
        
        <div class="profile-content">
            <%
                String patientname = (String)session.getAttribute("patientname");
                        System.out.println("Patientname view"+patientname);

                String registrationid = (String)session.getAttribute("RegistrationID");
                        System.out.println("registrationid view"+registrationid);

                
                if(patientname == null || registrationid == null) {
                    response.sendRedirect("PatientHome.jsp");
                } else {
                    PatientDetails dDAO = new PatientDetails();
                    PatientDTO patient = dDAO.getPatientData(registrationid);
                    if(patient == null) {
            %>
                        <h2>No Records Found for <%=patientname%></h2>
            <%
                    } else {
            %>
                        <div class="form-group">
                            <label>Registration ID</label>
                            <div class="info-field"><%=registrationid%></div>
                        </div>

                        <div class="form-group">
                            <label>Username</label>
                            <div class="info-field"><%=patient.getUsername()%></div>
                        </div>

                        <div class="form-group">
                            <label>Patient Name</label>
                            <div class="info-field"><%=patientname%></div>
                        </div>

                        <div class="form-group">
                            <label>Email Address</label>
                            <div class="info-field"><%=patient.getPatientmail()%></div>
                        </div>

                        <div class="form-group">
                            <label>Contact Number</label>
                            <div class="info-field"><%=patient.getPatientcontact()%></div>
                        </div>

                        <div class="form-group">
                            <label>Aadhaar Number</label>
                            <div class="info-field"><%=patient.getPatientadhaar()%></div>
                        </div>

                        <div class="form-group">
                            <label>Gender</label>
                            <div class="info-field"><%=patient.getPatientgen()%></div>
                        </div>

                        <div class="form-group">
                            <label>Date of Birth</label>
                            <div class="info-field"><%=patient.getPatientdob()%></div>
                        </div>

                        <div class="form-group">
                            <label>Blood Group</label>
                            <div class="info-field"><%=patient.getPatientblood()%></div>
                        </div>

                        <div class="form-group">
                            <label>Address</label>
                            <div class="info-field"><%=patient.getPatientadd()%></div>
                        </div>
            <%
                    }
                }
            %>
        </div>
    </div>
</body>
</html>