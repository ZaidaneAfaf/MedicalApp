<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Patient</title>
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
            <h2 class="text-xl font-semibold text-gray-800 text-center mb-4">Add Patient</h2>

            <form action="addAccount.do" method="post" class="space-y-3">
                <!-- Champ caché pour le type de compte -->
                <input type="hidden" name="type" value="patient">

                <!-- CIN -->
                <div>
                    <label for="cin" class="block text-sm text-gray-700 font-medium">CIN:</label>
                    <input type="text" id="cin" name="cin"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Prénom -->
                <div>
                    <label for="firstName" class="block text-sm text-gray-700 font-medium">First Name:</label>
                    <input type="text" id="firstName" name="firstName"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Nom -->
                <div>
                    <label for="lastName" class="block text-sm text-gray-700 font-medium">Last Name:</label>
                    <input type="text" id="lastName" name="lastName"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Date de naissance -->
                <div>
                    <label for="dateOfBirth" class="block text-sm text-gray-700 font-medium">Date of Birth:</label>
                    <input type="date" id="dateOfBirth" name="dateOfBirth"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Email -->
                <div>
                    <label for="email" class="block text-sm text-gray-700 font-medium">Email:</label>
                    <input type="email" id="email" name="email"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Numéro de téléphone -->
                <div>
                    <label for="phoneNumber" class="block text-sm text-gray-700 font-medium">Phone Number:</label>
                    <input type="text" id="phoneNumber" name="phoneNumber"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Mot de passe -->
                <div>
                    <label for="password" class="block text-sm text-gray-700 font-medium">Password:</label>
                    <input type="password" id="password" name="password"
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-1.5 text-sm"
                           required>
                </div>

                <!-- Boutons -->
                <div class="flex justify-between items-center">
                    <button type="submit"
                            class="bg-blue-600 text-white px-3 py-1 rounded-md shadow-md hover:bg-blue-700 transition-all text-sm">
                        Add
                    </button>
                    <a href="${pageContext.request.contextPath}/manageAccounts.do"
                       class="bg-gray-500 text-white px-3 py-1 rounded-md shadow-md hover:bg-gray-600 transition-all text-sm">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
