<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Tests</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link 
href="https://fonts.googleapis.com/css2?family=Josefin+Sans:ital,wght@0,100..700;1,100..700&family=Major+Mono+Display&display=swap" 
rel="stylesheet">
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css"
	integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm"
	crossorigin="anonymous">

<link rel="stylesheet" href="css/style.css">
<style>
body {
	background: url("./gallery/1.jpg") no-repeat center center fixed;
	background-size: cover;
	font-family: "Josefin Sans", sans-serif;
  font-optical-sizing: auto;
  font-weight: <weight>;
  font-style: normal;
	margin: 0;
	 padding-top: 56px; 
}

</style>
</head>
<body>


	<header>
		<h1>Laboratory Management System</h1>
	</header>

<nav>
    <ul class="nav nav-tabs fixed-top" style="background-color: #e3f2fd;">
        <li class="nav-item"><a class="nav-link" href="./userhome.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="results.jsp">Results</a></li>
        <li class="nav-item"><a class="nav-link" href="test.jsp">Tests</a></li>
        <li class="nav-item"><a class="nav-link" href="profile.jsp">Profile</a></li>
        <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
    </ul>
</nav>

<div class="container-fluid mt-3-">
			<div class="text-center">
				<h3 class="bg-light text-info font-weight-bold">Tests</h3>
			</div>
			<div class="image-row d-flex justify-content-around">
				<div class="image-item">
				 <a href="Blood_glucose_test.html">
					<img src="./gallery/bloodtest.jpg" alt="Image 1" class="img-fluid">
					<div class="image-caption">Blood glucose test</div>
					</a>
				</div>
				<div class="image-item">
				 <a  href="Cholesterol.html">
					<img src="./gallery/Cholesterol.jpg" alt="Image 2" class="img-fluid">
					<div class="image-caption">Cholesterol test</div>
						</a>
						</div>
			
				<div class="image-item">
				 <a href="HbA1c test.html">
					<img src="./gallery/hb1Ac.jpg" alt="Image 3" class="img-fluid">
					<div class="image-caption">HbA1c test</div>
					</a>
				</div>
				
				<div class="image-item">
				 <a href="Kidney function tests.html">
					<img src="./gallery/kidney.jpg" alt="Image 2" class="img-fluid">
					<div class="image-caption">Kidney function tests</div>
						</a>
				</div> 
				
			</div>
		</div>



 
	<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"
		integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"
		integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"
		integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl"
		crossorigin="anonymous"></script>
</body>
</html>
