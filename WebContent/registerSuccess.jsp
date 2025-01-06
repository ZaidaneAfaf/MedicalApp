<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Successful</title>
    <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/particles.js@2.0.0/particles.min.css" rel="stylesheet">
    <style>
        @keyframes fade-in {
            from {
                opacity: 0;
                transform: translateY(10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes slide-down {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .animate-fade-in {
            animation: fade-in 1s ease-out forwards;
        }

        .animate-slide-down {
            animation: slide-down 0.7s ease-out forwards;
        }

        .delay-300 {
            animation-delay: 0.3s;
        }

        #particles-js {
            position: absolute;
            top: 0;
            left: 0;
            width: calc(100% - 16rem); /* Adjust width to avoid sidebar */
            height: 100%;
            z-index: -1;
        }

        .nav-gradient {
            background: linear-gradient(to right, #E3F2FD, #5271FF, #E3F2FD);
        }

        body {
            background-color: white;
        }

        .login-link {
            color: #A5C422;
            transition: color 0.2s ease-in-out;
        }

        .login-link:hover {
            color: #8CB341; /* Slightly darker shade for hover effect */
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center">

    <!-- Contenu principal -->
    <div class="bg-white shadow-2xl rounded-2xl p-8 w-full max-w-md transform transition-all duration-700 ease-in-out animate-fade-in text-center">
        <h2 class="text-3xl font-semibold mb-6 text-gray-800">Registration Successful!</h2>
        <p class="text-gray-600">You can now <a href="login.do" class="login-link hover:underline transition duration-200 ease-in-out">login</a> with your new credentials.</p>
    </div>

    <!-- Particles.js container -->
    <div id="particles-js"></div>

    <!-- Particles.js script -->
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
                    "value": "#A5C422"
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
                    "value": 7, // Taille moyenne des particules
                    "random": true,
                    "anim": {
                        "enable": false,
                        "speed": 40,
                        "size_min": 3, // Taille minimale des particules
                        "sync": false
                    }
                },
                "line_linked": {
                    "enable": true,
                    "distance": 150,
                    "color": "#A5C422",
                    "opacity": 0.4,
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
