
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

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

<link href="assets/css/main.css" rel="stylesheet">
</head>
<body class="speakers-page">
 <%@ include file="header.jsp" %>
 
 <main class="main">
 <section id="speakers" class="speakers section">

      <!-- Section Title -->
      <div class="container section-title" data-aos="fade-up">
        <h2>Speakers</h2>
        <p>Necessitatibus eius consequatur ex aliquid fuga eum quidem sint consectetur velit</p>
      </div><!-- End Section Title -->

      <div class="container" data-aos="fade-up" data-aos-delay="100">

        <div class="row g-4">
          <div class="col-lg-4 col-md-6" data-aos="fade-up" data-aos-delay="200">
            <div class="speaker-card">
              <div class="speaker-image">
                <img src="assets/img/events/speaker-8.webp" alt="Speaker" class="img-fluid">
                <div class="speaker-overlay">
                  <div class="social-links">
                    <a href="#" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
                    <a href="#" aria-label="Twitter"><i class="bi bi-twitter"></i></a>
                  </div>
                </div>
              </div>
              <div class="speaker-content">
                <div class="speaker-badge">Keynote</div>
                <h4>Sarah Chen</h4>
                <p class="speaker-title">Chief Technology Officer</p>
                <p class="speaker-company">TechFlow Solutions</p>
                <p class="speaker-bio">Leading digital transformation initiatives across Fortune 500 companies with over 15 years of experience in cloud architecture.</p>
                <div class="speaker-session">
                  <span class="session-topic">Building Scalable Cloud Infrastructure</span>
                </div>
              </div>
            </div>
          </div><!-- End Speaker Card -->

          <div class="col-lg-4 col-md-6" data-aos="fade-up" data-aos-delay="250">
            <div class="speaker-card">
              <div class="speaker-image">
                <img src="assets/img/events/speaker-1.webp" alt="Speaker" class="img-fluid">
                <div class="speaker-overlay">
                  <div class="social-links">
                    <a href="#" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
                    <a href="#" aria-label="Twitter"><i class="bi bi-twitter"></i></a>
                  </div>
                </div>
              </div>
              <div class="speaker-content">
                <div class="speaker-badge">Featured</div>
                <h4>Michael Rodriguez</h4>
                <p class="speaker-title">Product Strategy Director</p>
                <p class="speaker-company">Innovation Labs</p>
                <p class="speaker-bio">Passionate about creating user-centered products that solve real-world problems and drive business growth through data-driven insights.</p>
                <div class="speaker-session">
                  <span class="session-topic">Product Management Best Practices</span>
                </div>
              </div>
            </div>
          </div><!-- End Speaker Card -->

          <div class="col-lg-4 col-md-6" data-aos="fade-up" data-aos-delay="300">
            <div class="speaker-card">
              <div class="speaker-image">
                <img src="assets/img/events/speaker-3.webp" alt="Speaker" class="img-fluid">
                <div class="speaker-overlay">
                  <div class="social-links">
                    <a href="#" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
                    <a href="#" aria-label="Twitter"><i class="bi bi-twitter"></i></a>
                  </div>
                </div>
              </div>
              <div class="speaker-content">
                <h4>Emma Thompson</h4>
                <p class="speaker-title">UX Design Lead</p>
                <p class="speaker-company">Creative Studio</p>
                <p class="speaker-bio">Specialized in creating intuitive digital experiences that bridge the gap between user needs and business objectives.</p>
                <div class="speaker-session">
                  <span class="session-topic">Design Systems at Scale</span>
                </div>
              </div>
            </div>
          </div><!-- End Speaker Card -->

          <div class="col-lg-4 col-md-6" data-aos="fade-up" data-aos-delay="350">
            <div class="speaker-card">
              <div class="speaker-image">
                <img src="assets/img/events/speaker-7.webp" alt="Speaker" class="img-fluid">
                <div class="speaker-overlay">
                  <div class="social-links">
                    <a href="#" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
                    <a href="#" aria-label="Twitter"><i class="bi bi-twitter"></i></a>
                  </div>
                </div>
              </div>
              <div class="speaker-content">
                <h4>David Kim</h4>
                <p class="speaker-title">Data Science Manager</p>
                <p class="speaker-company">Analytics Pro</p>
                <p class="speaker-bio">Expert in machine learning algorithms and predictive analytics, helping organizations make data-driven decisions with confidence.</p>
                <div class="speaker-session">
                  <span class="session-topic">AI in Business Applications</span>
                </div>
              </div>
            </div>
          </div><!-- End Speaker Card -->

          <div class="col-lg-4 col-md-6" data-aos="fade-up" data-aos-delay="400">
            <div class="speaker-card">
              <div class="speaker-image">
                <img src="assets/img/events/speaker-10.webp" alt="Speaker" class="img-fluid">
                <div class="speaker-overlay">
                  <div class="social-links">
                    <a href="#" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
                    <a href="#" aria-label="Twitter"><i class="bi bi-twitter"></i></a>
                  </div>
                </div>
              </div>
              <div class="speaker-content">
                <div class="speaker-badge">Keynote</div>
                <h4>Lisa Johnson</h4>
                <p class="speaker-title">Marketing Director</p>
                <p class="speaker-company">Growth Partners</p>
                <p class="speaker-bio">Driving customer acquisition and retention strategies for high-growth startups through innovative marketing campaigns.</p>
                <div class="speaker-session">
                  <span class="session-topic">Growth Hacking Strategies</span>
                </div>
              </div>
            </div>
          </div><!-- End Speaker Card -->

          <div class="col-lg-4 col-md-6" data-aos="fade-up" data-aos-delay="450">
            <div class="speaker-card">
              <div class="speaker-image">
                <img src="assets/img/events/speaker-2.webp" alt="Speaker" class="img-fluid">
                <div class="speaker-overlay">
                  <div class="social-links">
                    <a href="#" aria-label="LinkedIn"><i class="bi bi-linkedin"></i></a>
                    <a href="#" aria-label="Twitter"><i class="bi bi-twitter"></i></a>
                  </div>
                </div>
              </div>
              <div class="speaker-content">
                <h4>James Wilson</h4>
                <p class="speaker-title">Security Engineer</p>
                <p class="speaker-company">SecureTech</p>
                <p class="speaker-bio">Protecting digital assets and ensuring cybersecurity best practices across enterprise environments and cloud platforms.</p>
                <div class="speaker-session">
                  <span class="session-topic">Modern Security Frameworks</span>
                </div>
              </div>
            </div>
          </div><!-- End Speaker Card -->

        </div>

      </div>

    </section><!-- /Speakers Section -->
    </main>
    
    <script src="assets/vendor/aos/aos.js"></script>
<script>
  AOS.init();
</script>
    

</body>
</html>