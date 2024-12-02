<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Service</title>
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

        /* Couleurs pour les statuts */
        .status-valid {
            background-color: #d4edda;
        }
        .status-invalid {
            background-color: #f8d7da;
        }
        .status-na {
            background-color: #fff3cd;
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
        <div class="bg-white p-6 rounded-lg shadow-md w-full max-w-sm animate-fade-in">
            <h2 class="text-xl font-semibold text-gray-800 text-center mb-4">Edit Service</h2>

            <form action="${pageContext.request.contextPath}/updateService.do" method="post" class="space-y-3">
                <input type="hidden" name="id" value="${service.id}">

                <!-- Service Name -->
                <div>
                    <label for="nomService" class="block text-sm text-gray-700 font-medium">Service Name:</label>
                    <input type="text" id="nomService" name="nomService" value="${service.nomService}"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Price -->
                <div>
                    <label for="price" class="block text-sm text-gray-700 font-medium">Price:</label>
                    <input type="number" id="price" name="price" step="0.01" value="${service.price}"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Boutons -->
                <div class="flex justify-between items-center">
                    <button type="submit"
                            class="bg-blue-600 text-white px-3 py-1 rounded-md shadow-md hover:bg-blue-700 transition-all text-sm">
                        Update Service
                    </button>
                    <a href="${pageContext.request.contextPath}/manageServices.do"
                       class="bg-gray-500 text-white px-3 py-1 rounded-md shadow-md hover:bg-gray-600 transition-all text-sm">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
