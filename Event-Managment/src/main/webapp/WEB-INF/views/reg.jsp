<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Management - Register</title>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }

        /* Background video */
       
        
        #bg-video {
    position: fixed;      /* stay in place */
    top: 0;
    left: 0;
    width: 100vw;         /* full viewport width */
    height: 100vh;        /* full viewport height */
    object-fit: cover;    /* cover without stretching */
    z-index: -2;          /* behind everything */
}
       
        

        /* Dark overlay */
        .overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.4);
            z-index: -1;
        }

        /* Glassmorphism Register Box */
        .reg-container {
            width: 400px;
            padding: 40px 35px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.15);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.37);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            animation: fadeIn 1s ease-in-out;
        }

        .reg-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #fff;
            font-size: 28px;
        }

        .reg-container input[type="text"],
        .reg-container input[type="password"],
        .reg-container input[type="file"] {
            width: 100%;
            padding: 14px;
            margin: 12px 0;
            border: none;
            border-radius: 10px;
            outline: none;
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
            font-size: 15px;
        }

        .reg-container input::placeholder {
            color: #ddd;
        }

        .reg-container input:focus {
            background: rgba(255, 255, 255, 0.3);
            box-shadow: 0 0 8px rgba(255, 255, 255, 0.6);
        }

        .reg-container button,
        .reg-container input[type="submit"] {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #6dd5fa, #2980b9);
            border: none;
            color: #fff;
            font-size: 16px;
            font-weight: bold;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
        }

        .reg-container button:hover,
        .reg-container input[type="submit"]:hover {
            background: linear-gradient(135deg, #2980b9, #6dd5fa);
        }

        .login-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #fff;
            text-decoration: none;
            font-size: 14px;
        }

        .login-link:hover {
            text-decoration: underline;
        }

        .error-msg {
            color: #ff6b6b;
            text-align: center;
            margin-bottom: 10px;
        }

        .success-msg {
            color: #2ecc71;
            text-align: center;
            margin-bottom: 10px;
        }

        /* Smooth fade-in */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <!-- Background video -->
    <video autoplay muted loop id="bg-video">
        <source src="assets/background2.mp4" type="video/mp4">
    </video>

    <!-- Overlay -->
    <div class="overlay"></div>

    <!-- Stylish Register Box -->
    <div class="reg-container">
        <h2>Register New Account</h2>

        <%
            String msg = (String) request.getAttribute("msg");
            if (msg != null) {
                out.print("<div class='error-msg'>" + msg + "</div>");
            }
        %>

        <form action="addNewUser" method="post">
            <input type="text" name="username" placeholder="Enter Username" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <!-- <input type="file" name="dp" accept="image/*"> -->
            <input type="submit" value="Register">
        </form>

        <a href="login" class="login-link">Already have an account? Login here</a>
    </div>

</body>
</html>
