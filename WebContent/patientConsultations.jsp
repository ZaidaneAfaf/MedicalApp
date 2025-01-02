<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Consultation Requests</title>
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
            background: #f8f9fa; /* Change to a light background color */
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .footer-section {
            background: #f8f9fa; /* Change to a light background color */
            color: #333;
            padding: 20px 0;
            text-align: center;
        }
        #particles-js {
            position: absolute;
            width: 100%;
            height: 100%;
            z-index: 1; /* Ensure particles are behind the form but above the background */
        }
        .content-container {
            position: relative;
            z-index: 2; /* Ensure the content is above the particles */
        }
        .beige-bg {
            background-color: #977D65; /* Couleur beige foncé */
            color: white; /* Couleur du texte pour contraste */
        }
        .beige-bg-no-hover {
            background-color: #977D65; /* Couleur beige foncé */
            color: white; /* Couleur du texte pour contraste */
        }
        .beige-bg:hover {
            background-color:#786450; 
            color: white;/* Couleur beige encore plus foncée au survol */
        }
        .dark-beige-border {
            border-color: #BC8F8F; /* Couleur marron beige plus foncée pour la bordure */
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
                    <a href="${pageContext.request.contextPath}/viewMedicalRecords.do"
                       class="text-black hover:underline transition-transform transform hover:scale-105">
                        Consult Medical Record
                    </a>
                    <a href="viewPatientConsultations.do"
                       class="text-black hover:underline transition-transform transform hover:scale-105 relative">
                        View My Consultations
                        <c:if test="${sessionScope.newConsultationCount > 0}">
                            <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                                ${sessionScope.newConsultationCount}
                            </span>
                        </c:if>
                    </a>
                    <a href="requestConsultation.jsp"
                       class="text-black hover:underline transition-transform transform hover:scale-105">
                        Request Consultation
                    </a>
                    <a href="payInvoice.do"
                       class="text-black hover:underline transition-transform transform hover:scale-105 relative">
                        Pay Invoice
                        <c:if test="${sessionScope.unpaidInvoicesCount > 0}">
                            <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                                ${sessionScope.unpaidInvoicesCount}
                            </span>
                        </c:if>
                    </a>
                </div>
                <!-- Lien de droite -->
                <div>
                    <a href="logout.jsp"
                       class="text-black hover:underline transition-transform transform hover:scale-105">
                        Logout
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- Main Content -->
    <div class="flex-grow flex items-center justify-center p-10 content-container">
        <div class="container mx-auto max-w-7xl bg-white p-16 rounded-2xl shadow-2xl animate-fade-in">
            <h2 class="text-4xl font-bold mb-10 text-center text-gray-800 dark-beige-border p-4 rounded-2xl">My Consultation Requests</h2>

            <table class="min-w-full bg-white border border-gray-300 rounded-2xl shadow-md overflow-hidden">
                <thead class="beige-bg-no-hover text-white">
                    <tr>
                        <th class="py-4 px-6 text-left text-lg">Service Name</th>
                        <th class="py-4 px-6 text-left text-lg">Date Requested</th>
                        <th class="py-4 px-6 text-left text-lg">Rendez-vous</th>
                        <th class="py-4 px-6 text-left text-lg">Status</th>
                        <th class="py-4 px-6 text-left text-lg">Mutuelle</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="request" items="${consultationRequests}">
                        <tr class="border-b border-gray-300 hover:bg-gray-100 transition-colors">
                            <td class="py-4 px-6 text-lg">${request.serviceName}</td>
                            <td class="py-4 px-6 text-lg">${request.dateRequest}</td>
                            <td class="py-4 px-6 text-lg">
                                <c:choose>
                                    <c:when test="${not empty request.rendezVous}">
                                        ${request.rendezVous}
                                    </c:when>
                                    <c:otherwise>
                                        Not Scheduled
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="py-4 px-6 text-lg">
                                <span class="py-1 px-3 rounded-md
                                    <c:choose>
                                        <c:when test="${request.status == 'Valid'}">
                                            bg-green-200 text-green-800
                                        </c:when>
                                        <c:when test="${request.status == 'Non Valid'}">
                                            bg-red-200 text-red-800
                                        </c:when>
                                        <c:otherwise>
                                            bg-yellow-200 text-yellow-800
                                        </c:otherwise>
                                    </c:choose>
                                ">
                                    ${request.status}
                                </span>
                            </td>
                            <td class="py-4 px-6 text-lg">${request.mutuelle ? 'Yes' : 'No'}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="text-center mt-10">
                <a href="${pageContext.request.contextPath}/patientHome.jsp"
                   class="beige-bg text-white px-8 py-4 rounded-lg shadow-lg transition-all transform hover:-translate-y-1 hover:shadow-xl text-lg">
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
                "number": {
                    "value": 80,
                    "density": {
                        "enable": true,
                        "value_area": 800
                    }
                },
                "color": {
                    "value": "#6B8E23" // Couleur vert plus foncée
                },
                "shape": {
                    "type": "circle",
                    "stroke": {
                        "width": 0,
                        "color": "#000000"
                    },
                    "polygon": {
                        "nb_sides": 5
                    },
                    "image": {
                        "src": "img/github.svg",
                        "width": 100,
                        "height": 100
                    }
                },
                "opacity": {
                    "value": 0.5,
                    "random": false,
                    "anim": {
                        "enable": false,
                        "speed": 1,
                        "opacity_min": 0.1,
                        "sync": false
                    }
                },
                "size": {
                    "value": 8, // Taille des particules
                    "random": true,
                    "anim": {
                        "enable": false,
                        "speed": 40,
                        "size_min": 0.1,
                        "sync": false
                    }
                },
                "line_linked": {
                    "enable": true,
                    "distance": 150,
                    "color": "#6B8E23", // Couleur vert plus foncée pour les lignes
                    "opacity": 0.4,
                    "width": 1
                },
                "move": {
                    "enable": true,
                    "speed": 2, // Vitesse de mouvement des particules
                    "direction": "none",
                    "random": false,
                    "straight": false,
                    "out_mode": "out",
                    "bounce": false,
                    "attract": {
                        "enable": false,
                        "rotateX": 600,
                        "rotateY": 1200
                    }
                }
            },
            "interactivity": {
                "detect_on": "canvas",
                "events": {
                    "onhover": {
                        "enable": true,
                        "mode": "grab"
                    },
                    "onclick": {
                        "enable": true,
                        "mode": "push"
                    },
                    "resize": true
                },
                "modes": {
                    "grab": {
                        "distance": 140,
                        "line_linked": {
                            "opacity": 1
                        }
                    },
                    "bubble": {
                        "distance": 400,
                        "size": 40,
                        "duration": 2,
                        "opacity": 8,
                        "speed": 3
                    },
                    "repulse": {
                        "distance": 200,
                        "duration": 0.4
                    },
                    "push": {
                        "particles_nb": 4
                    },
                    "remove": {
                        "particles_nb": 2
                    }
                }
            },
            "retina_detect": true
        });
    </script>
</body>
</html>
