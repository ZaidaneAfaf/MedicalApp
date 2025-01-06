<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Account</title>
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
        <div class="bg-white shadow-md rounded-lg p-6 w-full max-w-2xl animate-fade-in flex flex-col">
            <h2 class="text-2xl font-bold mb-4 text-center btn-bg text-white">
                Edit ${accountType == 'doctor' ? 'Doctor' : 'Patient'} Account
            </h2>

            <form action="submitEditAccount.do" method="post" enctype="multipart/form-data" class="grid grid-cols-2 gap-4">
                <!-- Hidden Fields -->
                <input type="hidden" name="id" value="${account.id}">
                <input type="hidden" name="type" value="${accountType}">

                <!-- CIN -->
                <div>
                    <label for="cin" class="block text-gray-700 font-medium">CIN:</label>
                    <input type="text" id="cin" name="cin"
                           value="${account.cin}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- First Name -->
                <div>
                    <label for="firstName" class="block text-gray-700 font-medium">First Name:</label>
                    <input type="text" id="firstName" name="firstName"
                           value="${account.firstName}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Last Name -->
                <div>
                    <label for="lastName" class="block text-gray-700 font-medium">Last Name:</label>
                    <input type="text" id="lastName" name="lastName"
                           value="${account.lastName}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Email -->
                <div>
                    <label for="email" class="block text-gray-700 font-medium">Email:</label>
                    <input type="email" id="email" name="email"
                           value="${account.email}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Phone Number -->
                <div>
                    <label for="phoneNumber" class="block text-gray-700 font-medium">Phone Number:</label>
                    <input type="text" id="phoneNumber" name="phoneNumber"
                           value="${account.phoneNumber}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Password -->
                <div>
                    <label for="password" class="block text-gray-700 font-medium">Password:</label>
                    <input type="text" id="password" name="password"
                           value="${account.password}" required
                           class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                </div>

                <!-- Doctor-Specific Field -->
                <c:if test="${accountType == 'doctor'}">
                    <div>
                        <label for="idService" class="block text-gray-700 font-medium">Service ID:</label>
                        <input type="number" id="idService" name="idService"
                               value="${account.serviceId}" required
                               class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                    </div>
                </c:if>

                <!-- Patient-Specific Fields -->
                <c:if test="${accountType == 'patient'}">
                    <div>
                        <label for="dateOfBirth" class="block text-gray-700 font-medium">Date of Birth:</label>
                        <input type="date" id="dateOfBirth" name="dateOfBirth"
                               value="${account.dateOfBirth}" required
                               class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                    </div>
                    <div>
                        <label for="sexe" class="block text-gray-700 font-medium">Sexe:</label>
                        <select id="sexe" name="sexe"
                                class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                            <option value="M" ${account.sexe == 'M' ? 'selected' : ''}>Masculin</option>
                            <option value="F" ${account.sexe == 'F' ? 'selected' : ''}>Féminin</option>
                        </select>
                    </div>
                    <div>
                        <label for="image" class="block text-gray-700 font-medium">Photo de profil:</label>
                        <input type="file" id="image" name="image"
                               class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 p-2">
                    </div>
                    <c:if test="${not empty imageBase64}">
                        <div>
                            <label for="currentImage" class="block text-gray-700 font-medium">Current Image:</label>
                            <img id="currentImage" src="data:image/jpeg;base64,${imageBase64}" alt="Current Image"
                                 class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                        </div>
                    </c:if>
                </c:if>

                <!-- Buttons -->
                <div class="col-span-2 flex justify-between items-center mt-4">
                    <button type="submit"
                            class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-[#018a73] transition-all">
                        Save Changes
                    </button>
                    <a href="manageAccounts.do?type=${accountType}"
                       class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-[#018a73] transition-all">
                        Cancel
                    </a>
                </div>
            </form>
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
    </script>
</body>
</html>
