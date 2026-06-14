package com.snehal.charity.services;
import com.snehal.charitysystem.db.ConnectDb;

import java.io.IOException;
import java.sql.*;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



/**
 * Servlet implementation class AddProject
 */
public class AddProject extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddProject() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		try
		{
			int pid=0;
			int nid= 12345;
			String projectName= request.getParameter("projectName");
			String projectDetails= request.getParameter("projectDetails");
			String projectAddress= request.getParameter("projectAddress");
			String city= request.getParameter("city");
			int pincode= Integer.parseInt(request.getParameter("pincode"));
			String state= request.getParameter("state");
			String latitude= request.getParameter("latitude");
			String longitude= request.getParameter("longitude");
			float projectCost= Float.parseFloat(request.getParameter("projectCost"));
			String status= "pending";
			Connection con= ConnectDb.dbCon();
			PreparedStatement ps= con.prepareStatement("insert into project values(?,?,?,?,?,?,?,?,?,?,?,?)");
			ps.setInt(1, pid);
			ps.setInt(2, nid);
			ps.setString(3, projectName);
			ps.setString(4, projectDetails);
			ps.setString(5, projectAddress);
			ps.setString(6, city);
			ps.setInt(7, pincode);
			ps.setString(8, state);
			ps.setString(9, latitude);
			ps.setString(10, longitude);
			ps.setFloat(11, projectCost);
			ps.setString(12, status);
			int i=ps.executeUpdate();
			if(i>0)
			{
				
				response.sendRedirect("admindashboard.html");
				ProjectUser.setPid(pid);
				
			}
			else
			{
				response.sendRedirect("index.html");
			}

		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}

}
