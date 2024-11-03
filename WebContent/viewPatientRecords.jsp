<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Medical Records</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        /* CSS to hide the Record ID column */
        .hidden-column {
            display: none;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="text-center">Patient Medical Records</h2>
        
        <table class="table table-bordered">
            <thead class="thead-dark">
                <tr>
                    <th class="hidden-column">Record ID</th> <!-- Hidden Record ID header -->
                    <th>Patient Name</th>
                    <th>Treatments</th>
                    <th>Remarks</th>
                    <th>Medical History</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="record" items="${medicalRecords}">
                    <tr>
                        <td class="hidden-column">${record.id}</td> <!-- Hidden Record ID cell -->
                        <td>${record.patientName}</td>
                        <td>${record.traitements}</td>
                        <td>${record.remarques}</td>
                        <td>${record.antecedentsMedicaux}</td>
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
