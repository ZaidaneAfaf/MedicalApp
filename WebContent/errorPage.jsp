<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <!-- Ajout de Tailwind CSS via CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-r from-gray-100 to-blue-200 min-h-screen flex items-center justify-center">
    <div class="bg-white p-8 rounded-lg shadow-lg text-center">
        <h2 class="text-2xl font-bold mb-4 text-red-600">Error</h2>
        <p class="text-gray-800 mb-6">${errorMessage}</p>
        <a href="${pageContext.request.contextPath}/adminHome.jsp" class="bg-gray-600 text-white px-6 py-3 rounded-md shadow-lg hover:bg-gray-700 transition-all transform hover:-translate-y-1 hover:shadow-xl">
            Back to Home
        </a>
    </div>
</body>
</html>