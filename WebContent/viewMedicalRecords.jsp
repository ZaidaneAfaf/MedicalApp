<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Medical Records</title>
    <!-- Ajout de Tailwind CSS via CDN -->
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link rel="stylesheet" href="client/css/bootstrap.min.css">
    <link rel="stylesheet" href="client/css/font-awesome.min.css">
    <link rel="stylesheet" href="client/css/animate.css">
    <link rel="stylesheet" href="client/css/owl.carousel.css">
    <link rel="stylesheet" href="client/css/owl.theme.default.min.css">
    <link rel="stylesheet" href="client/css/tooplate-style.css">
    <style>
        .nav-gradient {
            background: linear-gradient(to right, #E3F2FD, #5271FF, #E3F2FD);
        }
        .extended-bg {
            background: url('client/images/about-bg.jpg') no-repeat center center;
            background-size: cover;
            padding: 100px 0;
            position: relative;
            background-position: center 80%;
        }
        body {
            background: #f8f9fa;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .footer-section {
            background: #f8f9fa;
            color: #333;
            padding: 20px 0;
            text-align: center;
        }
        #particles-js {
            position: absolute;
            width: 100%;
            height: 100%;
            z-index: 1;
        }
        .form-container {
            position: relative;
            z-index: 2;
        }
        .beige-bg {
            background-color: #977D65;
            color: white;
        }
        .beige-bg-no-hover {
            background-color: #977D65;
            color: white;
        }
        .beige-bg:hover {
            background-color: #786450;
            color: white;
        }
        .dark-beige-border {
            border-color: #BC8F8F;
        }
        /* Nouvelle classe pour la première ligne du tableau */
        .table-header {
            background-color: #977D65;
            color: white;
        }

        .table-container {
            overflow-x: auto; /* Allow horizontal scrolling if the table is too wide */
        }

        .table-container table {
            width: 100%;
            min-width: 600px; /* Ensure the table has a minimum width */
        }

        .table-container th, .table-container td {
            white-space: nowrap; /* Prevent text from wrapping */
        }
    </style>
