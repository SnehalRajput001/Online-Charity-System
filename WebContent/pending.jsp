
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
<table style ="border: 1px solid black;">
        <tr>
           <th style="border: 1px solid black;">ID</th>
           <th style="border: 1px solid black;">Ngo ID</th>
           <th style="border: 1px solid black;">ProjectName</th>
           <th style="border: 1px solid black;">ProjectDetails</th>
           <th style="border: 1px solid black;">ProjectAddress</th>
           <th style="border: 1px solid black;">City</th>
           <th style="border: 1px solid black;">State</th>
           <th style="border: 1px solid black;">Latitutde</th>
            <th style="border: 1px solid black;">Longitude</th>
           
           <th style="border: 1px solid black;">ProjectCost</th>
           <th style="border: 1px solid black;">Action-1</th>
           <th style="border: 1px solid black;">Action-2</th>
       </tr>
       <%
         try
       {
        	 Connection con= ConnectDb.dbCon();
        	 PreparedStatement ps=con.prepareStatement("select * from project where status=?");
        	 ps.setString(1,"pending");
        	 ResultSet rs= ps.executeQuery();
        	 while(rs.next())
        	 {%>
        		 <tr>
        		 <td width ="50" style="border: 1px solid black;"><%=rs.getInt(1) %></td>
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getInt(2) %></td>
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getString(3) %></td>
    	         <td width ="50" style="border: 1px solid black;"><%=rs.getString(4) %></td>
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getString(5) %></td>
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getString(6) %></td>
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getString(8) %></td>
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getString(9) %></td>
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getString(10) %></td>
    	         
    	         <td width ="250" style="border: 1px solid black;"> <%=rs.getFloat(11) %></td>
    	        <td> <a href="Ongoing.jsp?id=<%=rs.getInt(1) %>">Ongoing</a></td>
    	        <td> <a href="Completed.jsp?id=<%=rs.getInt(1) %>">Completed</a></td>
    	        
        		 </tr>
        	<%  }
       }
       catch(Exception e)
       {
    	   e.printStackTrace();
       }
       %>
</body>
</html>