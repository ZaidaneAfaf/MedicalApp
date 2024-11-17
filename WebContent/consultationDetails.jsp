<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consultation Details</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>Consultation Details</h2>
        <form action="updateConsultationStatus.do" method="post">
    <input type="hidden" name="id" value="${consultationDetails.id}">

    <div class="form-group">
        <label for="patientName">Patient Name</label>
        <input type="text" id="patientName" name="patientName" class="form-control" value="${consultationDetails.patientName}" readonly>
    </div>

    <div class="form-group">
        <label for="serviceName">Service Name</label>
        <input type="text" id="serviceName" name="serviceName" class="form-control" value="${consultationDetails.serviceName}" readonly>
    </div>

    <div class="form-group">
        <label for="status">Status</label>
        <select id="status" name="status" class="form-control">
            <option value="Validé">Validé</option>
            <option value="Non Validé">Non Validé</option>
        </select>
    </div>

    <button type="submit" class="btn btn-primary mt-3">Save Changes</button>
</form>
    </div>
    <div class="text-center">
            <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn btn-primary">Back to Home</a>
        </div>
</body>
</html>
