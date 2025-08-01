package com.healthkart;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import java.sql.*;

/**
 * Servlet implementation class pharmacyLogin
 */
public class pharmacyLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public pharmacyLogin() {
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
		
		String phemail = request.getParameter("phemail");
		String phpassword = request.getParameter("phpassword");
		
		System.out.println(phemail);
		System.out.println(phpassword);
		
		Connection con = DbConnection.connect();
		 
		PreparedStatement pstmt1;
		try {
			pstmt1 = con.prepareStatement("Select * from pharmacy where phemail=?");
			pstmt1.setString(1, phemail);
			
			ResultSet rs = pstmt1.executeQuery();
			if(rs.next()){
				GetSetpharm.setPhid(rs.getInt(1));
				response.sendRedirect("03_pharmacy/c_pharmacyDashboard.html");
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		 
		

		
		doGet(request, response);
	}

}
