<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Home</title>
    <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
    
<body>
    <div class="home-container">
        <h1>Welcome, ${username}</h1>
        <p>This is your home page as a patient.</p>
        <ul>
            <li><a href="${pageContext.request.contextPath}/viewMedicalRecords.do">Consult Medical Record</a></li>
            <li><a href="viewPatientConsultations.do">View My Consultation Requests</a></li>
            <li><a href="requestConsultation.jsp">Request Consultation</a></li>
            <li><a href="payInvoice.jsp">Pay Invoice</a></li>
            <li><a href="logout.jsp">Logout</a></li>
        </ul>
    </div>
</body>
</html>