</head>
<body>
    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Navigation Bar -->
    <section class="navbar navbar-default navbar-static-top" role="navigation">
        <div class="container">
            <div class="navbar-header">
                <button class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
                    <span class="icon icon-bar"></span>
                    <span class="icon icon-bar"></span>
                    <span class="icon icon-bar"></span>
                </button>
                <a href="index.html" class="navbar-brand"><i class="fa fa-h-square"></i>ealth Center</a>
            </div>
            <div class="container mx-auto px-4 py-4 flex justify-between items-center">
                <!-- Liens de gauche -->
                <div class="flex space-x-6">
                    <a href="${pageContext.request.contextPath}/viewMedicalRecords.do" class="text-black hover:underline transition-transform transform hover:scale-105">Consult Medical Record</a>
                    <a href="viewPatientConsultations.do" class="text-black hover:underline transition-transform transform hover:scale-105 relative">
                        View My Consultations
                        <c:if test="${sessionScope.newConsultationCount > 0}">
                            <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">${sessionScope.newConsultationCount}</span>
                        </c:if>
                    </a>
                    <a href="requestConsultation.jsp" class="text-black hover:underline transition-transform transform hover:scale-105">Request Consultation</a>
                    <a href="payInvoice.do" class="text-black hover:underline transition-transform transform hover:scale-105 relative">
                        Pay Invoice
                        <c:if test="${sessionScope.unpaidConsultationCount > 0}">
                            <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">${sessionScope.unpaidConsultationCount}</span>
                        </c:if>
                    </a>
                </div>
                <!-- Lien de droite -->
                <div>
                    <a href="logout.jsp" class="text-black hover:underline transition-transform transform hover:scale-105">Logout</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Contenu principal -->
    <div class="flex-grow flex items-center justify-center p-8 form-container">
        <div class="bg-white shadow-2xl rounded-2xl p-8 w-full max-w-4xl">
            <!-- Section pour l'image et le sexe du patient -->
            <div class="flex items-center mb-6">
                <!-- Image du patient -->
                <c:if test="${not empty patientImageBase64}">
                    <img src="data:image/jpeg;base64,${patientImageBase64}" alt="Patient Image" class="w-24 h-24 rounded-full mr-6">
                </c:if>
                <!-- Titre et sexe -->
                <div>
                    <h2 class="text-2xl font-bold text-gray-800">My Medical Records</h2>
                    <c:if test="${not empty medicalRecords && not empty medicalRecords[0].sexe}">
                        <p class="text-gray-600">Sex: ${medicalRecords[0].sexe}</p>
                    </c:if>
                </div>
            </div>

            <!-- Table des enregistrements -->
            <c:if test="${not empty medicalRecords}">
                <div class="table-container">
                    <table class="min-w-full bg-white border border-gray-300 rounded-lg shadow-md overflow-hidden">
                        <thead class="table-header">
                            <tr>
                                <th class="py-3 px-4 text-left">Treatments</th>
                                <th class="py-3 px-4 text-left">Remarks</th>
                                <th class="py-3 px-4 text-left">Medical History</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="record" items="${medicalRecords}">
                                <tr class="border-b border-gray-300 hover:bg-gray-100 transition-colors">
                                    <td class="py-3 px-4">${record.traitements}</td>
                                    <td class="py-3 px-4">${record.remarques}</td>
                                    <td class="py-3 px-4">${record.antecedentsMedicaux}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>
            <c:if test="${empty medicalRecords}">
                <p class="text-gray-600 text-center">No medical records found.</p>
            </c:if>

            <!-- Bouton retour -->
            <div class="text-center mt-6">
                <a href="${pageContext.request.contextPath}/patientHome.jsp"
                   class="beige-bg text-white px-6 py-3 rounded-lg shadow-lg hover:bg-gray-700 transition-all transform hover:-translate-y-1 hover:shadow-xl">
                    Back to Home
                </a>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer class="footer-section">
        <div class="container mx-auto flex justify-between items-center px-4">
            <span class="text-black">Phone Number: +123 456 7890</span>
            <span class="text-black">Email Address: contact@example.com</span>
            <a href="privacyPolicy.jsp" class="text-black hover:underline">Privacy Policy</a>
        </div>
    </footer>

    <!-- SCRIPTS -->
    <script src="client/js/jquery.js"></script>
    <script src="client/js/bootstrap.min.js"></script>
    <script src="client/js/jquery.sticky.js"></script>
    <script src="client/js/jquery.stellar.min.js"></script>
    <script src="client/js/wow.min.js"></script>
    <script src="client/js/smoothscroll.js"></script>
    <script src="client/js/owl.carousel.min.js"></script>
    <script src="client/js/custom.js"></script>
    <!-- Particles.js -->
    <script src="https://cdn.jsdelivr.net/npm/particles.js@2.0.0/particles.min.js"></script>
    <script>
        particlesJS("particles-js", {
            "particles": {
                "number": { "value": 80, "density": { "enable": true, "value_area": 800 } },
                "color": { "value": "#93C572" },
                "shape": { "type": "circle" },
                "opacity": { "value": 0.5, "random": false },
                "size": { "value": 8, "random": true },
                "line_linked": { "enable": true, "distance": 150, "color": "#93C572", "opacity": 0.4, "width": 1 },
                "move": { "enable": true, "speed": 2, "direction": "none", "random": false, "straight": false, "out_mode": "out" }
            },
            "interactivity": {
                "detect_on": "canvas",
                "events": {
                    "onhover": { "enable": true, "mode": "grab" },
                    "onclick": { "enable": true, "mode": "push" },
                    "resize": true
                },
                "modes": {
                    "grab": { "distance": 140, "line_linked": { "opacity": 1 } },
                    "bubble": { "distance": 400, "size": 40, "duration": 2, "opacity": 8, "speed": 3 },
                    "repulse": { "distance": 200, "duration": 0.4 },
                    "push": { "particles_nb": 4 },
                    "remove": { "particles_nb": 2 }
                }
            },
            "retina_detect": true
        });
    </script>
</body>
</html>
