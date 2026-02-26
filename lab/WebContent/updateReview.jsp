<%@ page import="java.sql.*, java.io.*" %>
<%@ include file="Connection.jsp" %>
<%
    String testId = request.getParameter("test_id");
    String updateQuery = "UPDATE tests SET review_status = ? WHERE test_id = ?";
  
    String message = "";

    try {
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
    } catch (SQLException e) {
        e.printStackTrace();
        message = "Error: " + e.getMessage();
    } finally {
        try { con.close(); } catch (SQLException e) { /* ignored */ }
    }
    
    // Redirect with a message
    response.sendRedirect("Analyst.jsp?message=" + message);
%>
