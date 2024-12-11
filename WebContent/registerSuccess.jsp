<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Successful</title>
    <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>
<body class="bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD] min-h-screen flex items-center justify-center">

    <!-- Logo en haut à gauche -->
    <div class="absolute top-4 left-4">
        <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-40 h-40 md:w-56 md:h-56 object-contain">
    </div>

    <!-- Contenu principal -->
    <div class="bg-white shadow-2xl rounded-2xl p-8 w-full max-w-md transform transition-all duration-700 ease-in-out animate-fade-in text-center">
        <h2 class="text-3xl font-semibold mb-6 text-gray-800">Registration Successful!</h2>
        <p class="text-gray-600">You can now <a href="login.do" class="text-blue-500 hover:underline transition duration-200 ease-in-out hover:text-blue-600">login</a> with your new credentials.</p>
    </div>
</body>
</html>
