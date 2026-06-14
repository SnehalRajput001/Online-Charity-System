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
<form Action="donation.jsp" >
<input type="submit" value="submit">
</form>


                    <table>
                      <tr> 
                         <th>Id</th>
                         <th>Ngo-Id</th>
                         <th>Project Name</th>
                         <th>Project Detail</th>
                         <th>project Address</th>
                         <th>city</th>
                         <th>pincode</th>
                         <th>state</th>
                         <th>latitude</th>
                         <th>longitude</th>
                         <th>Project cost</th>
                       
                         <th>Project donation</th>
                          <th> status</th>

                         
                       </tr> 
  <%
        try {
        
            int amount =Integer.parseInt( request.getParameter("amount"));
            
            int logid=Integer.parseInt(request.getParameter("logid"));

            Connection con = ConnectDb.dbCon();
            
            PreparedStatement ps1 = con.prepareStatement("select amount from donationlogs where logid=?");
            ps1.setInt(1, amount);
            ps1.setInt(2, logid);
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) {
                float projectDonation  = rs1.getFloat("projectDonation");
                if (amount >= 0) {
                    projectDonation =  projectDonation + amount;
                    PreparedStatement ps2 = con.prepareStatement("update project set projectDonation=? where logid=?");
                    ps2.setFloat(1, projectDonation);
                    ps2.setInt(2, logid);
                    int i = ps2.executeUpdate();
                    {
                    
            
          
            PreparedStatement ps = con.prepareStatement("select * from project ");
          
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
                               
                               <td><%= rs.getString(7) %></td>
                               <td><%= rs.getString(8) %></td>
                               <td><%= rs.getString(9) %></td>
                               <td><%= rs.getString(10) %></td>
                               <td><%= rs.getFloat(11) %></td>
                               <td><%= rs.getFloat(12) %></td>
                               <td><%= rs.getString(14) %></td>
                               
                            
                      </tr>
                   
                      </table>
                      
               <%    
            
                    }
                    }
                }
                     
                else {
                        response.sendRedirect("error.html");
                    }
                } 
                  else {
                    response.sendRedirect("error.html");
                }
            
        } 
  catch (Exception e) {
            e.printStackTrace();
        }
        %>
 </table>
</body>
</html>