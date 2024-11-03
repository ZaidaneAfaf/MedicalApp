<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Assigned Medical Records</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<div class="container">
    <h2>Assigned Medical Records</h2>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Record ID</th>
                <th>Patient Name</th>
                <th>Treatments</th>
                <th>Remarks</th>
                <th>Medical History</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="record" items="${medicalRecords}">
                <tr>
                    <td>${record.id}</td>
                    <td>${record.patientName}</td>
                    <td>${record.traitements}</td>
                    <td>${record.remarques}</td>
                    <td>${record.antecedentsMedicaux}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/updateMedicalRecord.do?id=${record.id}" class="btn btn-primary">Update</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    <div class="text-center">
            <a href="${pageContext.request.contextPath}/doctorHome.jsp" class="btn btn-primary">Back to Home</a>
        </div>
</div>
</body>
</html>
