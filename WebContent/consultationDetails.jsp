<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Consultation Details</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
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

    <!-- Logo en haut à gauche -->
    <div class="absolute top-4 left-4">
        <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-48 h-48 object-contain">
    </div>

    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Conteneur principal pour centrer le formulaire -->
    <div class="flex-grow flex items-center justify-center p-6">
        <div class="container mx-auto p-6 bg-white rounded-lg shadow-lg w-full max-w-lg animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-center btn-bg text-white">Consultation Details</h2>

            <form action="updateConsultationStatus.do" method="post">
                <input type="hidden" name="id" value="${consultationDetails.id}">

                <!-- Status -->
                <div class="mb-4">
                    <label for="status" class="block text-sm font-medium text-gray-700">Status</label>
                    <select
                        id="status"
                        name="status"
                        class="mt-1 p-2 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-teal-500 focus:border-teal-500"
                    >
                        <option value="Valide" ${consultationDetails.status == 'Validé' ? 'selected' : ''}>Valide</option>
                    </select>
                </div>

                <!-- Appointment Date -->
                <div class="mb-4">
                    <label for="appointmentDate" class="block text-sm font-medium text-gray-700">Appointment Date</label>
                    <input
                        type="date"
                        id="appointmentDate"
                        name="appointmentDate"
                        required
                        class="mt-1 p-2 block w-full border border-gray-300 rounded-md shadow-sm"
                    />
                </div>

                <!-- Appointment Time -->
                <div class="mb-4">
                    <label for="appointmentTime" class="block text-sm font-medium text-gray-700">Appointment Time</label>
                    <input
                        type="time"
                        id="appointmentTime"
                        name="appointmentTime"
                        required
                        class="mt-1 p-2 block w-full border border-gray-300 rounded-md shadow-sm"
                    />
                </div>

                <!-- Buttons -->
                <div class="text-center mt-6">
                    <button
                        type="submit"
                        class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all"
                    >
                        Update Consultation
                    </button>
                </div>
            </form>

            <div class="text-center mt-4">
                <a
                    href="${pageContext.request.contextPath}/adminHome.jsp"
                    class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all"
                >
                    Back to Home
                </a>
            </div>
        </div>
    </div>

</body>
</html>
