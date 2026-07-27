
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page isELIgnored="false" %>

<%@ page import="java.util.List"%>
<%@ page import="com.ips.pojo.Event"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <title>ultimate event</title>
  <meta name="description" content="">
  <meta name="keywords" content="">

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

<body class="user-page">

 <%@ include file="header.jsp" %>

  <main class="main">

    <!-- Hero Section -->
   <section id="hero" class="hero section">

			<div class="container" data-aos="fade-up" data-aos-delay="100">

				<div class="row align-items-center">
					<div class="col-lg-6" data-aos="fade-right" data-aos-delay="200">
						<h1 class="hero-title">Nullcon International Security Conference and Training</h1>
						<p class="hero-subtitle">Welcome to the 16th Edition of Nullcon Goa</p>
						<p class="hero-description">Get ready to immerse yourself in the world of cybersecurity at Nullcon Goa 2026. This year's event promises an unparalleled dive into cutting-edge research and hands-on experiences. Whether you're eager to explore the latest vulnerabilities, refine your offensive and defensive skills, or want to test your talent in our thrilling CTF challenges, there's something for everyone.</p>

						<div class="event-details mb-4">
							<div class="detail-item" data-aos="fade-up" data-aos-delay="300">
								<i class="bi bi-calendar-event"></i> <span>March 4-oct-2025</span>
							</div>
							<div class="detail-item" data-aos="fade-up" data-aos-delay="350">
								<i class="bi bi-geo-alt"></i> <span>BITS, Goa
									Convention Center</span>
							</div>
							<div class="detail-item" data-aos="fade-up" data-aos-delay="400">
								<i class="bi bi-people"></i> <span>5000+ Attendees
									Expected</span>
							</div>
						</div>

						<div class="hero-actions" data-aos="fade-up" data-aos-delay="450">
							<a href="buy-tickets.html" class="btn btn-primary btn-lg me-3">Buy Tickets</a> 
						</div>

						
					</div>

					<div class="col-lg-6" data-aos="fade-left" data-aos-delay="300">
						<div class="hero-image-wrapper">
							<img src="assets/img/events/neww.jpeg"
								alt="Global Tech Summit" class="img-fluid hero-image">
							>
							</div>
						</div>
					</div>
				</div>

		

		

    </section><!-- /Hero Section -->

    
   
    
       

      <div class="container" data-aos="fade-up" data-aos-delay="100">

        <div class="testimonials-slider swiper init-swiper">
          <script type="application/json" class="swiper-config">
            {
              "slidesPerView": 1,
              "loop": true,
              "speed": 600,
              "autoplay": {
                "delay": 5000
              },
              "navigation": {
                "nextEl": ".swiper-button-next",
                "prevEl": ".swiper-button-prev"
              }
            }
          </script>

         
           

           

    <!-- Gallery Section -->
    <section id="gallery" class="gallery section">

      <div class="container" data-aos="fade-up" data-aos-delay="100">

        <div class="isotope-layout" data-default-filter="*" data-layout="masonry" data-sort="original-order">
          <ul class="gallery-filters isotope-filters" data-aos="fade-up" data-aos-delay="200">
            <li data-filter="*" class="filter-active">All</li>
            <li data-filter=".filter-nature">Nature</li>
            <li data-filter=".filter-architecture">Architecture</li>
            <li data-filter=".filter-people">People</li>
          </ul>

          <div class="row gallery-grid isotope-container" data-aos="fade-up" data-aos-delay="300">

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-nature">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-1.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Natural Beauty</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-1.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-architecture">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-2.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Urban Landscape</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-2.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-people">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-3.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Candid Moments</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-3.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-nature">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-4.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Wilderness</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-4.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-architecture">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-5.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Modern Design</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-5.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-people">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-6.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Portrait Studies</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-6.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-nature">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-7.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Serene Waters</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-7.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

            <div class="col-xl-3 col-md-4 col-sm-6 gallery-item isotope-item filter-architecture">
              <div class="gallery-card">
                <div class="gallery-image">
                  <img src="assets/img/gallery/gallery-8.webp" class="img-fluid" alt="">
                </div>
                <div class="gallery-overlay">
                  <h4>Historical Places</h4>
                  <p>Lorem ipsum dolor sit amet consectetur adipisicing elit.</p>
                  <div class="gallery-actions">
                    <a href="assets/img/gallery/gallery-8.webp" title="View Image" class="glightbox"><i class="bi bi-eye"></i></a>
                    <a href="gallery-details.html"><i class="bi bi-info-circle"></i></a>
                  </div>
                </div>
              </div>
            </div><!-- End Gallery Item -->

          </div>
        </div>

      </div>

    </section><!-- /Gallery Section -->

  </main>

  <%@ include file="footer.jsp" %>

  <!-- Scroll Top -->
  <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Preloader -->
  <div id="preloader"></div>

  <!-- Vendor JS Files -->
  <script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
  <script src="assets/vendor/php-email-form/validate.js"></script>
  <script src="assets/vendor/aos/aos.js"></script>
  <script src="assets/vendor/purecounter/purecounter_vanilla.js"></script>
  <script src="assets/vendor/imagesloaded/imagesloaded.pkgd.min.js"></script>
  <script src="assets/vendor/isotope-layout/isotope.pkgd.min.js"></script>
  <script src="assets/vendor/swiper/swiper-bundle.min.js"></script>
  <script src="assets/vendor/glightbox/js/glightbox.min.js"></script>

  <!-- Main JS File -->
  

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  <script src="assets/js/main.js"></script>

</body>

</html>