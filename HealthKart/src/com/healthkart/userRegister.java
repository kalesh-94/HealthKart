package com.healthkart;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class userRegister
 */
public class userRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public userRegister() {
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
		
		int usid = 0;
		String usname = request.getParameter("usname");
		String uscontact = request.getParameter("uscontact");
		String usaddress = request.getParameter("usaddress");
		String usemail = request.getParameter("usemail");
		String uspassword = request.getParameter("uspassword");
		
		System.out.println(usid);
		System.out.println(usname);
		System.out.println(uscontact);
		System.out.println(usaddress);
		System.out.println(usemail);
		System.out.println(uspassword);
		
		Connection con = DbConnection.connect();
		
		try {
			PreparedStatement pstsm2 = con.prepareStatement("Insert into user values(?,?,?,?,?,?)");
			pstsm2.setInt(1,usid);
			pstsm2.setString(2, usname);
			pstsm2.setString(3, uscontact);
			pstsm2.setString(4, usaddress);
			pstsm2.setString(5, usemail);
			pstsm2.setString(6, uspassword);
			
			int i = pstsm2.executeUpdate();
			if(i>0){
				System.out.println("User Register suceessfuly !!");
				response.sendRedirect("04_user/b_userLogin.html");
			} else{
				System.out.println("error !!!!!!");
				response.sendRedirect("04_user/d_userError.html");
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		doGet(request, response);
	}

}
