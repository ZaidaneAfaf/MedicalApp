<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Medical Records</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>Manage Medical Records</h2>
        <table class="table table-striped">
            <thead>
                <tr>
                    <th>Patient Name</th>
                    <th>Service Name</th>
                    <th>Date Requested</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="request" items="${consultationRequests}">
                    <tr>
                        <td>${request.patientName}</td>
                        <td>${request.serviceName}</td>
                        <td>${request.dateRequest}</td>
                        <td>${request.status}</td>
                        <td>
                            <a href="createMedicalRecord.do?id=${request.id}">Manage Medical Record</a>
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
