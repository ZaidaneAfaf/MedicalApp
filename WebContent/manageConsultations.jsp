<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Consultations</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>Manage Consultations</h2>
        <table class="table">
    <thead>
        <tr>
            <th>Patient Name</th>
            <th>Service Name</th>
            <th>Date Requested</th>
            <th>Status</th>
            <th>Mutuelle</th>
            <th>Action</th> <!-- Add action column -->
        </tr>
    </thead>
    <tbody>
        <c:forEach var="request" items="${consultationRequests}">
            <tr>
                <td>${request.patientName}</td>
                <td>${request.serviceName}</td>
                <td>${request.dateRequest}</td>
                <td>${request.status}</td>
                <td>${request.mutuelle ? 'Yes' : 'No'}</td>
                <td>
                    <a href="viewConsultationDetails.do?id=${request.id}" class="btn btn-primary">Edit</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
<div class="text-center">
            <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn btn-primary">Back to Home</a>
        </div>
    </div>
</body>
</html>

