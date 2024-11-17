<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Medical Records</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>My Medical Records</h2>

        <c:if test="${not empty medicalRecords}">
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Treatments</th>
                        <th>Remarks</th>
                        <th>Medical History</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="record" items="${medicalRecords}">
                        <tr>
                            <td>${record.traitements}</td>
                            <td>${record.remarques}</td>
                            <td>${record.antecedentsMedicaux}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
        <c:if test="${empty medicalRecords}">
            <p>No medical records found.</p>
        </c:if>

        <a href="${pageContext.request.contextPath}/patientHome.jsp" class="btn btn-primary">Back to Home</a>
    </div>
</body>
</html>
