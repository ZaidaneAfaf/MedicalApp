<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor Home</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>Welcome Doctor, ${doctor.firstName} ${doctor.lastName}</h2>
        <p>This is your home page as a doctor.</p>

        <ul class="list-group">
            <li class="list-group-item"><a href="${pageContext.request.contextPath}/viewPatientRecords.do">View Patient Medical Records</a></li>
            <li class="list-group-item"><a href="${pageContext.request.contextPath}/viewAssignedRecords.do">Enter Medical Record Results</a></li>
            
        </ul>

        

        <div class="mt-3">
            <a href="${pageContext.request.contextPath}/logout.jsp" class="btn btn-danger">Logout</a>
        </div>
    </div>
</body>
</html>
