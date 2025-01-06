<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Consultations</title>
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

        /* Couleurs pour les statuts */
        .status-valid {
            background-color: #d4edda;
        }
        .status-invalid {
            background-color: #f8d7da;
        }
        .status-na {
            background-color: #fff3cd;
        }

        .bg-custom-green {
            background-color: #02b898; /* Couleur de la sidebar */
        }

        .title-bg {
            background-color: white; /* Arrière-plan blanc */
            color: #02b898; /* Texte vert */
            padding: 10px; /* Ajouter un peu de padding pour le titre */
            border-radius: 5px; /* Ajouter des coins arrondis pour le titre */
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
    </style>
</head>
<body class="min-h-screen flex">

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
        <div class="container mx-auto p-4 bg-white rounded-lg shadow-md w-full max-w-4xl animate-fade-in">
            <h2 class="text-3xl font-bold text-gray-800 text-center mb-4 title-bg">Manage Consultations</h2>

            <!-- Filter Dropdown -->
            <div class="flex justify-end items-center mb-2">
                <form action="manageConsultations.do" method="get" class="flex items-center gap-2 max-w-sm w-full">
                    <label for="statusFilter" class="text-sm font-medium text-gray-700">Filter by Status:</label>
                    <select name="status" id="statusFilter" class="p-2 bg-gray-50 border rounded-md text-gray-700 shadow-sm focus:ring-teal-500 focus:border-teal-500 w-full" onchange="this.form.submit()">
                        <option value="">All</option>
                        <option value="N/A" ${statusFilter == 'N/A' ? 'selected' : ''}>N/A</option>
                        <option value="Valide" ${statusFilter == 'Valide' ? 'selected' : ''}>Valid</option>
                        <option value="Non Valide" ${statusFilter == 'Non Valide' ? 'selected' : ''}>Non Valide</option>
                    </select>
                </form>
            </div>

            <!-- Consultation Table -->
            <div class="overflow-x-auto mb-2">
                <table class="w-full text-left border-collapse">
                    <thead class="header-bg text-white">
                        <tr>
                            <th class="py-2 px-4 font-medium text-sm">Patient Name</th>
                            <th class="py-2 px-4 font-medium text-sm">Service Name</th>
                            <th class="py-2 px-4 font-medium text-sm">Date Requested</th>
                            <th class="py-2 px-4 font-medium text-sm">Rendez-vous</th>
                            <th class="py-2 px-4 font-medium text-sm">Status</th>
                            <th class="py-2 px-4 font-medium text-sm">Mutuelle</th>
                            <th class="py-2 px-4 font-medium text-sm text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <c:forEach var="request" items="${consultationRequests}">
                            <tr class="${request.status == 'Valide' ? 'status-valid' : request.status == 'Non Valide' ? 'status-invalid' : 'status-na'}">
                                <td class="py-2 px-4 text-gray-800">${request.patientName}</td>
                                <td class="py-2 px-4 text-gray-800">${request.serviceName}</td>
                                <td class="py-2 px-4 text-gray-800">${request.dateRequest}</td>
                                <td class="py-2 px-4 text-gray-800">
                                    <c:choose>
                                        <c:when test="${not empty request.rendezVous}">
                                            ${request.rendezVous}
                                        </c:when>
                                        <c:otherwise>
                                            Not Scheduled
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="py-2 px-4 text-gray-800">${request.status}</td>
                                <td class="py-2 px-4 text-gray-800">${request.mutuelle ? 'Yes' : 'No'}</td>
                                <td class="py-2 px-4 flex justify-center gap-3">
                                    <a href="updateConsultationStatus.do?id=${request.id}&status=Non Valide" class="btn-bg text-white px-3 py-1 rounded-md shadow-sm hover:bg-[#018a73] transition text-center">Non Valide</a>
                                    <a href="viewConsultationDetails.do?id=${request.id}" class="btn-bg text-white px-3 py-1 rounded-md shadow-sm hover:bg-[#018a73] transition text-center">View Details</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- Back to Home Button -->
            <div class="text-center">
                <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-[#018a73] transition text-center">Back to Home</a>
            </div>
        </div>
    </div>

    <!-- Particles Background -->
    <div id="particles-js"></div>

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
    </script>
</body>
</html>
