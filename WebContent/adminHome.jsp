<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Laboratory Management System</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link 
href="https://fonts.googleapis.com/css2?family=Josefin+Sans:ital,wght@0,100..700;1,100..700&family=Major+Mono+Display&display=swap" 
rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">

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

<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<header>
		<h1>Laboratory Management System</h1>
	</header>
<nav>
    <ul class="nav nav-tabs fixed-top" style="background-color: #e3f2fd;">
        <li class="nav-item"><a class="nav-link" href="./adminHome.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="sample.jsp">Sample</a></li>
        <%
        	String staffType = (String) session.getAttribute("staff");
            if (staffType == null || !staffType.equals("Sample Collector")) {
        %>
            <li class="nav-item"><a class="nav-link" href="Analyst.jsp">Analysis</a></li>
            <li class="nav-item"><a class="nav-link" href="processResults.jsp">Results</a></li>
        <%
            }
        %>
        <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
    </ul>
</nav>

<main>
    <section id="home">
        <h2>Welcome <%=session.getAttribute("email") %> to lab VEGAAHI</h2>
        <p class="text-justify display-6 ">
            Blood Tests. The clinical pathology test list entails blood tests
            that can help assess your overall health and identify potential
            problems
        </p>
        <p class="text-center h4"><br> Urine Tests. Urine tests are an essential part of
            the pathology test list for a complete health checkup<br> Stool
            Tests.<br> Imaging Tests<br> Genetic Tests<br> Biopsy.<br></p>
    </section>
</main>

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
    crossorigin="anonymous"></script>
<script
    src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
    integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
    crossorigin="anonymous"></script>
<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
    integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
    crossorigin="anonymous"></script>
</body>
</html>
