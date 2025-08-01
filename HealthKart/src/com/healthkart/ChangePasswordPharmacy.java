package com.healthkart;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ChangePasswordPharmacy
 */
public class ChangePasswordPharmacy extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChangePasswordPharmacy() {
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
		String newPassword = request.getParameter("newPassword");
		String phemail = request.getParameter("phemail");
		String oldPassword = request.getParameter("oldPassword");
		
		
		Connection con = DbConnection.connect();
		try {
			PreparedStatement pstmt15 = con.prepareStatement("Update pharmacy set phpassword=? where phemail=? and phpassword=?");
			pstmt15.setString(1, newPassword);
			pstmt15.setString(2, phemail);
			pstmt15.setString(3, oldPassword);
			
			System.out.println(newPassword);
			System.out.println(phemail);
			System.out.println(oldPassword);
			int i = pstmt15.executeUpdate();
			if(i>0){
				response.sendRedirect("03_pharmacy/b_pharmacyLogin.html");
			}else{
				response.sendRedirect("03_pharmacy/e_pharmacy_Error.html");
				
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		doGet(request, response);
	}

}
