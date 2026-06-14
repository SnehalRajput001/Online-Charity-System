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
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        margin: 20px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    table, th, td {
        border: 1px solid #ccc;
    }

    th, td {
        padding: 10px;
        text-align: left;
    }

    th {
        background-color: #f2f2f2;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }
</style>

</head>
<body>
    <h1>Donation Logs</h1>
     <a href="DonorDashboard.html">Go to Dashboard</a><br><br>

    <table>
        <tr> 
            <th>Id</th>
            <th>DonorId</th>
            <th>Project_id</th>
            <th>Donate Date</th>
            <th>Donate Time</th>
            <th>Amount</th>
        </tr>

        <%  
        try {
            int did = User.getDid();
            Connection con = ConnectDb.dbCon();
            
            PreparedStatement ps = con.prepareStatement("select * from donationlogs where did=?");
            ps.setInt(1, did);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getInt(2) %></td>
            <td><%= rs.getString(3) %></td>
            <td><%= rs.getDate(4) %></td>
            <td><%= rs.getTime(5) %></td>
            <td><%= rs.getString(6) %></td>
        </tr>
        <% 
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        %>
    </table>
</body>
</html>
