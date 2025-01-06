<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Consultation Details</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/particles.js@2.0.0/particles.min.js"></script>
    <style>
        @keyframes fade-in {
            from {
                opacity: 0;
                transform: translateY(6px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .animate-fade-in {
            animation: fade-in 0.7s ease-out forwards;
        }

        #particles-js {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
        }

        .bg-custom-green {
            background-color: #02b898; /* Couleur de la sidebar */
        }

        body {
            background-color: #f0f0f0; /* Couleur de fond légèrement grise */
        }

        .btn-bg {
            background: #02b898; /* Couleur pour les boutons */
        }

        .header-bg {
            background: #02b898; /* Couleur pour les noms de colonnes */
        }

        .navbar-bg {
            background: #02b898; /* Couleur de fond pour la navbar */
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
        <div class="container mx-auto p-6 bg-white rounded-lg shadow-lg w-full max-w-lg animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-center title-bg py-2 rounded-lg">Consultation Details</h2>

            <form action="updateConsultationStatus.do" method="post">
                <input type="hidden" name="id" value="${consultationDetails.id}">

                <!-- Status -->
                <div class="mb-4">
                    <label for="status" class="block text-sm font-medium text-gray-700">Status</label>
                    <select
                        id="status"
                        name="status"
                        class="mt-1 p-2 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-teal-500 focus:border-teal-500"
                    >
                        <option value="Valide" ${consultationDetails.status == 'Validé' ? 'selected' : ''}>Valide</option>
                    </select>
                </div>

                <!-- Appointment Date -->
                <div class="mb-4">
                    <label for="appointmentDate" class="block text-sm font-medium text-gray-700">Appointment Date</label>
                    <input
                        type="date"
                        id="appointmentDate"
                        name="appointmentDate"
                        required
                        class="mt-1 p-2 block w-full border border-gray-300 rounded-md shadow-sm"
                    />
                </div>

                <!-- Appointment Time -->
                <div class="mb-4">
                    <label for="appointmentTime" class="block text-sm font-medium text-gray-700">Appointment Time</label>
                    <input
                        type="time"
                        id="appointmentTime"
                        name="appointmentTime"
                        required
                        class="mt-1 p-2 block w-full border border-gray-300 rounded-md shadow-sm"
                    />
                </div>

                <!-- Buttons -->
                <div class="text-center mt-6">
                    <button
                        type="submit"
                        class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all"
                    >
                        Update Consultation
                    </button>
                </div>
            </form>

            <div class="text-center mt-4">
                <a
                    href="${pageContext.request.contextPath}/adminHome.jsp"
                    class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all"
                >
                    Back to Home
                </a>
            </div>
        </div>
    </div>

    <!-- Particles Configuration -->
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
