package com.snehal.charity.services;


import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.snehal.charitysystem.db.*;



/**
 * Servlet implementation class DonorRegistration
 */
public class DonorRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DonorRegistration() {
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
			int did=0;
			String name=request.getParameter("name");
			String address=request.getParameter("address");
			String city=request.getParameter("city");
			String contact=request.getParameter("contact");
			String email=request.getParameter("email");
			String password=request.getParameter("password");
			Connection con= ConnectDb.dbCon();
			PreparedStatement ps= con.prepareStatement("insert into donor values(?,?,?,?,?,?,?)");
			ps.setInt(1, did);
			ps.setString(2, name);
			ps.setString(3, address);
			ps.setString(4, city);
			ps.setString(5, contact);
			ps.setString(6, email);
			ps.setString(7, password);
			int i=ps.executeUpdate();
			if(i>0)
			{
				
				response.sendRedirect("index.html");
				
			}
			else
			{
				response.sendRedirect("register.html");
			}
		}
	
		catch(Exception e)
		{
			e.printStackTrace();
		}

	}

}
