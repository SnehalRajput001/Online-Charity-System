<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*" %>
     <%@page import="java.time.LocalTime" %>
<%@page import="com.snehal.charitysystem.db.*" %>
<%@page import="com.snehal.charity.services.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donation Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 20px;
            padding: 20px;
        }
        .donation-form {
            max-width: 600px;
            margin: auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .donation-form h2 {
            text-align: center;
            color: #333;
        }
        .donation-form label {
            display: block;
            margin-bottom: 10px;
            color: #666;
        }
        .donation-form input[type="text"],
        .donation-form input[type="email"],
        .donation-form input[type="number"] {
            width: calc(100% - 20px);
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }
        .donation-form input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        .donation-form input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="donation-form">
        <h2>Donation Form</h2>
        <form action="projectDonation.jsp" method="post">
        	<input type="hidden" name="pid" value=<%= request.getParameter("pid")%>>
            <label for="amount">Donation Amount (INR):</label>
            <input type="number" id="amount" name="amount" min="1" step="any" required>
            <input type="submit" value="Submit Donation">
        </form>
       
    </div>
</body>
</html>
