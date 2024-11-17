<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Account</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            max-width: 600px;
            margin: 50px auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #e9ecef;
        }
        .info-label {
            font-weight: bold;
            color: #343a40;
        }
        .info-value {
            color: #495057;
        }
        .btn-container {
            text-align: center;
            margin-top: 20px;
        }
        .btn-container .btn {
            margin: 5px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>View ${accountType == 'doctor' ? 'Doctor' : 'Patient'} Account</h2>

    <!-- Account Details -->
    <div class="info-row">
        <div class="info-label">CIN:</div>
        <div class="info-value">${account.cin}</div>
    </div>
    <div class="info-row">
        <div class="info-label">First Name:</div>
        <div class="info-value">${account.firstName}</div>
    </div>
    <div class="info-row">
        <div class="info-label">Last Name:</div>
        <div class="info-value">${account.lastName}</div>
    </div>
    <div class="info-row">
        <div class="info-label">Email:</div>
        <div class="info-value">${account.email}</div>
    </div>
    <div class="info-row">
        <div class="info-label">Phone Number:</div>
        <div class="info-value">${account.phoneNumber}</div>
    </div>

    <c:if test="${accountType == 'doctor'}">
        <div class="info-row">
            <div class="info-label">Service ID:</div>
            <div class="info-value">${account.serviceId}</div>
        </div>
    </c:if>

    <c:if test="${accountType == 'patient'}">
        <div class="info-row">
            <div class="info-label">Date of Birth:</div>
            <div class="info-value">${account.dateOfBirth}</div>
        </div>
    </c:if>

    <div class="info-row">
        <div class="info-label">Password:</div>
        <div class="info-value">${account.password}</div>
    </div>

    <!-- Buttons -->
    <div class="btn-container">
        <a href="manageAccounts.do?type=${accountType}" class="btn btn-secondary">Back to Manage Accounts</a>
    </div>
</div>

<!-- Bootstrap JS and dependencies -->
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.11.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>

</body>
</html>
