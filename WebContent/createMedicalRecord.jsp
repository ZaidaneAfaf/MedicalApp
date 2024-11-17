<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Medical Record</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            margin-top: 50px;
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        h2 {
            margin-bottom: 30px;
        }
        .btn-primary {
            background-color: #007bff;
            border-color: #007bff;
        }
        .btn-secondary {
            background-color: #6c757d;
            border-color: #6c757d;
        }
    </style>
</head>
<body>
<div class="container">
    <h2 class="text-center">Create Medical Record for Consultation #${consultationId}</h2>
    
    <form action="submitMedicalRecord.do" method="post">
        <input type="hidden" name="consultationId" value="${consultationId}" />
        <input type="hidden" name="patientId" value="${patientId}" />
        <input type="hidden" name="serviceId" value="${serviceId}" />

        <!-- Doctor Selection -->
        <div class="form-group">
            <label for="doctorId"><strong>Assign Doctor:</strong></label>
            <select name="doctorId" id="doctorId" class="form-control" required>
                <option value="" disabled selected>Select a doctor</option>
                <c:forEach var="doctor" items="${doctors}">
                    <option value="${doctor.id}">${doctor.nom} ${doctor.prenom}</option>
                </c:forEach>
            </select>
        </div>

        <!-- Hidden Fields -->
        <input type="hidden" name="traitements" id="traitements" value=""/>
        <input type="hidden" name="remarques" id="remarques" value=""/>
        <input type="hidden" name="antecedents_medicaux" id="antecedents_medicaux" value=""/>

        <!-- Buttons -->
        <div class="text-center">
            <button type="submit" class="btn btn-primary">Create Medical Record</button>
            <a href="manageMedicalRecords.do" class="btn btn-secondary">Cancel</a>
        </div>
    </form>
</div>

<!-- Bootstrap JS and Dependencies -->
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.11.0/umd/popper.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
</body>
</html>
