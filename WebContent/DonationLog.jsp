<%@page import="java.sql.*" %>
<%@page import="com.snehal.charitysystem.db.*" %>
<%@page import="com.snehal.charity.services.*" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Donation Logs</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f0f0f0;
        margin: 0;
        padding: 20px;
    }

    .container {
        max-width: 960px;
        margin: 0 auto;
        background-color: #fff;
        padding: 20px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }

    h1 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
        background-color: #fff;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 12px;
        text-align: left;
    }

    th {
        background-color: #f2f2f2;
        font-weight: bold;
    }
</style>
</head>
<body>
<div class="container">
    <h1>Donation Logs</h1>
    <a href="DonorDashboard.html">Go to Dashboard</a>
    
    <%  
    try {
        Connection con = ConnectDb.dbCon();
        PreparedStatement ps = con.prepareStatement("select * from donationlogs");
        ResultSet rs = ps.executeQuery();
    %>
    <table>
        <tr> 
            <th>Id</th>
            <th>DonorId</th>
            <th>Project Id</th>
            <th>Donate Date</th>
            <th>Donate Time</th>
            <th>Amount</th>
        </tr>
        
        <% while (rs.next()) { %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getInt(2) %></td>
            <td><%= rs.getString(3) %></td>
            <td><%= rs.getDate(4) %></td>
            <td><%= rs.getTime(5) %></td>
            <td><%= rs.getString(6) %></td>
        </tr>
        <% } %>
    </table>
    
    <% 
        } catch(Exception e) {
            e.printStackTrace();
        }
    %>
</div>
</body>
</html>
