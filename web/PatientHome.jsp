<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Dashboard - MediVault</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom Styles -->
     <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f7f7f7;
            display: flex;
            flex-direction: column;
        }

        .navbar {
            margin-bottom: 30px;
            background-color: #007bff;
        }

        .navbar-brand, .navbar-nav .nav-link {
            color: #fff !important;
        }

        .navbar-nav .nav-link:hover {
            color: #f0f0f0 !important;
        }

        .dashboard-container {
            display: flex;
            justify-content: space-between;
            padding: 40px 0;
            margin-top: 40px;
             flex: 1;
        }

        .dashboard-container .card {
            width: 23%;
            padding: 20px;
            border-radius: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: transform 0.3s ease-in-out;
        }

        .dashboard-container .card:hover {
            transform: translateY(-10px);
        }

        .card-title {
            font-size: 1.7rem;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .card-text {
            font-size: 1.3rem;
            font-weight: 600;
            color: #777;
        }

        .btn-custom {
            border-radius: 20px;
            background-color: #007bff;
            color: white;
            font-weight: 600;
        }

        .btn-custom:hover {
            background-color: #0056b3;
        }

        .logout-link {
            font-size: 1rem;
            color: #007bff;
            text-decoration: none;
        }

        .logout-link:hover {
            text-decoration: underline;
        }

        footer {
            background-color: #007bff;
            color: white;
            padding: 20px 0;
            text-align: center;
            position: fixed;
            bottom: 0;
            width: 100%;
        }
        .navbar-brand {
           padding: 0;
       }

       .navbar {
           padding: 0.5rem 1rem;
           box-shadow: 0 2px 4px rgba(0,0,0,0.1);
       }

       .navbar h2 {
           color: #fff;
           font-weight: 600;
           letter-spacing: 0.5px;
       }

       .navbar h3 {
           color: #fff;
           font-size: 2rem;
           font-weight: 600;
           margin: 0;
       }

       .btn-light {
           background-color: red;
           border-color: #dee2e6;
           padding: 5px 15px;
       }

       /* Adjust alignment for better spacing */
       .d-flex.justify-content-between {
           padding: 0 15px;
       }

    </style>
</head>

<body>
    <%
        response.setHeader("Cache-control", "no-cache,no-store,must-revalidate");
        String patientname = (String) session.getAttribute("patientname");
        System.out.println("Patientname home"+patientname);
        
        String registrationid = (String)session.getAttribute("RegistrationID");
        System.out.println("registrationid home"+registrationid);

        String patientmail = (String)session.getAttribute("patientmail");
        System.out.println("patientmail home"+patientmail);

                
        if (patientname == null)
            response.sendRedirect("Patient_Registration.jsp");
    %>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light">
        <div class="container-fluid">
            <div class="row w-100 align-items-center">
                <!-- First Row: Logo, Brand, and Sign Out -->
                <div class="col-12 d-flex justify-content-between align-items-center mb-2">
                    <a class="navbar-brand d-flex align-items-center" href="#">
                        <img src="photos/logo.jpg" alt="Logo" width="50" height="50" class="me-2">
                        <h2 class="m-0">MediVault</h2>
                    </a>
                    <div>
                        <a href="logout.jsp" class="btn btn-light btn-sm">Sign Out</a>
                    </div>
                </div>
                
                <!-- Second Row: Greeting -->
                <div class="col-12">
                    <h3 class="m-0 text-text-dark">Hello, <%= patientname %></h3>
                    <h2 class="m-0 text-text-dark"><%= registrationid %></h2>
                </div>
            </div>
        </div>
    </nav>

    <!-- Dashboard -->
    <div class="container dashboard-container">
        <!-- Update Profile Card -->
        <div class="card bg-light">
            <h4 class="card-title">Update Profile</h4>
            <p class="card-text">Keep your personal information and medical details up to date.</p>
            <a href="UpdatePatientProfile.jsp" class="btn btn-custom">Update Profile</a>
        </div>

        <!-- View Profile Card -->
        <div class="card bg-light">
            <h4 class="card-title">View Profile</h4>
            <p class="card-text">Review your personal information and medical history.</p>
            <a href="ViewPatient.jsp" class="btn btn-custom">View Profile</a>
        </div>

        <!-- Delete Records Card -->
        <div class="card bg-light">
            <h4 class="card-title">Delete Profile</h4>
            <p class="card-text">Delete your profile if you no longer want to be part of the system.</p>
            <a href="PatientDelete.jsp" class="btn btn-custom">Delete Profile</a>
        </div>
          <!-- View Reports Card -->
        <div class="card bg-light">
        <h4 class="card-title">View Reports</h4>
        <p class="card-text">Access and download your uploaded medical reports securely.</p>
        <a href="viewReports.jsp?from=patient" class="btn btn-custom">View Reports</a>
       </div>

    </div>
   

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 MediVault. All Rights Reserved.</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>