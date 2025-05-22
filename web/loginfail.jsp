<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login Failed</title>

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

  <!-- SweetAlert2 -->
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  <style>
    body {
      background: linear-gradient(to right, #fff0f0, #ffe0e0);
      font-family: 'Segoe UI', sans-serif;
      color: #000;
    }

    .center-box {
      display: flex;
      align-items: center;
      justify-content: center;
      height: 100vh;
      text-align: center;
    }
  </style>
</head>
<body>

<div class="center-box">
  <h2>Verifying credentials...</h2>
</div>

<script>
  document.addEventListener("DOMContentLoaded", () => {
    Swal.fire({
      icon: 'error',
      title: 'Login Failed',
      text: 'Invalid credentials. Please try again.',
      footer: '<a href="Login.jsp" class="btn btn-danger mt-2">Back to Login</a>',
      showConfirmButton: false
    });
  });
</script>

</body>
</html>
