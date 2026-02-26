<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registration Page</title>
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
    background: url("./gallery/login.jpg") no-repeat center center fixed;
    background-size: cover;
    opacity:.9;
    font-family: "Josefin Sans", sans-serif;
    font-optical-sizing: auto;
    font-weight: <weight>;
    font-style: normal;
    margin: 0;
    padding-top: 56px;
    background-repeat: no-repeat;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0;
}

.registration-container {
    background-color: #fff;
    padding: 10px;
    border-radius: 5px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    width: 400px;
    transition: transform 0.3s ease-in-out;
    font-size: 16px;
    margin-top: 20px;
    font-weight: 900;
}

.registration-container h2 {
    margin-bottom: 10px;
    font-size: 24px;
    text-align: center;
}

.form-control:focus {
    border-color: #4CAF50;
    box-shadow: 0 0 5px rgba(76, 175, 80, 0.8);
}

.registration-container input[type="submit"] {
    background-color: #4CAF50;
    border: none;
    color: #fff;
}

.registration-container input[type="submit"]:hover {
    background-color: #45a049;
}

.form-group {
    margin-bottom: 1px;
}
</style>
</head>
<body>
	<nav>
		<ul class="nav nav-tabs fixed-top" style="background-color: #e3f2fd;">
			<li class="nav-item"><a class="nav-link" href="./index.html">Home</a></li>
			<!--    <li class="nav-item"><a class="nav-link" href="usertestpage.html">Tests</a></li> -->

			<li class="nav-item"><a class="nav-link" href="contact.html">Contact</a></li>
			<li class="nav-item"><a class="nav-link" href="LOGIN.html">Log
					in</a></li>
			<li class="nav-item"><a class="nav-link" href="signup.jsp">Register</a></li>
	 <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                Staff
            </a>
            <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                <li><a class="dropdown-item" href="staffReg.jsp">Staff Register</a></li>
                <li><a class="dropdown-item" href="staffLogin.html">Staff Login</a></li>
                <li><a class="dropdown-item" href="LOGIN.html">Admin Login</a></li>
            </ul>
        </li>
		</ul>
	</nav>
    <div class="registration-container">

        <%-- Display success message if present --%>
        <%
            if (request.getAttribute("successMessage") != null) {
        %>
        <div class="alert alert-success alert-dismissible fade show"
            role="alert">
            <%=request.getAttribute("successMessage")%>
        </div>
        <%
            }
        %>

        <%-- Display error message if present --%>
        <%
            if (request.getAttribute("errorMessage") != null) {
        %>
        <div class="alert alert-danger alert-dismissible fade show"
            role="alert">
            <%=request.getAttribute("errorMessage")%>
        </div>
        <%
            }
        %>


        <h2>Register</h2>
        <form method="POST" action="./register" enctype="multipart/form-data"
            onsubmit="return validateForm()">
            <div class="form-group">
                <label for="username">Staff name:</label> <input type="text"
                    id="username" name="username" class="form-control  form-control-sm"
                    required>
            </div>
            <div class="form-group">
                <label for="password">Password:</label> <input type="password"
                    id="password" name="password" class="form-control  form-control-sm"
                    required>
            </div>
            <div class="form-group">
                <label for="dob">Date of Birth:</label> <input type="date"
                    name="udob" id="dob" class="form-control  form-control-sm" required>
            </div>
            <div class="form-group">
                <label for="gender">Gender:</label><br>
                <div class="form-check form-check-inline">
                    <input type="radio" id="male" name="gender" value="male"
                        class="form-check-input" required> <label for="male"
                        class="form-check-label">Male</label>
                </div>
                <div class="form-check form-check-inline">
                    <input type="radio" id="female" name="gender" value="female"
                        class="form-check-input" required> <label for="female"
                        class="form-check-label">Female</label>
                </div>
                <div class="form-check form-check-inline">
                    <input type="radio" id="other" name="gender" value="other"
                        class="form-check-input" required> <label for="other"
                        class="form-check-label">Other</label>
                </div>
            </div>
            <div class="form-group">
                <label for="email">Email:</label> <input type="email" id="email"
                    name="email" class="form-control  form-control-sm" required>
            </div>
            <div class="form-group">
                <label for="number">Number:</label> <input type="number" id="number"
                    name="number" class="form-control  form-control-sm" required>
            </div>
            <div class="form-group">
                <label for="profile_picture">Profile Picture:</label> <input
                    type="file" id="profile_picture" name="profile_picture"
                    class="form-control" accept="image/*" required>
            </div>
            <div class="form-group">
                <label for="staff_type">Staff Type:</label>
                <select id="staff_type" name="staff_type" class="form-control  form-control-sm" required>
                    <option value="">Select Staff Type</option>
                    <option value="Sample Collector">Sample Collector</option>
                    <option value="Analyst">Analyst</option>
                </select>
            </div>
            <div class="form-group">
                <input type="submit" value="Register"
                    class="btn btn-primary btn-block">
            </div>
            <div class="form-group text-center">
                <a href="staffLogin.html" class="btn btn-link">LOGIN</a>
            </div>
        </form>
    </div>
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
			<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
		crossorigin="anonymous"></script>
    <script type="text/javascript">
        function validateForm() {
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;
            const number = document.getElementById('number').value;
            
            // Custom validation messages
            if (username.length < 3 || username.length > 15) {
                alert('Username must be between 3 and 15 characters.');
                return false;
            }

            if (password.length < 3) {
                alert('Password must be at least 3 characters long.');
                return false;
            }

            if (number.length != 10) {
                alert('Number must be exactly 10 digits.');
                return false;
            }

            return true;
        }
    </script>
</body>
</html>
