<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Account</title>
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
        <div class="bg-white shadow-md rounded-lg p-6 w-full max-w-2xl animate-fade-in flex flex-col">
            <h2 class="text-2xl font-bold mb-4 text-center btn-bg text-white">
                Edit ${accountType == 'doctor' ? 'Doctor' : 'Patient'} Account
            </h2>

            <form action="submitEditAccount.do" method="post" class="grid grid-cols-2 gap-4">
                <!-- Hidden Fields -->
                <input type="hidden" name="id" value="${account.id}">
                <input type="hidden" name="type" value="${accountType}">

                <!-- CIN -->
                <div>
                    <label for="cin" class="block text-gray-700 font-medium">CIN:</label>
                    <input type="text" id="cin" name="cin"
                           value="${account.cin}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- First Name -->
                <div>
                    <label for="firstName" class="block text-gray-700 font-medium">First Name:</label>
                    <input type="text" id="firstName" name="firstName"
                           value="${account.firstName}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Last Name -->
                <div>
                    <label for="lastName" class="block text-gray-700 font-medium">Last Name:</label>
                    <input type="text" id="lastName" name="lastName"
                           value="${account.lastName}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Email -->
                <div>
                    <label for="email" class="block text-gray-700 font-medium">Email:</label>
                    <input type="email" id="email" name="email"
                           value="${account.email}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Phone Number -->
                <div>
                    <label for="phoneNumber" class="block text-gray-700 font-medium">Phone Number:</label>
                    <input type="text" id="phoneNumber" name="phoneNumber"
                           value="${account.phoneNumber}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Password -->
                <div>
                    <label for="password" class="block text-gray-700 font-medium">Password:</label>
                    <input type="text" id="password" name="password"
                           value="${account.password}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Doctor-Specific Field -->
                <c:if test="${accountType == 'doctor'}">
                    <div>
                        <label for="idService" class="block text-gray-700 font-medium">Service ID:</label>
                        <input type="number" id="idService" name="idService"
                               value="${account.serviceId}" required
                               class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                    </div>
                </c:if>

                <!-- Patient-Specific Field -->
                <c:if test="${accountType == 'patient'}">
                    <div>
                        <label for="dateOfBirth" class="block text-gray-700 font-medium">Date of Birth:</label>
                        <input type="date" id="dateOfBirth" name="dateOfBirth"
                               value="${account.dateOfBirth}" required
                               class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                    </div>
                </c:if>

                <!-- Buttons -->
                <div class="col-span-2 flex justify-between items-center mt-4">
                    <button type="submit"
                            class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 transition-all">
                        Save Changes
                    </button>
                    <a href="manageAccounts.do?type=${accountType}"
                       class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 transition-all">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>

</body>
</html>
