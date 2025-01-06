<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Medical Record</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <style>
        .bg-custom-blue {
            background-color: #5271FF; /* Couleur de fond personnalisée */
        }

        .text-custom-blue {
            color: #5271FF; /* Couleur de texte personnalisée */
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
    <div class="w-64 bg-custom-blue text-white p-4">
        <h2 class="text-2xl font-bold mb-6">Doctor Panel</h2>
        <ul class="space-y-4">
            <li>
                <a href="${pageContext.request.contextPath}/viewPatientRecords.do" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200 relative">
                    View Patient Medical Records
                    <c:if test="${not empty sessionScope.newMedicalRecordsCount && sessionScope.newMedicalRecordsCount > 0}">
                        <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                            ${sessionScope.newMedicalRecordsCount}
                        </span>
                    </c:if>
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/viewAssignedRecords.do" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200">
                    Enter Medical Record Results
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/logout.jsp" class="block py-2 px-4 rounded-lg hover:bg-gray-700 transition duration-200">
                    Logout
                </a>
            </li>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="flex-grow flex items-center justify-center p-6 form-container">
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-md text-center animate-fade-in">
            <!-- Debugging Information -->
            <c:if test="${empty patientImageBase64}">
                <p class="text-red-500">patientImageBase64 is empty or not defined.</p>
            </c:if>
            <c:if test="${empty medicalRecord}">
                <p class="text-red-500">medicalRecord is empty or not defined.</p>
            </c:if>
            <c:if test="${empty patientSexe}">
                <p class="text-red-500">patientSexe is empty or not defined.</p>
            </c:if>

            <!-- Section pour l'image et le sexe du patient -->
            <div class="flex items-center mb-6">
                <!-- Image du patient -->
                <c:if test="${not empty patientImageBase64}">
                    <img src="data:image/jpeg;base64,${patientImageBase64}" alt="Patient Image" class="w-24 h-24 rounded-full mr-6">
                </c:if>
                <!-- Titre et sexe -->
                <div>
                    <h2 class="text-2xl font-bold text-gray-800">Update Medical Record for Patient: ${medicalRecord.patientName}</h2>
                    <c:if test="${not empty patientSexe}">
                        <p class="text-gray-600">Sex: ${patientSexe}</p>
                    </c:if>
                </div>
            </div>

            <form action="submitUpdatedMedicalRecord.do" method="post">
                <input type="hidden" name="recordId" value="${medicalRecord.id}">

                <div class="mb-4">
                    <label for="traitements" class="block text-gray-700 text-sm font-bold mb-2">Treatments:</label>
                    <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline" name="traitements" id="traitements">${medicalRecord.traitements}</textarea>
                </div>

                <div class="mb-4">
                    <label for="remarques" class="block text-gray-700 text-sm font-bold mb-2">Remarks:</label>
                    <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline" name="remarques" id="remarques">${medicalRecord.remarques}</textarea>
                </div>

                <div class="mb-4">
                    <label for="antecedents_medicaux" class="block text-gray-700 text-sm font-bold mb-2">Medical History:</label>
                    <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline" name="antecedents_medicaux" id="antecedents_medicaux">${medicalRecord.antecedentsMedicaux}</textarea>
                </div>

                <button type="submit" class="bg-custom-blue text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all">Save Changes</button>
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
                    "value": "#5271FF" // Couleur de la sidebar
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
                    "color": "#5271FF", // Couleur de la sidebar pour les lignes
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
