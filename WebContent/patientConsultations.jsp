<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Consultation Requests</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>My Consultation Requests</h2>
        
        <table class="table table-striped">
            <thead>
                <tr>
                    <th>Service Name</th>
                    <th>Date Requested</th>
                    <th>Status</th>
                    <th>Mutuelle</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="request" items="${consultationRequests}">
                    <tr>
                        <td>${request.serviceName}</td>
                        <td>${request.dateRequest}</td>
                        <td>${request.status}</td>
                        <td>${request.mutuelle ? 'Yes' : 'No'}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <div class="text-center">
            <a href="${pageContext.request.contextPath}/patientHome.jsp" class="btn btn-primary">Back to Home</a>
        </div>
    </div>
</body>
</html>
