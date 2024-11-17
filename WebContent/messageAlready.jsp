<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Existing Medical Record</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Arial', sans-serif;
        }
        .container {
            margin-top: 100px;
            max-width: 600px;
        }
        .alert {
            font-size: 18px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .btn {
            margin-top: 20px;
            font-size: 16px;
        }
        .icon-warning {
            font-size: 40px;
            color: #ffc107;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="container text-center">
        <div class="icon-warning">
            <i class="fas fa-exclamation-circle"></i>
        </div>
        <div class="alert alert-warning text-center" role="alert">
            <strong>Notice:</strong> This patient already has a medical record and cannot have another one.
        </div>
        <a href="manageMedicalRecords.do" class="btn btn-primary btn-block">
            Back to Medical Records
        </a>
        <a href="manageConsultations.do" class="btn btn-secondary btn-block">
            Back to Consultations
        </a>
    </div>

    <!-- Font Awesome for the warning icon -->
    <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
</body>
</html>
