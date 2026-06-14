<%@page import="java.sql.*" %>
<%@page import="com.snehal.charitysystem.db.*" %>
<%@page import="com.snehal.charity.services.*" %>


<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
 
 <%
 try
 {
	 String pid= request.getParameter("id");
	 Connection con= ConnectDb.dbCon();
	 PreparedStatement ps= con.prepareStatement("update project set status=? where pid=?");
	 ps.setString(1,"Completed");
	 ps.setInt(2, Integer.parseInt(pid));
	 int i=ps.executeUpdate();
	 if(i>0)
	 {
		 response.sendRedirect("viewCompleted.jsp");
	 }
	 else
	 {
		 response.sendRedirect("index.html");
	 }
 }
 catch(Exception e)
 {
	 e.printStackTrace();
 }
 %>
</body>
</html>