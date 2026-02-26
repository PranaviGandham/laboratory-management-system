<%@ page import="java.sql.*, java.io.*, java.util.*" %>
<%@ page import="javax.servlet.*, javax.servlet.http.*" %>
<%@ include file="Connection.jsp" %>

<%
// Retrieve session data (email or user_id)
String email = (String) session.getAttribute("email"); 
String testType = request.getParameter("test_type");

// Retrieve sample_id from request parameters
String sampleId = request.getParameter("sample_id");

Connection conn = null;
PreparedStatement pstmt = null;

try {

    // Insert data into the test table
    String insertQuery = "INSERT INTO tests (user_id, test_type, sample_id) VALUES (?, ?, ?)";
    pstmt = con.prepareStatement(insertQuery);
    pstmt.setString(1, email); // Assuming user_id is stored as email in session
    pstmt.setString(2, testType);
    pstmt.setString(3, sampleId);

    pstmt.executeUpdate();

    // Close resources
    pstmt.close();
    con.close();

    // Confirmation message or redirect to a success page
    out.println("Test information successfully saved you can check your status in results.");
    out.println("<div> <a href ='./test.jsp' > back </a> </div>");
} catch (SQLException e) {
    out.println("Error: " + e.getMessage());
    out.println("<div> <a href ='./test.jsp' > back </a> </div>");
    e.printStackTrace(); // Print stack trace for debugging
} finally {
    try {
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    } catch (SQLException ex) {
        out.println("Error in closing database resources: " + ex.getMessage());
        out.println("<div> <a href ='./test.jsp' > back </a> </div>");
    }
}
%>
