<%@ page import="java.sql.*" %>
<%@ include file="Connection.jsp" %>

<%
    String testType = request.getParameter("test_type");
String sampleID = request.getParameter("sample_id");
String testId = request.getParameter("test_id");
System.out.println(testId);
    String message = "";

    if(request.getParameter("submit") != null) {
       
        String a_report = "Test Type: " + testType + "; ";

        // Collecting form data based on test type
        if("Blood Sugar Test".equals(testType)) {
            String fastingBloodSugar = request.getParameter("fasting_blood_sugar");
            String postMealBloodSugar = request.getParameter("post_meal_blood_sugar");
            a_report += "Fasting Blood Sugar: " + fastingBloodSugar + " mg/dL (Normal Range: 70-99 mg/dL); " +
                        "Post-Meal Blood Sugar: " + postMealBloodSugar + " mg/dL (Normal Range: <140 mg/dL)";
        } else if("Cholesterol Test".equals(testType)) {
            String totalCholesterol = request.getParameter("total_cholesterol");
            String hdlCholesterol = request.getParameter("hdl_cholesterol");
            String ldlCholesterol = request.getParameter("ldl_cholesterol");
            a_report += "Total Cholesterol: " + totalCholesterol + " mg/dL (Normal Range: <200 mg/dL); " +
                        "HDL Cholesterol: " + hdlCholesterol + " mg/dL (Normal Range: >40 mg/dL (men), >50 mg/dL (women)); " +
                        "LDL Cholesterol: " + ldlCholesterol + " mg/dL (Normal Range: <100 mg/dL)";
        } else if("HbA1c Test".equals(testType)) {
            String hba1cLevel = request.getParameter("hba1c_level");
            a_report += "HbA1c Level: " + hba1cLevel + " % (Normal Range: <5.7%; Prediabetes: 5.7% - 6.4%; Diabetes: >6.5%)";
        } else if("Kidney Function Test".equals(testType)) {
            String creatinine = request.getParameter("creatinine");
            String bun = request.getParameter("bun");
            String gfr = request.getParameter("gfr");
            a_report += "Serum Creatinine: " + creatinine + " mg/dL (Normal Range: 0.6 - 1.2 mg/dL (men), 0.5 - 1.1 mg/dL (women)); " +
                        "BUN: " + bun + " mg/dL (Normal Range: 7 - 20 mg/dL);" +
                        "GFR: " + gfr + " mL/min/1.73m² (Normal Range: >90 mL/min/1.73m²)";
        }

        // Storing data in the database
        try {
           
            PreparedStatement ps = con.prepareStatement("UPDATE sample SET a_report = ? WHERE sample_id = ?");
            ps.setString(1, a_report);
            ps.setString(2, sampleID);
            int result = ps.executeUpdate();
            if(result > 0) {
            	
            	
                String updateQuery = "UPDATE tests SET review_status = ? WHERE test_id = ?";
            	
                PreparedStatement pstmt = con.prepareStatement(updateQuery);
                pstmt.setString(1, "Submitted");
                pstmt.setString(2, testId);
                
                int rowsAffected = pstmt.executeUpdate();
                if (rowsAffected > 0) {
                    message = "Review status updated successfully.";
                } else {
                    message = "Failed to update Review status.";
                }
                
                pstmt.close();
            con.close();
        } 
        }catch(Exception e) {
            e.printStackTrace();
            message = "An error occurred";
        }
     // Redirect with a message
        response.sendRedirect("Analyst.jsp?message=" + message);
    }
%>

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
.container {
    margin-top: 20px;
}

.analysis-container {
    background-color: rgba(255, 255, 255, 0.8);
    border-radius: 10px;
    padding: 20px;
    margin: auto;
    max-width: 600px;
    text-align: center;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.5);
}

.analysis-heading {
    font-size: 24px;
    font-weight: bold;
    margin-bottom: 20px;
}

.analysis-content {
    font-size: 18px;
    margin-bottom: 20px;
}

.navbar {
    background-color: #e3f2fd;
}

.form-label {
    font-weight: bold;
}

.form-control {
    margin-bottom: 15px;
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



    <div class="container">
        <div class="analysis-container">
            <div class="analysis-heading"><%= testType %> Analysis</div>
            <form action="analyzeTest.jsp" method="post">
                <input type="hidden" name="test_type" value="<%= testType %>">
                <div class="form-group">
                    <label for="sample_id" class="form-label">Sample ID:</label>
                    <input type="text" id="sample_id" name="sample_id" value="<%= sampleID %>" class="form-control" readonly>
                    <input type="text" id="test_id" name="test_id" value="<%= testId %>" hidden>
                </div>

                <% if("Blood Sugar Test".equals(testType)) { %>
                    <div class="form-group">
                        <label for="fasting_blood_sugar" class="form-label">Fasting Blood Sugar (mg/dL):</label>
                        <input type="text" id="fasting_blood_sugar" name="fasting_blood_sugar" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label for="post_meal_blood_sugar" class="form-label">Post-Meal Blood Sugar (mg/dL):</label>
                        <input type="text" id="post_meal_blood_sugar" name="post_meal_blood_sugar" class="form-control" required>
                    </div>
                <% } else if("Cholesterol Test".equals(testType)) { %>
                    <div class="form-group">
                        <label for="total_cholesterol" class="form-label">Total Cholesterol (mg/dL):</label>
                        <input type="text" id="total_cholesterol" name="total_cholesterol" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label for="hdl_cholesterol" class="form-label">HDL Cholesterol (mg/dL):</label>
                        <input type="text" id="hdl_cholesterol" name="hdl_cholesterol" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label for="ldl_cholesterol" class="form-label">LDL Cholesterol (mg/dL):</label>
                        <input type="text" id="ldl_cholesterol" name="ldl_cholesterol" class="form-control" required>
                    </div>
                <% } else if("HbA1c Test".equals(testType)) { %>
                    <div class="form-group">
                        <label for="hba1c_level" class="form-label">HbA1c Level (%):</label>
                        <input type="text" id="hba1c_level" name="hba1c_level" class="form-control" required>
                    </div>
                <% } else if("Kidney Function Test".equals(testType)) { %>
                    <div class="form-group">
                        <label for="creatinine" class="form-label">Serum Creatinine (mg/dL):</label>
                        <input type="text" id="creatinine" name="creatinine" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label for="bun" class="form-label">Blood Urea Nitrogen (BUN) (mg/dL):</label>
                        <input type="text" id="bun" name="bun" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label for="gfr" class="form-label">Glomerular Filtration Rate (GFR) (mL/min/1.73m²):</label>
                        <input type="text" id="gfr" name="gfr" class="form-control" required>
                    </div>
                <% } %>

                <button type="submit" name="submit" class="btn btn-primary">Submit</button>
            </form>
            <p class="mt-3"><%= message %></p>
        </div>
    </div>
</body>
</html>
