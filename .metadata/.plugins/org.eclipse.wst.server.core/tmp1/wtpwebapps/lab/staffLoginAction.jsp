<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@include file="Connection.jsp" %>

<%
	String email,password;
	
	email = request.getParameter("email");
	password = request.getParameter("pass");
	System.out.println(email+" "+password);
	Statement st = con.createStatement();
	String staff_type = request.getParameter("staff_type");
	
	ResultSet rs = st.executeQuery("select * from staff where email ='"+email+"' and password='"+password+"' and staff_type='"+staff_type+"' ");
	if(rs.next())
	{
		session.setAttribute("email",email);
		session.setAttribute("staff",staff_type);
		response.sendRedirect("adminHome.jsp");
		
	}else{
		rs = st.executeQuery("select * from admin where email ='"+email+"' and password='"+password+"' ");
		if(rs.next())
		{
			session.setAttribute("email",rs.getString(2));
			session.setAttribute("staff",rs.getString(2));
			System.out.println(rs.getString(2));
			response.sendRedirect("adminHome.jsp?");

		}
		else{
		response.sendRedirect("staffLogin.html");
		}
	}
%>