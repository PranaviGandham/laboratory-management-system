<%@ page import="java.sql.*, java.net.URLEncoder" %>
<%@ include file="Connection.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Write Test Result</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:ital,wght@0,100..700;1,100..700&family=Major+Mono+Display&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <style>
        body {
            background: url("./gallery/1.jpg") no-repeat center center fixed;
            background-size: cover;
            font-family: "Josefin Sans", sans-serif;
            margin: 0;
            padding-top: 56px; 
        }
        .container {
            margin-top: 20px;
        }
        .form-container {
            max-width: 600px;
            margin: auto;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .btn-submit {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 5px;
            outline: none;
            box-shadow: 0 0 10px #4CAF50;
            transition: box-shadow 0.3s ease;
        }
        .btn-submit:hover {
            box-shadow: 0 0 20px #4CAF50;
        }
    </style>
    <link rel = "stylesheet" href="./css/style.css">
</head>
<body>
   	<header>
		<h1>Laboratory Management System</h1>
	</header>
        <nav class="navbar navbar-expand-lg navbar-light bg-light fixed-top">
            <div class="container-fluid">
               
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav">
                        <li class="nav-item">
                            <a class="nav-link active" aria-current="page" href="./adminHome.jsp">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="sample.jsp">Sample</a>
                        </li>
                        <% 
                            String staffType = (String) session.getAttribute("staff");
                            if (staffType == null || !staffType.equals("Sample Collector")) {
                        %>
                            <li class="nav-item">
                                <a class="nav-link" href="Analyst.jsp">Analysis</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="viewResult.jsp">Results</a>
                            </li>
                        <% } %>
                        <li class="nav-item">
                            <a class="nav-link" href="logout.jsp">Logout</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
    

    <div class="container">
        <div class="form-container">
            <h2>Write Test Result</h2>
            <form action="writeResult.jsp" method="POST">
                <div class="form-group">
                    <label for="test_id">Test ID:</label>
                    <input type="text" id="test_id" name="test_id" class="form-control" value="<%= request.getParameter("test_id") %>" readonly>
                </div>
                <div class="form-group">
                    <label for="result">Result:</label>
                    <textarea id="result" name="result" class="form-control" rows="5" required></textarea>
                </div>
                <button type="submit" class="btn btn-submit">Submit Result</button>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String test_id = request.getParameter("test_id");
        String result = request.getParameter("result");

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
          

            String sql = "UPDATE tests SET result_status = ?, result = ? WHERE test_id = ?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, "Submitted");
            pstmt.setString(2, result);
            pstmt.setString(3, test_id);

            int rowsAffected = pstmt.executeUpdate();

            if (rowsAffected > 0) {
                String message = "Result submitted successfully!";
                response.sendRedirect("processResults.jsp?message=" + URLEncoder.encode(message, "UTF-8"));
            } else {
                String message = "Failed to submit result.";
                response.sendRedirect("processResults.jsp?message=" + URLEncoder.encode(message, "UTF-8"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            if (con != null) try { con.close(); } catch (SQLException e) {}
        }
    }
%>
