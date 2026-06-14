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
<title>Project List</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        margin: 0;
        padding: 0;
    }
    
    .container {
        width: 100%;
        max-width: 1200px;
        margin: 20px auto;
        background-color: #fff;
        padding: 20px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        border-radius: 5px;
        overflow-x: auto;
    }
    
    table {
        width: 100%;
        border-collapse: collapse;
    }
    
    th, td {
        padding: 10px;
        text-align: left;
        border: 1px solid #ddd;
    }
    
    th {
        background-color: #f2f2f2;
        font-weight: bold;
    }
    
    tr:nth-child(even) {
        background-color: #f9f9f9;
    }
</style>
</head>
<body>
<div class="container">
    <table>
        <tr>
           <th>ID</th>
           <th>Ngo ID</th>
           <th>Project Name</th>
           <th>Project Details</th>
           <th>Project Address</th>
           <th>City</th>
           <th>State</th>
           <th>Latitude</th>
           <th>Longitude</th>
           <th>Project Cost</th>
           <th>Donate</th>
        </tr>
        <% 
        try {
            Connection con = ConnectDb.dbCon();
            PreparedStatement ps = con.prepareStatement("select * from project where status=?");
            ps.setString(1, "Ongoing");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
        %>
            <tr>
                <td><%=rs.getInt(1) %></td>
                <td><%=rs.getInt(2) %></td>
                <td><%=rs.getString(3) %></td>
                <td><%=rs.getString(4) %></td>
                <td><%=rs.getString(5) %></td>
                <td><%=rs.getString(6) %></td>
                <td><%=rs.getString(8) %></td>
                <td><%=rs.getString(9) %></td>
                <td><%=rs.getString(10) %></td>
                <td><%=rs.getFloat(11) %></td>
                <td><a href=Donate.jsp?pid=<%=rs.getInt(1)%>>Donate</a><td>
            </tr>
        <% 
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        %>
    </table>
</div>
</body>
</html>
