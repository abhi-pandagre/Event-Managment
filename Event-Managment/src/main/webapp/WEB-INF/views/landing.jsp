<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
 <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Skranji:wght@400;700&display=swap" rel="stylesheet">

<link href="https://fonts.googleapis.com/css2?family=Kdam+Thmor+Pro&display=swap" rel="stylesheet">

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title> Login Here</title>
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
        
        .video-container {
  /* This is the key to centering */
  display: flex;
  justify-content: center; /* Centers horizontally */
  align-items: center; /* Centers vertically */

  /* This just makes the container fill the whole screen */
  width: 100vw;
  height: 100vh;
}
        #bg-video {
           max-width: 100%;
  height: auto;
        }

    
        /* Call-to-Action Button (NEW) */
        .cta-button {
            position: fixed; /* Fixed position relative to the viewport */
            bottom: 40px; /* 40px from the bottom */
            left: 50%;
            transform: translateX(-50%); /* Center horizontally */
            padding: 15px 30px;
            background-color: transparent;
        
            border: none;
            border-radius: 50px; /* Fully rounded corners */
            color: white;
            font-size: 18px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer;
             box-shadow: 0 6px 20px rgba(0, 80, 102, 0.8); 
            transition: all 0.3s ease;
            z-index: 10; 
             animation: pulse 1.5s infinite;
           /* Delay appearance */
            animation-fill-mode: backwards;
            text-decoration:none;
        }

        .cta-button:hover {
             transform: translateX(-50%) scale(1.05);
    
    /* HOVER STATE: Reverse the gradient direction */
    background: #005050; 
    
    
    /* Enhance the shadow on hover */
    box-shadow: 0 6px 20px rgba(0, 80, 102, 0.8); 
        }.5s

      

     
    

        /* (Rest of login-container styles omitted for brevity) */
        
        .error-msg {
            color: #ff6b6b;
            text-align: center;
            margin-bottom: 15px;
            font-weight: bold;
        }

        /* Smooth fade-in */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        /* New Animation: Pulse for the CTA Button */
        @keyframes pulse {
            0% { transform: translateX(-50%) scale(1); }
            50% { transform: translateX(-50%) scale(1.02); }
            100% { transform: translateX(-50%) scale(1); }
        }

        /* Text Animation 2: Slide Down */
        @keyframes slideInDown {
            from { transform: translateY(-100px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

    </style>
</head>
<body>
    
    <div class="video-container">
   <video autoplay muted loop id="bg-video">
        <source src="assets/Timeline 1.mov" type="video/mp4">
    </video>
</div>

   
    
 
    
    <a href="login" class="cta-button"> Explore Events</a>

</body>
</html>