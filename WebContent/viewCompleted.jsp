<%@page import="java.sql.*" %>
<%@page import="com.snehal.charitysystem.db.*" %>
<%@page import="com.snehal.charity.services.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Completed Projects</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        margin: 0;
        padding: 0;
    }
    table {
        border-collapse: collapse;
        width: 90%;
        margin: 20px auto;
        background-color: #fff;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        transition: transform 0.3s;
    }
    table:hover {
        transform: scale(1.02);
    }
    th, td {
        border: 1px solid #ddd;
        padding: 8px;
        text-align: left;
    }
    th {
        background-color: #007BFF;
        color: white;
        position: sticky;
        top: 0;
    }
    tr:nth-child(even) {
        background-color: #f2f2f2;
    }
    tr:hover {
        background-color: #ddd;
    }
    @media (max-width: 600px) {
        table, th, td {
            display: block;
            width: 100%;
        }
        th {
            position: relative;
            top: auto;
        }
        th, td {
            padding: 10px;
        }
        tr {
            margin-bottom: 10px;
            display: block;
        }
    }
</style>
</head>
<body>
<h1 style="text-align:center;">Completed Projects</h1>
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
    </tr>
    <%
    try {
        Connection con = ConnectDb.dbCon();
        PreparedStatement ps = con.prepareStatement("select * from project where status=?");
        ps.setString(1, "Completed");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
    %>
    <tr>
        <td><%= rs.getInt(1) %></td>
        <td><%= rs.getInt(2) %></td>
        <td><%= rs.getString(3) %></td>
        <td><%= rs.getString(4) %></td>
        <td><%= rs.getString(5) %></td>
        <td><%= rs.getString(6) %></td>
        <td><%= rs.getString(8) %></td>
        <td><%= rs.getString(9) %></td>
        <td><%= rs.getString(10) %></td>
        <td><%= rs.getFloat(11) %></td>
    </tr>
    <%
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    %>
</table>
</body>
</html>
