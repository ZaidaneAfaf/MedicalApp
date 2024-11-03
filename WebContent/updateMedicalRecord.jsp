<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Medical Record</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<div class="container">
    <h2>Update Medical Record for Patient: ${medicalRecord.patientName}</h2>
    <form action="submitUpdatedMedicalRecord.do" method="post">

        <input type="hidden" name="recordId" value="${medicalRecord.id}" />

        <div class="form-group">
            <label for="traitements">Treatments:</label>
            <textarea class="form-control" name="traitements" id="traitements">${medicalRecord.traitements}</textarea>
        </div>

        <div class="form-group">
            <label for="remarques">Remarks:</label>
            <textarea class="form-control" name="remarques" id="remarques">${medicalRecord.remarques}</textarea>
        </div>

        <div class="form-group">
            <label for="antecedents_medicaux">Medical History:</label>
            <textarea class="form-control" name="antecedents_medicaux" id="antecedents_medicaux">${medicalRecord.antecedentsMedicaux}</textarea>
        </div>

        <button type="submit" class="btn btn-success">Save Changes</button>
    </form>
</div>
</body>
</html>
