
<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="Connection.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Test Status Management</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:ital,wght@0,100..700;1,100..700&family=Major+Mono+Display&display=swap" rel="stylesheet">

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
    .table-container {
        margin-top: 20px;
    }
    .table-container table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }
    .table-container th, .table-container td {
        padding: 12px;
        text-align: center;
        border: 1px solid #ddd;
    }
    .update-button {
        background-color: #4CAF50;
        color: white;
        border: none;
        padding: 10px 20px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        font-size: 16px;
        margin-top: 10px;
        cursor: pointer;
        border-radius: 5px;
        outline: none;
        box-shadow: 0 0 10px #4CAF50;
        transition: box-shadow 0.3s ease;
    }
    .update-button:hover {
        box-shadow: 0 0 20px #4CAF50;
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
            <li class="nav-item"><a class="nav-link" href="processResults.jsp">Results</a></li>
           
            <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <div class="container">
  
         <% String message = request.getParameter("message");
           if (message != null && !message.isEmpty()) { %>
            <div class="alert alert-info alert-dismissible fade show" role="alert">
                <%= message %>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <% } %>
        
        
        <div class="table-container">
            <table class="table table-striped table-bordered">
                <thead class="table-dark">
                    <tr>
                        <th>Test ID</th>
                        <th>Sample ID</th>
                        <th>Test Type</th>
                       
                        <th>User_id</th>
                        <th>User details</th>
                         <th>Sample Status</th>
                         <th>Analysis Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                    String staffType =(String) session.getAttribute("staff");
                        Connection conn = null;
                        PreparedStatement pstmt = null;
                        ResultSet rs = null;
                        
                        try {
                            // Establish database connection
                        
                            // Query to retrieve test data
                            String sql = "SELECT t.test_id, t.sample_id, t.test_type, t.user_id, t.sample_status, s.user_info, t.review_status " +
                                         "FROM tests t " +
                                         "JOIN sample s ON t.sample_id = s.sample_id";
                            pstmt = con.prepareStatement(sql);
                            rs = pstmt.executeQuery();
                            
                            // Iterate through result set
                            while (rs.next()) {
                    %>
                                <tr>
                                    <td><%= rs.getString("test_id") %></td>
                                    <td><%= rs.getString("sample_id") %></td>
                                    <td><%= rs.getString("test_type") %></td>
                                    <td><%= rs.getString("user_id") %></td>
                                    <td><%= rs.getString("user_info") %></td>
                                    <td><%= rs.getString("sample_status") %></td>
                                     <td><%= rs.getString("review_status") %></td>
                                    <td>
                                        <% if (rs.getString("review_status").equals("Pending") && staffType.equals("Analyst") ) { %>
                                         <button class="update-button" onclick="redirectToAnalyzeTest('<%= rs.getString("test_type") %>', '<%= rs.getString("sample_id") %>', <%= rs.getString("test_id") %>)">Update Report</button>

                                        <% } %>
                                    </td>
                                </tr>
                    <% 
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            // Close resources
                            if (rs != null) try { rs.close(); } catch (SQLException e) { /* ignored */ }
                            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { /* ignored */ }
                            if (con != null) try { con.close(); } catch (SQLException e) { /* ignored */ }
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
<script>
        
        	function redirectToAnalyzeTest(testType, sampleID, testID) {
        	    window.location.href = 'analyzeTest.jsp?test_type=' + testType+ '&sample_id=' + sampleID + '&test_id=' + testID;
        	}

        
    </script>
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