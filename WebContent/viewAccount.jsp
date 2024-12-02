<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Account</title>
    <!-- Ajout de Tailwind CSS via CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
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
    </style>
</head>
<body class="min-h-screen flex flex-col bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD]">

    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Main Content -->
    <div class="flex-grow flex items-center justify-center p-6">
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
                   class="bg-blue-600 text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 hover:shadow-lg transform hover:-translate-y-1 transition-all">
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
                    "value": "#ffffff"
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
                    "value": 0.8,
                    "random": false,
                    "anim": {
                        "enable": false,
                        "speed": 1,
                        "opacity_min": 0.4,
                        "sync": false
                    }
                },
                "size": {
                    "value": 5,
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
                    "color": "#ffffff",
                    "opacity": 0.8,
                    "width": 1
                },
                "move": {
                    "enable": true,
                    "speed": 2,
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
                        "mode": "repulse"
                    },
                    "onclick": {
                        "enable": true,
                        "mode": "push"
                    },
                    "resize": true
                },
                "modes": {
                    "grab": {
                        "distance": 400,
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
