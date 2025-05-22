<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Update Success</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- SweetAlert2 -->
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body style="background: #e0f7fa;">

<script>
  document.addEventListener("DOMContentLoaded", function () {
    Swal.fire({
      icon: 'success',
      title: 'Record Updated',
      text: 'Your data has been successfully updated.',
      showConfirmButton: true,
      confirmButtonText: 'Go to Dashboard',
      allowOutsideClick: false
    }).then((result) => {
      if (result.isConfirmed) {
        // Redirect to dashboard or home page
        window.location.href = "DoctorHome.jsp"; // Change to your actual page
      }
    });
  });
</script>

</body>
</html>
