<%@ page isELIgnored="false" %>
 <!DOCTYPE html>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .sidebar {
            height: 100vh;
            width: 250px;
            position: fixed;
            background: #2c3e50;
            color: #fff;
            transition: all 0.3s;
            z-index: 1000;
        }
        .sidebar h2 { text-align: center; padding: 20px 0; font-weight: bold; }
        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #ecf0f1;
            text-decoration: none;
            transition: 0.3s;
        }
        .sidebar a:hover, .sidebar a.active {
            background: #1abc9c;
            color: #fff;
            border-radius: 5px;
        }
        .main { margin-left: 250px; padding: 20px; transition: margin-left 0.3s; }
        @media(max-width:768px){
            .sidebar { width: 0; overflow: hidden; }
            .main { margin-left: 0; }
        }
        .card {
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }
        .card i {
            transition: transform 0.3s;
        }
        .card:hover i {
            transform: rotate(15deg);
        }
    </style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar" id="sidebar">
    <h2><i class="fas fa-cogs"></i> Admin</h2>
    <a href="#" class="active">Dashboard</a>
    <a href="manageevents">Manage Event</a>
    <a href="logout">Logout</a>
</div>

<!-- Main content -->
<div class="main">
    <button class="btn btn-primary d-md-none mb-3" onclick="toggleSidebar()"><i class="fas fa-bars"></i></button>
    <div class="container-fluid">
        <h1 class="mb-4">Admin Dashboard</h1>

        <!-- Summary Cards -->
        <div class="row g-3 mb-4">
            <div class="col-md-3 col-6">
                <div class="card text-center p-4 bg-light">
                    <i class="fas fa-calendar-alt fa-3x text-primary mb-2"></i>
                    <h5 class="mb-1">Total Events</h5>
                    <h3 class="fw-bold">3</h3>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="card text-center p-4 bg-light">
                    <i class="fas fa-users fa-3x text-success mb-2"></i>
                    <h5 class="mb-1">Total Users</h5>
                    <h3 class="fw-bold">5</h3>
                </div>
            </div>
        </div>


            <div class="col-md-6">
                <div class="card p-3 bg-white">
                    <h5>Notifications</h5>
                    <ul class="list-group list-group-flush mt-2">
                        <li class="list-group-item">No new notifications</li>
                    </ul>
                </div>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function toggleSidebar(){
        let sb = document.getElementById("sidebar");
        if(sb.style.width === "250px" || sb.style.width === ""){
            sb.style.width = "0";
        } else {
            sb.style.width = "250px";
        }
    } 
</script> 
</body>
</html>
 
 