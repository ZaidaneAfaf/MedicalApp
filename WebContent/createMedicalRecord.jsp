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
        <input type="hidden" name="consultationId" value="${consultationId}" />
        <input type="hidden" name="patientId" value="${patientId}" />
        <input type="hidden" name="serviceId" value="${serviceId}" />

        <label for="doctorId">Assign Doctor:</label>
        <select name="doctorId" id="doctorId">
            <c:forEach var="doctor" items="${doctors}">
                <option value="${doctor.id}">${doctor.nom} ${doctor.prenom}</option>
            </c:forEach>
        </select>

        <!-- Hidden inputs for Treatments, Remarks, and Medical History -->
        <input type="hidden" name="traitements" id="traitements" value=""/>
        <input type="hidden" name="remarques" id="remarques" value=""/>
        <input type="hidden" name="antecedents_medicaux" id="antecedents_medicaux" value=""/>

        <button type="submit">Create Medical Record</button>
    </form>
</body>
</html>
