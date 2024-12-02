<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Create Medical Record</title>>
    <style>
        /* Couleur de fond pour la navbar */
        .navbar-bg {
            background: #5271FF;
        }

        /* Couleur pour les noms de colonnes */
        .header-bg {
            background: #5271FF;
        }

        /* Couleur pour les boutons */
        .btn-bg {
            background: #5271FF;
        }
    </style>
</head>
<body class="min-h-screen flex flex-col bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD]">

    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Logo en haut à gauche -->
    <div class="absolute top-4 left-4">
        <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-48 h-48 object-contain">
    </div>

    <!-- Main Content -->
    <div class="flex-grow flex items-center justify-center p-6">
        <div class="bg-white shadow-lg rounded-lg p-8 w-full max-w-2xl text-center animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-center btn-bg text-white">Create Medical Record for Consultation </h2>

            <form action="submitMedicalRecord.do" method="post" class="space-y-4">
                <input type="hidden" name="consultationId" value="${consultationId}" />
                <input type="hidden" name="patientId" value="${patientId}" />
                <input type="hidden" name="serviceId" value="${serviceId}" />

                <!-- Doctor Selection -->
                <div class="mb-4">
                    <label for="doctorId" class="block text-sm font-medium text-gray-700"><strong>Assign Doctor:</strong></label>
                    <select name="doctorId" id="doctorId" class="mt-1 p-2 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-teal-500 focus:border-teal-500" required>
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
                <div class="text-center mt-6 space-x-4">
                    <button type="submit" class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all">
                        Create Medical Record
                    </button>
                    <a href="manageMedicalRecords.do" class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>

</body>
</html>
