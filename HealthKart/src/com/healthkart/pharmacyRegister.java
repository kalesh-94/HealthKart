package com.healthkart;

import java.io.IOException;
import java.sql.Connection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 * Servlet implementation class pharmacyRegister
 */
public class pharmacyRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public pharmacyRegister() {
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
		int phid = 0;
		String phname = request.getParameter("phname");
		String phlocation = request.getParameter("phlocation");
		String phcontact = request.getParameter("phcontact");
		String phemail = request.getParameter("phemail");
		String phpassword = request.getParameter("phpassword");
		
		System.out.println(phid);
		System.out.println(phname);
		System.out.println(phlocation);
		System.out.println(phcontact);
		System.out.println(phemail);
		System.out.println(phpassword);
		
		Connection con = DbConnection.connect();
		
		try {
			PreparedStatement pstsm = con.prepareStatement("Insert into pharmacy values(?,?,?,?,?,?)");
			pstsm.setInt(1, phid);
			pstsm.setString(2, phname);
			pstsm.setString(3, phlocation);
			pstsm.setString(4, phcontact);
			pstsm.setString(5, phemail);
			pstsm.setString(6, phpassword);
			
			int i = pstsm.executeUpdate();
			if(i>0){
				System.out.println("pharmacy Added suceessfuly !!");
				response.sendRedirect("03_pharmacy/b_pharmacyLogin.html");
			} else{
				System.out.println("error !!!!!!");
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		
		
		
		
		doGet(request, response);
	}

}
