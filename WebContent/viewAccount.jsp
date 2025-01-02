<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Account</title>
    <!-- Ajout de Tailwind CSS via CDN -->
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <!-- Ajout de particles.js -->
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
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-md animate-fade-in flex flex-col">
            <h2 class="text-2xl font-bold mb-6 text-center text-gray-800">
                View ${accountType == 'doctor' ? 'Doctor' : 'Patient'} Account
            </h2>

            <!-- Account Details -->
            <div class="space-y-4">
                <!-- CIN -->
                <div class="flex justify-between border-b border-gray-300 py-2">
                    <span class="font-bold text-gray-700">CIN:</span>
                    <span class="text-gray-800">${account.cin}</span>
                </div>
                <!-- First Name -->
                <div class="flex justify-between border-b border-gray-300 py-2">
                    <span class="font-bold text-gray-700">First Name:</span>
                    <span class="text-gray-800">${account.firstName}</span>
                </div>
                <!-- Last Name -->
                <div class="flex justify-between border-b border-gray-300 py-2">
                    <span class="font-bold text-gray-700">Last Name:</span>
                    <span class="text-gray-800">${account.lastName}</span>
                </div>
                <!-- Email -->
                <div class="flex justify-between border-b border-gray-300 py-2">
                    <span class="font-bold text-gray-700">Email:</span>
                    <span class="text-gray-800">${account.email}</span>
                </div>
                <!-- Phone Number -->
                <div class="flex justify-between border-b border-gray-300 py-2">
                    <span class="font-bold text-gray-700">Phone Number:</span>
                    <span class="text-gray-800">${account.phoneNumber}</span>
                </div>

                <!-- Doctor Specific -->
                <c:if test="${accountType == 'doctor'}">
                    <div class="flex justify-between border-b border-gray-300 py-2">
                        <span class="font-bold text-gray-700">Service ID:</span>
                        <span class="text-gray-800">${account.serviceId}</span>
                    </div>
                </c:if>

                <!-- Patient Specific -->
                <c:if test="${accountType == 'patient'}">
                    <div class="flex justify-between border-b border-gray-300 py-2">
                        <span class="font-bold text-gray-700">Date of Birth:</span>
                        <span class="text-gray-800">${account.dateOfBirth}</span>
                    </div>
                </c:if>

                <!-- Password -->
                <div class="flex justify-between border-b border-gray-300 py-2">
                    <span class="font-bold text-gray-700">Password:</span>
                    <span class="text-gray-800">${account.password}</span>
                </div>
            </div>

            <!-- Buttons -->
            <div class="text-center mt-6">
                <a href="manageAccounts.do?type=${accountType}"
                   class="bg-custom-green text-white px-4 py-2 rounded-md shadow-md hover:bg-[#018a73] hover:shadow-lg transform hover:-translate-y-1 transition-all">
                    Back to Manage Accounts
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
