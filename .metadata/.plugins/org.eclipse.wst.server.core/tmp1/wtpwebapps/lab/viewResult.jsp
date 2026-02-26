<%@ page import="java.sql.*, java.util.*"%>
<%@ include file="Connection.jsp"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Result</title>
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
	font-weight: normal;
	font-style: normal;
	margin: 0;
	padding-top: 56px;
}

.container {
	margin-top: 20px;
}

.result-container {
	background-color: rgba(255, 255, 255, 0.8);
	border-radius: 10px;
	padding: 20px;
	margin: auto;
	max-width: 600px;
	text-align: center;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.5);
}

.result-heading {
	font-size: 24px;
	font-weight: bold;
	margin-bottom: 20px;
}

.result-content {
	font-size: 18px;
	margin-bottom: 20px;
}

.navbar {
	background-color: #e3f2fd;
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

			<li class="nav-item"><a class="nav-link" href="Analyst.jsp">Analysis</a></li>
			<li class="nav-item"><a class="nav-link"
				href="processResults.jsp">Results</a></li>

			<li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
		</ul>
	</nav>


	<div class="container">
		<div class="result-container">
			<div class="result-heading">Report</div>
			<div class="result-content">
				<% 
                    String test_id = request.getParameter("test_id");
                
                    PreparedStatement pstmt = null;
                    ResultSet rs = null;

                    try {
                        // Establish database connection
                    
                        // Query to retrieve result data
                        String sql = "SELECT a_report,result FROM tests inner join sample on sample.sample_id = tests.sample_id WHERE test_id = ?";
                        pstmt = con.prepareStatement(sql);
                        pstmt.setString(1, test_id);
                        rs = pstmt.executeQuery();

                        if (rs.next()) {
                            String result = rs.getString("result");
                            String report = rs.getString("a_report");
                            
                            if (result != null && !result.isEmpty()) {
                %>
				<%= result %>
				
				
					<% 
                
                if (report != null && !report.isEmpty()) {
                    String[] parts = report.split("; ");
                    for (String part : parts) {
                        out.println("<p>" + part + "</p>");
                    }
                            } else {
                %>
				
				Results not yet submitted.
				<% 
                            }
                        } else {
                %>
				Invalid Test ID.
				<% 
                        }
                    }
                    }catch (SQLException e) {
                        e.printStackTrace();
                %>
				Error retrieving result.
				<% 
                    } finally {
                        // Close resources
                        if (rs != null) try { rs.close(); } catch (SQLException e) { /* ignored */ }
                        if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { /* ignored */ }
                        if (con != null) try { con.close(); } catch (SQLException e) { /* ignored */ }
                    }
                %>
			</div>
		</div>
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
</body>
</html>
