<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>MediVault Login</title>
  ad
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>

  <!-- Font Awesome 4.7 -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

  <!-- SweetAlert -->
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: url('photos/loginbackground1.jpg');
      background-size: cover;
      color: #000;
    }

     .login-card {
      background-color: #e6f2ff; /* Light blue */
      border-radius: 20px;
      padding: 2rem;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
      width: 100%;
      max-width: 480px;
    }
    .form-label {
      font-weight: 600;
    }

    .toggle-password {
      position: absolute;
      top: 38px;
      right: 15px;
      cursor: pointer;
      font-size: 1.2rem;
      color: #007bff;
    }

    input[type="radio"] {
      accent-color: #0d6efd;
    }

    .form-check-inline {
      margin-right: 1rem;
    }
  </style>
</head>
<body>

<!-- Main Container -->
<div class="container d-flex align-items-center justify-content-center min-vh-100">
  <div class="login-card">
      <h2 class="text-center mb-4">Welcome to MediVault</h2>
    <h3 class="text-center mb-4">Login here..!</h3>
    <form id="loginForm" action="LoginChecker" method="post">

      <!-- Login As -->
      <div class="mb-3">
        <label class="form-label">Login as:</label><br/>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="loginas" value="patient" required>
          <label class="form-check-label">Patient</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="loginas" value="doctor">
          <label class="form-check-label">Doctor</label>
        </div>
      </div>

      <!-- Login With -->
      <div class="mb-3">
        <label class="form-label">Login with:</label><br/>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" id="aadhaarRadio" name="loginwith" value="aadhaar number" required>
          <label class="form-check-label" for="aadhaarRadio">Aadhaar Number</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="loginwith" value="registration id">
          <label class="form-check-label">Registration ID</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="loginwith" value="username">
          <label class="form-check-label">Username</label>
        </div>
      </div>

      <!-- Login Value -->
      <div class="mb-3">
        <label for="loginvalue" class="form-label">Login Value:</label>
        <input type="text" class="form-control" id="loginvalue" name="loginvalue" required>
      </div>

      <!-- Password Field -->
      <div class="mb-1 position-relative">
        <label for="password" class="form-label">Password:</label>
        <input type="password" class="form-control pe-5" id="password" name="password" required>
        <i class="fa fa-eye toggle-password" id="eyeIcon"></i>
      </div>
      <div class="mb-3 text-end">
        <small class="text-primary" id="showLabel" style="cursor:pointer;">Show Password</small>
      </div>

      <!-- Submit -->
      <div class="d-grid">
        <button type="submit" class="btn btn-primary">Login</button>
      </div>

      <!-- Links -->
      <div class="text-center mt-3">
                    
        <a href="Password.jsp" class="btn btn-outline-success btn-sm mt-2"><span class="text-muted">Forget password?</span></a>
        <span class="text-muted">New User?</span><br>
        <a href="Patent_Registration.jsp" class="btn btn-outline-success btn-sm mt-2">Register as Patient</a>
        <a href="Doctor_Registration.jsp" class="btn btn-outline-info btn-sm mt-2">Register as Doctor</a>
      </div>
    </form>
  </div>
</div>

<!-- JavaScript -->
<script>
  window.onload = function () {
    var toggle = document.getElementById('eyeIcon');
    var label = document.getElementById('showLabel');
    var password = document.getElementById('password');

    function togglePassword() {
      if (password.type === "password") {
        password.type = "text";
        toggle.className = "fa fa-eye-slash toggle-password";
        label.textContent = "Hide Password";
      } else {
        password.type = "password";
        toggle.className = "fa fa-eye toggle-password";
        label.textContent = "Show Password";
      }
    }

    toggle.onclick = togglePassword;
    label.onclick = togglePassword;

    // Aadhaar formatting
    document.getElementById("loginvalue").oninput = function () {
      if (document.getElementById("aadhaarRadio").checked) {
        var value = this.value.replace(/\D/g, "").substring(0, 12);
        var formatted = value.replace(/(\d{4})(\d{0,4})(\d{0,4})/, function (match, p1, p2, p3) {
          return [p1, p2, p3].filter(Boolean).join(" ");
        });
        this.value = formatted;
      }
    };

    // SweetAlert validation
    document.getElementById("loginForm").onsubmit = function (e) {
      var loginValue = document.getElementById("loginvalue").value.trim();
      var passVal = password.value.trim();

      if (!loginValue || !passVal) {
        e.preventDefault();
        Swal.fire({
          icon: 'error',
          title: 'Missing fields',
          text: 'Please fill in both login and password!'
        });
      } else {
        e.preventDefault();
        Swal.fire({
          
          title: 'Logging In...',
          text: 'Please wait while we verify your details.',
          showConfirmButton: false,
          timer: 1500
        }).then(function () {
          document.getElementById("loginForm").submit();
        });
      }
    };
  };
</script>
</body>
</html>
