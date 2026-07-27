<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
<body class="schedule-page">
 <%@ include file="header.jsp" %>
 
  <main class="main">
<section id="schedule" class="schedule section">
			<div class="container section-title" data-aos="fade-up">
				<h2>Schedule</h2>
				<p>Check out all upcoming events in our schedule</p>
			</div>

			<div class="container" data-aos="fade-up" data-aos-delay="100">

				<div class="schedule-header">
					<ul class="nav nav-tabs" id="schedule-tabs" role="tablist">
            <li class="nav-item" role="presentation">
              <button class="nav-link active" id="schedule-tab-1" data-bs-toggle="tab" data-bs-target="#schedule-tab-pane-1" type="button" role="tab" aria-controls="schedule-tab-pane-1" aria-selected="true">Oct 15<br>Monday</button>
            </li>
            <li class="nav-item" role="presentation">
              <button class="nav-link" id="schedule-tab-2" data-bs-toggle="tab" data-bs-target="#schedule-tab-pane-2" type="button" role="tab" aria-controls="schedule-tab-pane-2" aria-selected="false">Oct 16<br>Tuesday</button>
            </li>
            <li class="nav-item" role="presentation">
              <button class="nav-link" id="schedule-tab-3" data-bs-toggle="tab" data-bs-target="#schedule-tab-pane-3" type="button" role="tab" aria-controls="schedule-tab-pane-3" aria-selected="false">Oct 17<br>Wednesday</button>
            </li>
          </ul>
				</div>

				<div class="tab-content" id="schedule-tabContent">
    <%
    List<Event> events = (List<Event>) request.getAttribute("events");
    if (events != null && !events.isEmpty()) {
        for (Event e : events) {
    %>
    <div class="tab-pane fade show active py-3" id="schedule-tab-pane-1" role="tabpanel" aria-labelledby="schedule-tab-1">
        <div class="card mb-4 shadow-sm border-0">
            <div class="row g-0 align-items-center">
                <div class="col-md-2 text-center bg-light py-3">
                    <div class="time-display">
                        <span class="d-block fw-bold text-primary"><%= e.getTime() %></span>
                        <small class="text-muted"><%= e.getDate() %></small>
                    </div>
                </div>
                <div class="col-md-8">
                    <div class="card-body">
                        <h5 class="card-title fw-bold"><%= e.getTitle() %></h5>
                        <p class="card-text text-muted mb-2"><%= e.getDescription() %></p>
                        <div class="d-flex flex-wrap align-items-center gap-2 mb-2">
                            <span class="badge bg-info text-dark"><%= e.getCategory() %></span>
                            <span class="badge bg-secondary"><%= e.getLocation() %></span>
                        </div>
                        <div class="d-flex align-items-center mt-2">
                            <img src="assets/img/events/gallery-7.webp" alt="Sponsor" class="rounded-circle me-3" width="50" height="50">
                            <div>
                                <h6 class="mb-0">
                                    Sponsor: 
                                    <span class="badge bg-warning text-dark" style="font-size:0.9rem; font-weight:bold;">
                                        <%= e.getSponsor() %>
                                    </span>
                                </h6>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-2 text-center">
                    <a href="${pageContext.request.contextPath}/buy-tickets" class="btn btn-primary mt-3 w-75">Buy Tickets</a>
                </div>
            </div>
        </div>
    </div>
    <%
        } // end for
    } else {
    %>
    <div class="alert alert-warning mt-3 text-center" role="alert">
        No events found.
    </div>
    <%
    }
    %>
</div>

</section>
</main>
 <%@ include file="footer.jsp" %>
 <script src="assets/vendor/aos/aos.js"></script>
<script>
  AOS.init();
</script>

</body>
</html>