<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Medical Record</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>Medical Record Details</h2>
        <p>Service: ${medicalRecord.serviceName}</p>
        <p>Doctor Assigned: ${medicalRecord.doctorName}</p>
        <p>Treatment: ${medicalRecord.treatment}</p>
        <p>Medical History: ${medicalRecord.medicalHistory}</p>
        <!-- Bouton pour supprimer le dossier médical -->
        <form action="deleteMedicalRecord.do" method="post">
            <input type="hidden" name="id" value="${medicalRecord.id}">
            <button type="submit" class="btn btn-danger">Delete Medical Record</button>
        </form>
    </div>
</body>
</html>
