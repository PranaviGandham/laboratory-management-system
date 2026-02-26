<%@ page import="java.sql.*, java.util.*, java.security.*, javax.xml.bind.DatatypeConverter" %>
<%@ page import="javax.servlet.http.*" %>
<%@ include file="Connection.jsp" %> 

<%
Connection conn = null;
PreparedStatement pstmt = null;

try {

    String email = (String) session.getAttribute("email"); 
    
   
    String testType = request.getParameter("test_type");
    String combinedData = request.getParameter("combined_data");
    
    // Generate a unique sample ID based on email, test type, and current timestamp
    String data = email + testType + System.currentTimeMillis();
    MessageDigest md = MessageDigest.getInstance("MD5");
    byte[] hashBytes = md.digest(data.getBytes());
    
    // Convert byte array to hexadecimal format for sample ID
    StringBuilder sb = new StringBuilder();
    for (byte b : hashBytes) {
        sb.append(String.format("%02x", b & 0xff)); // Ensure proper conversion to hexadecimal
    }
    String sampleId = sb.toString();
    
    // Truncate the sample ID to desired length (6 to 10 characters)
    int desiredLength = Math.min(Math.max(6, sampleId.length()), 10);
    sampleId = sampleId.substring(0, desiredLength);

    // Insert data into the sample table
    String insertQuery = "INSERT INTO sample (sample_id, test_type, email, user_info) VALUES (?, ?, ?, ?)";
    pstmt = con.prepareStatement(insertQuery);
    pstmt.setString(1, sampleId);
    pstmt.setString(2, testType);
    pstmt.setString(3, email);
    pstmt.setString(4, combinedData);
    
    pstmt.executeUpdate();
    
    // Close resources
    pstmt.close();
    con.close();
 // Redirect to payment page with sample ID as a parameter
    response.sendRedirect("./Payment.jsp?sampleId=" + sampleId+"&test_type="+testType);

} catch (Exception e) {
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
