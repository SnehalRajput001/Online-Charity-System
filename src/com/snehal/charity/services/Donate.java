package com.snehal.charity.services;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDate;
import java.time.LocalTime;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.snehal.charitysystem.db.ConnectDb;

/**
 * Servlet implementation class Donate
 */
public class Donate extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Donate() {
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
		    int logid=0;
	        int did = User.getDid();
	        int pid = Integer.parseInt(request.getParameter("pid"));
	        float amount = Float.parseFloat(request.getParameter("amount"));
	        LocalDate donate_date	= LocalDate.now();
   	   		LocalTime donate_time = LocalTime.now();
	        try {
	            Connection con = ConnectDb.dbCon();
	            PreparedStatement ps = con.prepareStatement("insert into donationlogs values (?, ?, ?, ?, ?, ?)");
	            ps.setInt(1,logid);
	     	   	ps.setInt(2,did);
	     	   	ps.setInt(3,pid);
	     	   	ps.setDate(4, java.sql.Date.valueOf(donate_date));
	     	   	ps.setTime(5, java.sql.Time.valueOf(donate_time));
	     	   	ps.setFloat(6,amount);
	            int i = ps.executeUpdate();
	            if (i>0)
	            {
	            	if(amount>=0)
	            	{
	            		PreparedStatement ps1=con.prepareStatement("update project set projectDonation=(projectDonation+?) where pid=?");
	            		ps1.setFloat(1, amount);
	            		ps1.setInt(2, pid);
	            		int j= ps1.executeUpdate();
	            		if(j>0)
	            		{
	            			response.sendRedirect("DonationLog.jsp");
	            		}
	            		else
	            		{
	            			response.sendRedirect("error.html");
	            		}
	            		
	            	}
	            	
	            		
	            }
	            else{
	            	response.sendRedirect("error.html");
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        
	}

}
