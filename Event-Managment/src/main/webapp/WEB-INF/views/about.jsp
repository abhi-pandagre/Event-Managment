<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page isELIgnored="false" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

 <meta name="viewport" content="width=device-width, initial-scale=1.0">
   
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    
    <style>
    /* Custom CSS for a more attractive interface */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa; /* Light grey background */
            color: #333;
        }

        .about-section {
            background-color: #e3f2fd; /* Light blue background for about text */
            padding: 60px 20px;
            margin-bottom: 50px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            color: #005662; /* Darker blue text */
        }

        .about-section h1 {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 25px;
            color: #0d47a1; /* Even darker blue for heading */
        }

        .about-section p {
            font-size: 1.2rem;
            line-height: 1.8;
            max-width: 900px; /* Increased max-width for better readability */
            margin: 0 auto;
        }

        .team-section {
            padding: 50px 0;
            background-color: #F5F5F5; /* White background for team section */
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.05);
            margin-top: 30px;
        }

        .team-section h2 {
            font-size: 2.5rem;
            font-weight: 600;
            margin-bottom: 40px;
            color: #1e88e5; /* blue for team heading */
            position: relative;
        }
        .team-section h2::after {
            content: '';
            width: 80px;
            height: 4px;
            background-color: #1e88e5;
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            border-radius: 2px;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            overflow: hidden; /* Ensures circular image fits */
            height: 100%; /* Ensures cards in a row have equal height */
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
        }

        .card img {
            width: 150px; /* Fixed width for circular images */
            height: 150px; /* Fixed height for circular images */
            border-radius: 50%; /* Make images circular */
            object-fit: cover; /* Ensures image fills the circle */
            margin: 20px auto 15px auto; /* Centered and spaced */
            border: 4px solid #42a5f5; /* blue border for images */
            box-shadow: 0 0 0 5px rgba(76, 175, 80, 0.2); /* Light green glow */
        }

        .card-title {
            font-size: 1.6rem;
            font-weight: 600;
            color: #3f51b5; /* Indigo for names */
        }

        .card-text {
            font-size: 1rem;
            color: #64b5f6; /*lighter blue for roles */
            margin-bottom: 15px;
        }

        .social-icons {
            margin-top: 10px;
        }
        .social-icons a {
            color: #757575;
            margin: 0 8px;
            font-size: 1.3rem;
            transition: color 0.3s ease;
        }
        .social-icons a:hover {
            color: #41e88e5; /* Green on hover */
        }
        /* Custom column sizing for 5 members in a row for larger screens */
        @media (min-width: 1200px) { /* For large desktops */
            .col-xl-2-4 {
                flex: 0 0 20%;
                max-width: 20%;
            }
        }
    </style>
<!-- Favicons -->
  <link href="assets/img/favicon.png" rel="icon">
  <link href="assets/img/apple-touch-icon.png" rel="apple-touch-icon">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com" rel="preconnect">
  <link href="https://fonts.gstatic.com" rel="preconnect" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&family=Rubik:ital,wght@0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,300;1,400;1,500;1,600;1,700;1,800;1,900&family=Kanit:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">

  <!-- Vendor CSS Files -->
  <link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
  <link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">
  <link href="assets/vendor/aos/aos.css" rel="stylesheet">
  <link href="assets/vendor/swiper/swiper-bundle.min.css" rel="stylesheet">
  <link href="assets/vendor/glightbox/css/glightbox.min.css" rel="stylesheet">

  <!-- Main CSS File -->
  <link href="assets/css/main.css" rel="stylesheet">
  
  
</head>

<body class="about-page">
<%@ include file="header.jsp" %>

  <main class="main">
  
<section id="about" class="about section">

    <div class="container py-5">
        <div class="about-section text-center">
            <h1>About Event Organizer</h1>
            <p>
                Welcome to Event Organizer Application – your one-stop platform for managing and exploring events.
                Our mission is to simplify event planning and provide users with an easy way
                to discover and attend amazing experiences. We connect event organizers with eager attendees,
                making every event a success.
            </p>
            <p>
                Our platform offers seamless registration, secure ticket purchasing, and intuitive event browsing,
                all designed to enhance your event journey from start to finish.
            </p>
        </div>

        <div class="team-section">
            <h2 class="text-center mt-5 mb-4">Meet Our Team</h2>
            <div class="row justify-content-center">
                <div class="col-lg-2 col-md-4 col-sm-6 mb-4 col-xl-2-4">
                    <div class="card text-center p-3">
                        <img src="assets/uploads/member1.jpeg" class="card-img-top" alt="Arti Kumari">
                        <div class="card-body">
                            <h5 class="card-title">Simi </h5>
                            
                            <div class="social-icons">
                                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                                <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                                <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-2 col-md-4 col-sm-6 mb-4 col-xl-2-4">
                    <div class="card text-center p-3">
                        <img src="assets/uploads/member2.jpeg" class="card-img-top" alt="Rahul Sharma">
                        <div class="card-body">
                            <h5 class="card-title">Arti Kumari</h5>
                            
                            <div class="social-icons">
                                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                                <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                                <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-2 col-md-4 col-sm-6 mb-4 col-xl-2-4">
                    <div class="card text-center p-3">
                        <img src="assets/uploads/member3.jpeg" class="card-img-top" alt="Priya Verma">
                        <div class="card-body">
                            <h5 class="card-title">Sakshi Patel</h5>
                            
                            <div class="social-icons">
                                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                                <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                                <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-2 col-md-4 col-sm-6 mb-4 col-xl-2-4">
                    <div class="card text-center p-3">
                        <img src="assets/uploads/member4.jpeg" class="card-img-top" alt="Amit Singh">
                        <div class="card-body">
                            <h5 class="card-title">Aman Vyas</h5>
                           
                            <div class="social-icons">
                                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                                <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                                <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-2 col-md-4 col-sm-6 mb-4 col-xl-2-4">
                    <div class="card text-center p-3">
                        <img src="assets/uploads/member5.jpeg" class="card-img-top" alt="Kiran Devi">
                        <div class="card-body">
                            <h5 class="card-title">Aditya Gangrade</h5>
                            
                            <div class="social-icons">
                                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                                <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                                <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</section>
   
</main>
 <%@ include file="footer.jsp" %>
              
</body>
</html>