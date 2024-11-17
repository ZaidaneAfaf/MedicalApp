<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Accounts</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        h2 {
            margin-top: 20px;
        }
        .action-buttons {
            margin-bottom: 20px;
        }
        .action-buttons .btn {
            margin-right: 10px;
        }
        .account-filter {
            margin-bottom: 20px;
            max-width: 300px;
        }
        .table-container {
            background-color: #ffffff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .table th, .table td {
            vertical-align: middle;
        }
        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
        }
        .btn {
            margin: 5px 0;
        }
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-4">Manage Accounts</h2>

    <!-- Account Type Selection -->
    <form action="manageAccounts.do" method="get" class="account-filter">
        <label for="accountType">Select Account Type:</label>
        <select name="type" id="accountType" class="form-control" onchange="this.form.submit()">
            <option value="doctor" ${accountType == 'doctor' ? 'selected' : ''}>Doctor</option>
            <option value="patient" ${accountType == 'patient' ? 'selected' : ''}>Patient</option>
        </select>
    </form>

    <!-- Action Buttons -->
    <div class="action-buttons text-right">
        <a href="${pageContext.request.contextPath}/addPatient.jsp" class="btn btn-success">Add Patient</a>
        <a href="${pageContext.request.contextPath}/addDoctor.jsp" class="btn btn-success">Add Doctor</a>
    </div>

    <!-- Account Table -->
    <div class="table-container">
        <table class="table table-hover table-bordered">
            <thead class="thead-dark">
                <tr>
                    <th>CIN</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="account" items="${accounts}">
                    <tr>
                        <td>${account.cin}</td>
                        <td>${account.firstName}</td>
                        <td>${account.lastName}</td>
                        <td>${account.email}</td>
                        <td>${account.phoneNumber}</td>
                        <td>
                            <a href="viewAccount.do?id=${account.id}&type=${accountType}" class="btn btn-info btn-sm">View</a>
                            <a href="editAccount.do?id=${account.id}&type=${accountType}" class="btn btn-warning btn-sm">Edit</a>
                            <a href="deleteAccount.do?id=${account.id}&type=${accountType}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?');">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Back to Home Button -->
    <div class="text-center mt-3">
        <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn btn-secondary">Back to Home</a>
    </div>
</div>

<!-- Bootstrap JS and dependencies -->
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.11.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>

</body>
</html>

