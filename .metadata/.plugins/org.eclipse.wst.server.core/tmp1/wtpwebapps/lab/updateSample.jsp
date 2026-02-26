<%@ page import="java.sql.*, java.io.*" %>
<%@ include file="Connection.jsp" %>
<%
    String testId = request.getParameter("test_id");
    String updateQuery = "UPDATE tests SET sample_status = ? WHERE test_id = ?";
    String redirectURL = "sample.jsp";
    String message = "";

    try {
        PreparedStatement pstmt = con.prepareStatement(updateQuery);
        pstmt.setString(1, "Collected");
        pstmt.setString(2, testId);
        
        int rowsAffected = pstmt.executeUpdate();
        if (rowsAffected > 0) {
            message = "Sample status updated successfully.";
        } else {
            message = "Failed to update sample status.";
        }
        
        pstmt.close();
    } catch (SQLException e) {
        e.printStackTrace();
        message = "Error: " + e.getMessage();
    } finally {
        try { con.close(); } catch (SQLException e) { /* ignored */ }
    }
    
    // Redirect with a message
    response.sendRedirect("sample.jsp?message=" + message);
%>
