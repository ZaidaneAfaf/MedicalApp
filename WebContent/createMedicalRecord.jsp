<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Medical Record</title>
</head>
<body>
    <h2>Create Medical Record for Consultation #${consultationId}</h2>

<form action="submitMedicalRecord.do" method="post">
    <!-- Ensure that consultationId and patientId are passed -->
    <input type="hidden" name="consultationId" value="${consultationId}" />
    <input type="hidden" name="patientId" value="${consultation.patientId}" /> <!-- Ensure patientId is passed -->

    <label for="doctorId">Assign Doctor:</label>
    <select name="doctorId" id="doctorId">
        <c:forEach var="doctor" items="${doctors}">
            <option value="${doctor.id}">${doctor.nom} ${doctor.prenom}</option>
        </c:forEach>
    </select>

    <label for="traitements">Treatments:</label>
    <textarea name="traitements" id="traitements"></textarea>

    <label for="remarques">Remarks:</label>
    <textarea name="remarques" id="remarques"></textarea>

    <label for="antecedents_medicaux">Medical History:</label>
    <textarea name="antecedents_medicaux" id="antecedents_medicaux"></textarea>

    <button type="submit">Create Medical Record</button>
</form>



</body>
</html>
