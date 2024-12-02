<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Medical Record</title>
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
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-md text-center animate-fade-in">
            <h2 class="text-3xl font-bold mb-4 text-center btn-bg text-white">Update Medical Record for Patient: ${medicalRecord.patientName}</h2>
            <form action="submitUpdatedMedicalRecord.do" method="post">
                <input type="hidden" name="recordId" value="${medicalRecord.id}">

                <div class="mb-4">
                    <label for="traitements" class="block text-gray-700 text-sm font-bold mb-2">Treatments:</label>
                    <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline" name="traitements" id="traitements">${medicalRecord.traitements}</textarea>
                </div>

                <div class="mb-4">
                    <label for="remarques" class="block text-gray-700 text-sm font-bold mb-2">Remarks:</label>
                    <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline" name="remarques" id="remarques">${medicalRecord.remarques}</textarea>
                </div>

                <div class="mb-4">
                    <label for="antecedents_medicaux" class="block text-gray-700 text-sm font-bold mb-2">Medical History:</label>
                    <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline" name="antecedents_medicaux" id="antecedents_medicaux">${medicalRecord.antecedentsMedicaux}</textarea>
                </div>

                <button type="submit" class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all">Save Changes</button>
            </form>
        </div>
    </div>
</body>
</html>
