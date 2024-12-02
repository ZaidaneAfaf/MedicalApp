<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Accounts</title>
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
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-4xl animate-fade-in flex flex-col overflow-hidden">
            <h2 class="text-2xl font-bold mb-4 text-gray-800 text-center">Manage Accounts</h2>

            <!-- Account Type Selection -->
            <form action="manageAccounts.do" method="get" class="mb-4 w-full max-w-xs mx-auto">
                <label for="accountType" class="block text-sm font-medium text-gray-700">Select Account Type:</label>
                <select name="type" id="accountType" class="mt-1 block w-full p-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-gray-500 focus:border-gray-500" onchange="this.form.submit()">
                    <option value="doctor" ${accountType == 'doctor' ? 'selected' : ''}>Doctor</option>
                    <option value="patient" ${accountType == 'patient' ? 'selected' : ''}>Patient</option>
                </select>
            </form>

            <!-- Action Buttons -->
            <div class="flex flex-wrap justify-end gap-2 mb-4">
                <a href="${pageContext.request.contextPath}/addPatient.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 hover:shadow-lg transform hover:-translate-y-1 transition-all">Add Patient</a>
                <a href="${pageContext.request.contextPath}/addDoctor.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 hover:shadow-lg transform hover:-translate-y-1 transition-all">Add Doctor</a>
            </div>

            <!-- Account Table -->
            <div class="bg-white p-4 rounded-lg shadow-md w-full overflow-x-auto">
                <table class="min-w-full bg-white border border-gray-300">
                    <thead class="header-bg text-white">
                        <tr>
                            <th class="py-2 px-4">CIN</th>
                            <th class="py-2 px-4">First Name</th>
                            <th class="py-2 px-4">Last Name</th>
                            <th class="py-2 px-4">Email</th>
                            <th class="py-2 px-4">Phone</th>
                            <th class="py-2 px-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="account" items="${accounts}">
                            <tr class="border-b border-gray-300">
                                <td class="py-2 px-4">${account.cin}</td>
                                <td class="py-2 px-4">${account.firstName}</td>
                                <td class="py-2 px-4">${account.lastName}</td>
                                <td class="py-2 px-4">${account.email}</td>
                                <td class="py-2 px-4">${account.phoneNumber}</td>
                                <td class="py-2 px-4">
                                    <div class="flex space-x-4">
                                        <!-- View Button -->
                                        <a href="viewAccount.do?id=${account.id}&type=${accountType}"
                                           class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 hover:shadow-lg transform hover:-translate-y-1 transition-all flex items-center space-x-2">
                                            <!-- Icon View -->
                                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" class="w-6 h-6">
                                                <path d="M12 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6Z" />
                                                <path fill-rule="evenodd" d="M1.323 11.447C2.811 6.976 7.028 3.75 12.001 3.75c4.97 0 9.185 3.223 10.675 7.69.12.362.12.752 0 1.113-1.487 4.471-5.705 7.697-10.677 7.697-4.97 0-9.186-3.223-10.675-7.69a1.762 1.762 0 0 1 0-1.113ZM17.25 12a5.25 5.25 0 1 1-10.5 0 5.25 5.25 0 0 1 10.5 0Z" clip-rule="evenodd" />
                                            </svg>
                                            <span>View</span>
                                        </a>
                                        <!-- Edit Button -->
                                        <a href="editAccount.do?id=${account.id}&type=${accountType}"
                                           class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 hover:shadow-lg transform hover:-translate-y-1 transition-all flex items-center space-x-2">
                                            <!-- Icon Edit -->
                                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" class="w-6 h-6">
                                                <path d="M21.731 2.269a2.625 2.625 0 0 0-3.712 0l-1.157 1.157 3.712 3.712 1.157-1.157a2.625 2.625 0 0 0 0-3.712ZM19.513 8.199l-3.712-3.712-8.4 8.4a5.25 5.25 0 0 0-1.32 2.214l-.8 2.685a.75.75 0 0 0 .933.933l2.685-.8a5.25 5.25 0 0 0 2.214-1.32l8.4-8.4Z" />
                                                <path d="M5.25 5.25a3 3 0 0 0-3 3v10.5a3 3 0 0 0 3 3h10.5a3 3 0 0 0 3-3V13.5a.75.75 0 0 0-1.5 0v5.25a1.5 1.5 0 0 1-1.5 1.5H5.25a1.5 1.5 0 0 1-1.5-1.5V8.25a1.5 1.5 0 0 1 1.5-1.5h5.25a.75.75 0 0 0 0-1.5H5.25Z" />
                                            </svg>
                                            <span>Edit</span>
                                        </a>
                                        <!-- Delete Button -->
                                        <a href="deleteAccount.do?id=${account.id}&type=${accountType}"
                                           onclick="return confirm('Are you sure?');"
                                           class="hover:scale-110 transition-all text-red-600">
                                            <!-- Icon Delete -->
                                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" class="w-6 h-6 hover:text-red-700">
                                                <path d="M3.375 3C2.339 3 1.5 3.84 1.5 4.875v.75c0 1.036.84 1.875 1.875 1.875h17.25c1.035 0 1.875-.84 1.875-1.875v-.75C22.5 3.839 21.66 3 20.625 3H3.375Z" />
                                                <path fill-rule="evenodd" d="m3.087 9 .54 9.176A3 3 0 0 0 6.62 21h10.757a3 3 0 0 0 2.995-2.824L20.913 9H3.087Zm6.133 2.845a.75.75 0 0 1 1.06 0l1.72 1.72 1.72-1.72a.75.75 0 1 1 1.06 1.06l-1.72 1.72 1.72 1.72a.75.75 0 1 1-1.06 1.06L12 15.685l-1.72 1.72a.75.75 0 1 1-1.06-1.06l1.72-1.72-1.72-1.72a.75.75 0 1 1 1.06-1.06L12 15.685l-1.72 1.72a.75.75 0 1 1-1.06-1.06l1.72-1.72-1.72-1.72a.75.75 0 1 1 1.06-1.06Z" clip-rule="evenodd" />
                                            </svg>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- Back to Home Button -->
            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 hover:shadow-lg transform hover:-translate-y-1 transition-all">Back to Home</a>
            </div>
        </div>
    </div>

</body>
</html>
