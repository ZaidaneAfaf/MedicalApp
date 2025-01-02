<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
    <title>Login Page</title>

    <!-- Feuilles de style CSS de la template -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/client/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/client/css/font-awesome.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/client/css/animate.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/client/css/owl.carousel.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/client/css/owl.theme.default.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/client/css/tooplate-style.css">

    <style>
        .login-section {
            position: relative;
            width: 100%;
            padding: 20px 0;
            overflow: hidden;
        }

        .carousel-container {
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100vw; /* Étend l'image jusqu'aux limites de la page */
            height: 100%;
            z-index: 1;
        }

        .carousel-container .carousel-inner {
            height: 100%;
        }

        .carousel-container .carousel-inner .item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            filter: brightness(50%); /* Assombrit l'image pour améliorer la lisibilité du formulaire */
        }

        .login-form-container {
            position: relative;
            z-index: 2;
            background: rgba(255, 255, 255, 0.9); /* Ajoute un fond blanc semi-transparent */
            padding: 20px;
            border-radius: 10px;
            width: 100%;
            max-width: 400px;
            margin: 0 auto;
        }

        .extended-background {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 255, 0.1); /* Ajoute un fond bleu semi-transparent pour les zones colorées */
            z-index: 0;
        }
    </style>
</head>
<body id="top" data-spy="scroll" data-target=".navbar-collapse" data-offset="50">

    <!-- HEADER -->
    <header>
        <div class="container">
            <div class="row">
                <div class="col-md-4 col-sm-5">
                    <p>Welcome to a Professional Health Care</p>
                </div>
                <div class="col-md-8 col-sm-7 text-align-right">
                    <span class="phone-icon"><i class="fa fa-phone"></i> 010-060-0160</span>
                    <span class="date-icon"><i class="fa fa-calendar-plus-o"></i> 6:00 AM - 10:00 PM (Mon-Fri)</span>
                    <span class="email-icon"><i class="fa fa-envelope-o"></i> <a href="#">info@company.com</a></span>
                </div>
            </div>
        </div>
    </header>

    <!-- MENU -->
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
            <div class="collapse navbar-collapse">
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="#top" class="smoothScroll">Home</a></li>
                    <li><a href="#about" class="smoothScroll">About Us</a></li>
                    <li><a href="#team" class="smoothScroll">Doctors</a></li>
                    <li><a href="#news" class="smoothScroll">News</a></li>
                    <li><a href="#google-map" class="smoothScroll">Contact</a></li>
                    <li class="appointment-btn"><a href="#appointment">Make an appointment</a></li>
                </ul>
            </div>
        </div>
    </section>

    <!-- LOGIN SECTION -->
    <section id="login" class="section">
        <div class="container">
            <div class="row">
                <div class="col-md-12">
                    <div class="login-section">
                        <div class="extended-background"></div>
                        <div class="carousel-container">
                            <div id="carousel-background" class="carousel slide" data-ride="carousel">
                                <div class="carousel-inner">
                                    <div class="item active">
                                        <img src="${pageContext.request.contextPath}/client/images/slider1.jpg" alt="Slider 1">
                                    </div>
                                    <div class="item">
                                        <img src="${pageContext.request.contextPath}/client/images/slider2.jpg" alt="Slider 2">
                                    </div>
                                    <div class="item">
                                        <img src="${pageContext.request.contextPath}/client/images/slider3.jpg" alt="Slider 3">
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="login-form-container">
                            <div class="section-title text-center">
                                <h2>Login</h2>
                            </div>
                            <form action="${pageContext.request.contextPath}/login" method="post" class="white-popup-block">
                                <div class="form-group">
                                    <label for="cin">CIN</label>
                                    <input type="text" id="cin" name="cin" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="password">Password</label>
                                    <input type="password" id="password" name="password" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-primary btn-block">Login</button>
                            </form>
                            <div class="text-center mt-4">
                                <p>Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Register here</a></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer data-stellar-background-ratio="5">
        <div class="container">
            <div class="row">
                <div class="col-md-4 col-sm-4">
                    <div class="footer-thumb">
                        <h4>Contact Info</h4>
                        <p>Fusce at libero iaculis, venenatis augue quis, pharetra lorem. Curabitur ut dolor eu elit consequat ultricies.</p>
                        <div class="contact-info">
                            <p><i class="fa fa-phone"></i> 010-070-0170</p>
                            <p><i class="fa fa-envelope-o"></i> <a href="#">info@company.com</a></p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 col-sm-4">
                    <div class="footer-thumb">
                        <h4>Latest News</h4>
                        <div class="latest-stories">
                            <div class="stories-image">
                                <a href="#"><img src="${pageContext.request.contextPath}/client/images/news-image.jpg" class="img-responsive" alt=""></a>
                            </div>
                            <div class="stories-info">
                                <a href="#"><h5>Amazing Technology</h5></a>
                                <span>March 08, 2018</span>
                            </div>
                        </div>
                        <div class="latest-stories">
                            <div class="stories-image">
                                <a href="#"><img src="${pageContext.request.contextPath}/client/images/news-image.jpg" class="img-responsive" alt=""></a>
                            </div>
                            <div class="stories-info">
                                <a href="#"><h5>New Healing Process</h5></a>
                                <span>February 20, 2018</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 col-sm-4">
                    <div class="footer-thumb">
                        <div class="opening-hours">
                            <h4>Opening Hours</h4>
                            <p>Monday - Friday <span>06:00 AM - 10:00 PM</span></p>
                            <p>Saturday <span>09:00 AM - 08:00 PM</span></p>
                            <p>Sunday <span>Closed</span></p>
                        </div>
                        <ul class="social-icon">
                            <li><a href="https://www.facebook.com/tooplate" class="fa fa-facebook-square"></a></li>
                            <li><a href="#" class="fa fa-twitter"></a></li>
                            <li><a href="#" class="fa fa-instagram"></a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-md-12 col-sm-12 border-top">
                    <div class="col-md-4 col-sm-6">
                        <div class="copyright-text">
                            <p>Copyright &copy; 2017 Your Company
                            | Design: <a href="http://www.tooplate.com" target="_parent">Tooplate</a></p>
                        </div>
                    </div>
                    <div class="col-md-6 col-sm-6">
                        <div class="footer-link">
                            <a href="#">Laboratory Tests</a>
                            <a href="#">Departments</a>
                            <a href="#">Insurance Policy</a>
                            <a href="#">Careers</a>
                        </div>
                    </div>
                    <div class="col-md-2 col-sm-2 text-align-center">
                        <div class="angle-up-btn">
                            <a href="#top" class="smoothScroll"><i class="fa fa-angle-up"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </footer>

    <!-- SCRIPTS -->
    <script src="${pageContext.request.contextPath}/client/js/jquery.js"></script>
    <script src="${pageContext.request.contextPath}/client/js/bootstrap.min.js"></script>
    <script src="${pageContext.request.contextPath}/client/js/jquery.sticky.js"></script>
    <script src="${pageContext.request.contextPath}/client/js/jquery.stellar.min.js"></script>
    <script src="${pageContext.request.contextPath}/client/js/wow.min.js"></script>
    <script src="${pageContext.request.contextPath}/client/js/smoothscroll.js"></script>
    <script src="${pageContext.request.contextPath}/client/js/owl.carousel.min.js"></script>
    <script src="${pageContext.request.contextPath}/client/js/custom.js"></script>

    <script>
        $(document).ready(function(){
            $('.carousel').carousel({
                interval: 3000
            });
        });
    </script>
</body>
</html>
