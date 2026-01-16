package com.portal.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.portal.dao.DBConnection;

@WebServlet("/AddStaffServlet")
public class AddStaffServlet extends HttpServlet {
	protected void dopst(HttpServletRequest req,HttpServletResponse res)
	throws ServletException, IOException {
		
		String name = req.getParameter("statement");
		int branch = Integer.parseInt(req.getParameter("branchid"));
	
       
	try {
		Connection con = DBConnection.getConnection();
		PreparedStatement ps = 
				con.prepareStatement("INSERT INTO staffmst(staff_name,branch_id) VALUES(?,?)");
		ps.setString(1,name);
		ps.setInt(2,branch);
		ps.executeUpdate();
		res.sendRedirect("adminDashboard.jsp");
	}catch(Exception e) {
		e.printStackTrace();
	}
}
}