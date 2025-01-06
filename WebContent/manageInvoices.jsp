<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Invoices</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <style>
        /* Couleur de fond pour la navbar */
        .navbar-bg {
            background: #5271FF;
        }

        /* Couleur pour les noms de colonnes */
        .header-bg {
            background: #02b898; /* Couleur de la sidebar */
        }

        /* Couleur pour les boutons */
        .btn-bg {
            background: #02b898; /* Couleur de la sidebar */
        }

        .bg-custom-green {
            background-color: #02b898; /* Couleur de la sidebar */
        }

        #particles-js {
            position: absolute;
            width: calc(100% - 16rem); /* Adjust width to avoid sidebar */
            height: 100%;
            left: 16rem; /* Adjust left position to avoid sidebar */
            top: 0;
            z-index: 1; /* Ensure particles are behind the form but above the background */
        }

        .form-container {
            position: relative;
            z-index: 2; /* Ensure the form is above the particles */
        }

        body {
            background-color: #f0f0f0; /* Couleur de fond légèrement grise */
        }

        .title-bg {
            background: #ffffff; /* Couleur de fond pour le titre */
            color: #02b898; /* Couleur du texte pour le titre */
        }
    </style>
</head>
<body class="min-h-screen flex">

    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Sidebar -->
    <div class="w-64 bg-custom-green text-white p-4">
        <h2 class="text-2xl font-bold mb-6">Admin Panel</h2>
        <ul class="space-y-4">
            <li>
                <a href="${pageContext.request.contextPath}/manageAccounts.do" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200">
                    Manage Accounts
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/manageConsultations.do" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200 relative">
                    Manage Consultations
                    <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                        ${sessionScope.naStatusCount}
                    </span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/manageMedicalRecords.do" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200">
                    Manage Medical Records
                </a>
            </li>
            <li>
                <a href="manageInvoices.do" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200 relative">
                    Manage Invoices
                    <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                        ${sessionScope.unpaidInvoicesCount}
                    </span>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/manageServices.do" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200">
                    Manage Medical Services
                </a>
            </li>
            <li>
                <a href="logout.jsp" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200">
                    Logout
                </a>
            </li>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="flex-grow flex items-center justify-center p-6 form-container">
        <div class="container mx-auto bg-white p-6 rounded-lg shadow-md mt-4 w-full max-w-4xl animate-fade-in">
            <h2 class="text-2xl font-bold mb-4 text-center title-bg py-2 rounded-lg">Manage Invoices</h2>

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
                    "value": "#02b898" // Couleur de la sidebar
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
                    "value": 8, // Augmenter encore la taille des particules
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
                    "color": "#02b898", // Couleur de la sidebar pour les lignes
                    "opacity": 0.4,
                    "width": 1
                },
                "move": {
                    "enable": true,
                    "speed": 2, // Ralentir le mouvement des particules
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

        function generateInvoice(consultationId) {
            window.location.href = 'generateInvoice.do?consultationId=' + consultationId;
        }
    </script>
</body>
</html>
