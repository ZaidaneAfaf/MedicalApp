<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Home</title>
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
            padding: 100px 0; /* Gardez le padding pour le contenu */
            position: relative;
            background-position: center 80%; /* Ajustez la position de l'image de fond */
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
                        <c:if test="${sessionScope.unpaidConsultationCount > 0}">
                            <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                                ${sessionScope.unpaidConsultationCount}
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

    <!-- Extended Background Section -->
    <section class="extended-bg">
        <div class="container">
            <div class="row">
                <div class="col-md-6 col-sm-6">
                    <div class="about-info">
                        <h2 class="wow fadeInUp" data-wow-delay="0.6s">Welcome, ${username}</h2>
                        <div class="wow fadeInUp" data-wow-delay="0.8s">
                            <p>Discover resources to improve your health and well-being.</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Notifications Section -->
            <div class="container mx-auto mt-10">
                <c:if test="${not empty sessionScope.newConsultationCount && sessionScope.newConsultationCount > 0}">
                    <div class="bg-yellow-100 border-l-4 border-yellow-500 text-yellow-700 p-4" role="alert">
                        <p class="font-bold">New Notification</p>
                        <p>You have ${sessionScope.newConsultationCount} new consultation(s). Please check your consultations.</p>
                    </div>
                </c:if>
                <c:if test="${not empty sessionScope.unpaidConsultationCount && sessionScope.unpaidConsultationCount > 0}">
                    <div class="bg-yellow-100 border-l-4 border-yellow-500 text-yellow-700 p-4 mt-4" role="alert">
                        <p class="font-bold">New Notification</p>
                        <p>You have ${sessionScope.unpaidConsultationCount} new consultation(s) awaiting payment.</p>
                    </div>
                </c:if>
            </div>

            <!-- Cards Section -->
            <div class="row">
                <div class="col-md-4 col-sm-6">
                    <div class="news-thumb wow fadeInUp" data-wow-delay="0.4s">
                        <div class="news-info">
                            <h3>Healthy Eating</h3>
                            <p>Learn tips on maintaining a balanced diet to boost your energy and improve your overall health.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 col-sm-6">
                    <div class="news-thumb wow fadeInUp" data-wow-delay="0.6s">
                        <div class="news-info">
                            <h3>Exercise Regularly</h3>
                            <p>Discover simple exercises to keep your body fit and your mind sharp.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 col-sm-6">
                    <div class="news-thumb wow fadeInUp" data-wow-delay="0.8s">
                        <div class="news-info">
                            <h3>Mental Health</h3>
                            <p>Explore techniques to manage stress and promote mindfulness in your life.</p>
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
                        <h4 class="wow fadeInUp" data-wow-delay="0.4s">Contact Info</h4>
                        <p>Fusce at libero iaculis, venenatis augue quis, pharetra lorem. Curabitur ut dolor eu elit consequat ultricies.</p>
                        <div class="contact-info">
                            <p><i class="fa fa-phone"></i> 010-070-0170</p>
                            <p><i class="fa fa-envelope-o"></i> <a href="#">info@company.com</a></p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 col-sm-4">
                    <div class="footer-thumb">
                        <h4 class="wow fadeInUp" data-wow-delay="0.4s">Latest News</h4>
                        <div class="latest-stories">
                            <div class="stories-image">
                                <a href="#"><img src="client/images/news-image.jpg" class="img-responsive" alt=""></a>
                            </div>
                            <div class="stories-info">
                                <a href="#"><h5>Amazing Technology</h5></a>
                                <span>March 08, 2018</span>
                            </div>
                        </div>
                        <div class="latest-stories">
                            <div class="stories-image">
                                <a href="#"><img src="client/images/news-image.jpg" class="img-responsive" alt=""></a>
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
                            <h4 class="wow fadeInUp" data-wow-delay="0.4s">Opening Hours</h4>
                            <p>Monday - Friday <span>06:00 AM - 10:00 PM</span></p>
                            <p>Saturday <span>09:00 AM - 08:00 PM</span></p>
                            <p>Sunday <span>Closed</span></p>
                        </div>
                        <ul class="social-icon">
                            <li><a href="#" class="fa fa-facebook-square"></a></li>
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
                            <a href="#top" class="smoothScroll wow fadeInUp" data-wow-delay="1.2s"><i class="fa fa-angle-up"></i></a>
                        </div>
                    </div>
                </div>
            </div>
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
</body>
</html>
