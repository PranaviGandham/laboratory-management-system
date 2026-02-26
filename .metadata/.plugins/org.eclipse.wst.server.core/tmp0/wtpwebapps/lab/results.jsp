<%@ page import="java.sql.*, java.io.*, java.util.*"%>
<%@ page import="javax.servlet.*, javax.servlet.http.*"%>
<%@ include file="Connection.jsp"%>

<!DOCTYPE html>
<html>
<head>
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
	background: url("./gallery/2.jpg") no-repeat center center fixed;
	background-size: cover;
	font-family: "Josefin Sans", sans-serif;
  font-optical-sizing: auto;
  font-weight: <weight>;
  font-style: normal;
	margin: 0;
	padding-top: 56px; 
}
    .container {
        opacity: .9;
        font-size:30px;
        font-weight:bold;
        color:#fff;
        padding: 20px;
        border-radius: 5px;
        box-shadow: 0px 0px 10px 0px rgba(0, 0, 0, 0.1);
        margin-bottom: 20px;
    }

    h2 {
        margin-bottom: 20px;
    }

    .result-row {
        margin-bottom: 10px;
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
        <li class="nav-item"><a class="nav-link" href="./userhome.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="results.jsp">Results</a></li>
        <li class="nav-item"><a class="nav-link" href="profile.jsp">Profile</a></li>
        <li class="nav-item"><a class="nav-link" href="test.jsp">Tests</a></li>
        <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
    </ul>
</nav>

<div class="container">
    <h2>View Test Results</h2>
    <form method="post" action="">
        <div class="form-group">
            <label for="sampleId">Enter Sample ID:</label>
            <input type="text" class="form-control" id="sampleId" name="sampleId" placeholder="Enter Sample ID" required>
        </div>
        <button type="submit" class="btn btn-primary">View Results</button>
    </form>

    <%
    if (request.getMethod().equalsIgnoreCase("post")) {
        String sampleId = request.getParameter("sampleId");

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        ResultSet rs1 = null;

        try {
  

            // Query to retrieve results and status based on sample_id
            String query = "SELECT * FROM tests WHERE sample_id = ?";
            pstmt = con.prepareStatement(query);
            pstmt.setString(1, sampleId);

            rs = pstmt.executeQuery();

            // Display results if found
            if (rs.next()) {
                String sampleStatus = rs.getString("sample_status");
                String reviewStatus = rs.getString("Review_status");
                String resultStatus = rs.getString("Result_status");
                String result = rs.getString("result");

                // Query to retrieve analysis report from sample table
                String sampleQuery = "SELECT a_report FROM sample WHERE sample_id = ?";
                pstmt = con.prepareStatement(sampleQuery);
                pstmt.setString(1, sampleId);

                rs1 = pstmt.executeQuery();

                // Display analysis report if found
                if (rs1.next()) {
                    String report = rs1.getString("a_report");
                    // Display report content
                    if (report != null) {
                        String[] parts = report.split("; ");
                        for (String part : parts) {
                            out.println("<p>" + part + "</p>");
                        }
                        out.println("<p>Result: " + result + "</p>");
                    } else {
                        out.println("<p>Result not submitted yet</p>");
                    }
                } else {
                    out.println("<p>No report found for Sample ID: " + sampleId + "</p>");
                }

            } else {
                out.println("<p>No results found for Sample ID: " + sampleId + "</p>");
            }

        } catch (SQLException e) {
            out.println("Error: " + e.getMessage());
            e.printStackTrace(); // Print stack trace for debugging
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (rs1 != null) rs1.close();
                if (con != null) con.close();
            } catch (SQLException ex) {
                out.println("Error in closing database resources: " + ex.getMessage());
            }
        }
    }
    %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
</body>
</html>
