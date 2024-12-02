<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
</head>
<body class="bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD] min-h-screen flex items-center justify-center">

    <!-- Logo en haut à gauche -->
    <div class="absolute top-4 left-4">
        <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-40 h-40 md:w-56 md:h-56 object-contain">
    </div>

    <!-- Formulaire de connexion -->
    <div class="bg-white shadow-2xl rounded-2xl p-8 w-full max-w-md transform transition-all duration-700 ease-in-out animate-fade-in">
        <h3 class="text-3xl font-semibold mb-6 text-gray-800 text-center">Login</h3>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="mb-6">
                <label for="cin" class="block text-sm font-medium text-gray-700">CIN</label>
                <input type="text" id="cin" name="cin" class="mt-1 block w-full p-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-gray-500 focus:border-gray-500 transition duration-200 ease-in-out" required>
            </div>

            <div class="mb-6">
                <label for="password" class="block text-sm font-medium text-gray-700">Password</label>
                <input type="password" id="password" name="password" class="mt-1 block w-full p-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-gray-500 focus:border-gray-500 transition duration-200 ease-in-out" required>
            </div>

            <button type="submit" class="w-full bg-[#5271FF] text-white py-3 rounded-lg shadow-md hover:bg-[#0039CB] transition duration-300 transform hover:scale-105 focus:outline-none focus:ring-4 focus:ring-[#5271FF] focus:ring-opacity-50">
                Login
            </button>
        </form>

        <!-- Lien d'inscription sous le formulaire -->
        <div class="mt-6 text-center">
            <p class="text-gray-600">Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp" class="text-blue-500 hover:underline transition duration-200 ease-in-out hover:text-blue-600">Register here</a></p>
        </div>
    </div>
</body>
</html>