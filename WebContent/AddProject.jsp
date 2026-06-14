<%@page import="java.sql.*" %>
<%@page import="com.snehal.charitysystem.db.*" %>
<%@page import="com.snehal.charity.services.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <title>Add New Project</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f9;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            width: 90%;
            max-width: 600px;
            box-sizing: border-box;
        }

        .form-container h2 {
            margin-bottom: 20px;
            color: #4CAF50;
            text-align: center;
        }

        .form-container form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-container label {
            display: block;
            margin-bottom: 8px;
        }

        .form-container input[type="text"],
        .form-container input[type="number"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        .form-container .full-width {
            grid-column: 1 / -1;
        }

        .form-container input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
            grid-column: 1 / -1;
        }

        .form-container input[type="submit"]:hover {
            background-color: #45a049;
        }

        @media (max-width: 600px) {
            .form-container form {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Add New Project</h2>
        
        <form Action="AddProject.jsp" >
            <div>
                <label>NGO ID:</label>
                <input type="number" name="nid" placeholder="Enter NGO ID" required>
            </div>
            <div>
                <label>Project Name:</label>
                <input type="text" name="projectName" placeholder="Enter Project Name" required>
            </div>
            <div>
                <label>Project Detail:</label>
                <input type="text" name="projectDetails" placeholder="Enter Project Detail" required>
            </div>
            <div>
                <label>Project Address:</label>
                <input type="text" name="projectAddress" placeholder="Enter Project Address" required>
            </div>
            <div>
                <label>City:</label>
                <input type="text" name="city" placeholder="Enter City" required>
            </div>
            <div>
                <label>Pincode:</label>
                <input type="text" name="pincode" placeholder="Enter Pincode" required>
            </div>
            <div>
                <label>State:</label>
                <input type="text" name="state" placeholder="Enter State" required>
            </div>
            <div>
                <label>Latitude:</label>
                <input type="text" name="latitude" placeholder="Enter Latitude" required>
            </div>
            <div>
                <label>Longitude:</label>
                <input type="text" name="longitude" placeholder="Enter Longitude" required>
            </div>
            <div>
                <label>Project Cost:</label>
                <input type="text" name="projectCost" placeholder="Enter Project Cost" required>
            </div>
            <div>
                <label>Donation:</label>
                <input type="number" name="projectDonation" placeholder="Enter Donation" required>
            </div>
            <div class="full-width">
                <input type="submit" value="Submit">
            </div>
        </form>
    </div>

    <% 
    try {
        int pid = 0;
        String nid = request.getParameter("nid");
        String projectName = request.getParameter("projectName");
        String projectDetails = request.getParameter("projectDetails");
        String projectAddress = request.getParameter("projectAddress");
        String city = request.getParameter("city");
        String pincode = request.getParameter("pincode");
        String state = request.getParameter("state");
        String latitude = request.getParameter("latitude");
        String longitude = request.getParameter("longitude");
        String projectCost = request.getParameter("projectCost");
        String projectDonation = request.getParameter("donation");

        Connection con = ConnectDb.dbCon();
        PreparedStatement ps = con.prepareStatement("insert into project values(?,?,?,?,?,?,?,?,?,?,?,?,?)");
        ps.setInt(1, pid);
        ps.setInt(2, Integer.parseInt(nid));
        ps.setString(3, projectName);
        ps.setString(4, projectDetails);
        ps.setString(5,projectAddress);
        ps.setString(6, city);
        ps.setInt (7,Integer.parseInt( pincode));
        ps.setString(8, state);
        ps.setString(9, latitude);
        ps.setString(10, longitude);
        ps.setFloat(11, Float.parseFloat(projectCost));
        ps.setString(12, "OnGoing");
        ps.setFloat(13, Float.parseFloat(projectDonation));

        int i = ps.executeUpdate();
        if (i > 0) {
            response.sendRedirect("admindashboard.html");
        } else {
            response.sendRedirect("error.html");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    %>
</body>
</html>
