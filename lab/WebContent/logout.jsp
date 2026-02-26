<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%


    // Invalidate the session if it exists
    if (session != null) {
        // Remove specific attributes if needed
        session.removeAttribute("email");
   

        // Invalidate the session
        session.invalidate();
    }

    // Redirect to a login page or home page
    response.sendRedirect("index.html"); // Replace with your logout page or home page
%>