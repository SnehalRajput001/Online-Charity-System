<%@page import="java.sql.*" %>
<%@page import="com.snehal.charitysystem.db.*" %>
<%@page import="com.snehal.charity.services.*" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Change Password</title>

<style>
h1{ text-align:center;
}
    /* Internal CSS styles */
    .password-form {
        max-width: 400px;
        margin: 0 auto;
        padding: 20px;
        background-color: #f2f2f2;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }

    .password-form label {
        font-weight: bold;
    }

    .password-form input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 10px;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 3px;
    }

    .password-form input[type="submit"] {
        width: 100%;
        padding: 10px;
        background-color: #4CAF50;
        color: white;
        border: none;
        border-radius: 3px;
        cursor: pointer;
    }

    .password-form input[type="submit"]:hover {
        background-color: #45a049;
    }
  
    
</style>

</head>
<body>

    <h1>Change Password</h1>

    <form action="ChangePassword.jsp" method="post" class="password-form">
 <a href="DonorDashboard.html">Go to Dashboard</a><br><br>
        <label>Old Password:</label><br>
        <input type="password" name="oldpass" placeholder="Enter Old Password" required><br><br>

        <label>New Password:</label><br>
        <input type="password" name="newpass" placeholder="Enter New Password" required><br><br>

        <input type="submit" value="Submit">

    </form>

    <% 
    try {
        int did = User.getDid(); // Assuming User12.getId() retrieves the donor's ID
        String password = request.getParameter("oldpass");
        String newpass = request.getParameter("newpass");

        if (newpass != null && password != null) {
            Connection con = null;
            PreparedStatement ps = null;
            try {
                con = ConnectDb.dbCon();
                ps = con.prepareStatement("update donor set password=? where did=? and password=?");
                ps.setString(1, newpass);
                ps.setInt(2, did);
                ps.setString(3, password);
                int i = ps.executeUpdate();
                
                if (i > 0) {
    %> 
                    <br><br>
                    <h3>Password Changed Successfully</h3>
    <% 
                } else {
    %> 
                    <br><br>
                    <h3>Password is not changed</h3>
    <% 
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            } finally {
                try {
                    if (ps != null) {
                        ps.close();
                    }
                    if (con != null) {
                        con.close();
                    }
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    %>

</body>
</html>
