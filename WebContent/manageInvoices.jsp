<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Invoices</title>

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
        <div class="container mx-auto bg-white p-6 rounded-lg shadow-md mt-4 w-full max-w-4xl animate-fade-in">
            <h2 class="text-2xl font-bold mb-4 text-center btn-bg text-white">Manage Invoices</h2>

            <form action="updateConsultationPrices.do" method="post">
                <div class="bg-white p-5 rounded-lg shadow-md">
                    <table class="min-w-full bg-white border border-gray-300">
                        <thead class="header-bg text-white">
                            <tr>
                                <th class="py-2 px-4">Consultation ID</th>
                                <th class="py-2 px-4">Patient Name</th>
                                <th class="py-2 px-4">Service Name</th>
                                <th class="py-2 px-4">Status</th>
                                <th class="py-2 px-4">Price (MAD)</th>
                                <th class="py-2 px-4">Status Payment</th>
                                <th class="py-2 px-4">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="consultation" items="${consultations}">
                                <tr class="border-b border-gray-300">
                                    <td class="py-2 px-4">${consultation.id}</td>
                                    <td class="py-2 px-4">${consultation.patientName}</td>
                                    <td class="py-2 px-4">${consultation.serviceName}</td>
                                    <td class="py-2 px-4">${consultation.status}</td>
                                    <td class="py-2 px-4">
                                        <input type="hidden" name="consultationIds" value="${consultation.id}">
                                        <input type="number" class="form-control w-full p-2 border border-gray-300 rounded-md" name="prices" value="${consultation.price}" step="0.01" min="0" readonly>
                                    </td>
                                    <td class="py-2 px-4">
                                        <c:choose>
                                            <c:when test="${consultation.statusPayment == 'Paid'}">
                                                <span class="inline-block py-1 px-2 rounded-full text-xs font-semibold bg-green-200 text-green-800">Paid</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="inline-block py-1 px-2 rounded-full text-xs font-semibold bg-red-200 text-red-800">Unpaid</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="py-2 px-4">
                                        <button type="button" class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700" onclick="generateInvoice(${consultation.id})">Generate Invoice</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
                <div class="text-center mt-4">
                    <button type="submit" class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700">Save Prices</button>
                </div>
            </form>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700">Back to Home</a>
            </div>
        </div>
    </div>

    <script>
        function generateInvoice(consultationId) {
            window.location.href = 'generateInvoice.do?consultationId=' + consultationId;
        }
    </script>

</body>
</html>
