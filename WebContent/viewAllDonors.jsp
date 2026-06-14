<%@page import="java.sql.*" %>
<%@page import="com.snehal.charitysystem.db.*" %>
<%@page import="com.snehal.charity.services.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Donors List</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background-color: #f0f0f0;
    margin: 0;
    padding: 20px;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
  }

  th, td {
    border: 1px solid #ddd;
    padding: 8px;
    text-align: left;
  }

  th {
    background-color: #f2f2f2;
  }

  @media (max-width: 768px) {
    table {
      overflow-x: auto;
      display: block;
    }
  }
</style>
</head>
<body>
<table>
  <tr>
    <th>ID</th>
    <th>Name</th>
    <th>Address</th>
    <th>City</th>
    <th>Contact</th>
    <th>Email</th>
  </tr>
  <% try {
       Connection con= ConnectDb.dbCon();
       PreparedStatement ps=con.prepareStatement("select * from donor ");
       ResultSet rs= ps.executeQuery();
       while(rs.next()) {%>
         <tr>
           <td><%=rs.getInt(1) %></td>
           <td><%=rs.getString(2) %></td>
           <td><%=rs.getString(3) %></td>
           <td><%=rs.getString(4) %></td>
           <td><%=rs.getString(5) %></td>
           <td><%=rs.getString(6) %></td>
         </tr>
  <%    }
     } catch(Exception e) {
       e.printStackTrace();
     }
  %>
</table>
</body>
</html>
