<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Home</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>Welcome Admin,</h2>
        <p>This is your home page as an admin.</p>
        
        <ul>
            <li><a href="manageAccounts.do">Manage Accounts</a></li>
            <li><a href="${pageContext.request.contextPath}/manageConsultations.do">Manage Consultations</a></li>
            <li><a href="${pageContext.request.contextPath}/manageMedicalRecords.do">Manage Medical Records</a></li> <!-- New link added -->
            <li><a href="manageServices.do">Manage Medical Services</a></li>
            <li><a href="manageInvoices.do">Manage Invoices</a></li>
            <li><a href="viewReports.do">View Reports</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </div>
</body>
</html>
