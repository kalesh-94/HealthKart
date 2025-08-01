package com.healthkart;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class userLogin
 */
public class userLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public userLogin() {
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
		
		String usemail = request.getParameter("usemail");
		String uspassword = request.getParameter("uspassword");
		
		System.out.println(usemail);
		System.out.println(uspassword);
		
		Connection con = DbConnection.connect();
		 
		PreparedStatement pstmt3;
		try {
			pstmt3 = con.prepareStatement("Select * from user where usemail=? and uspassword=?");
			pstmt3.setString(1, usemail);
			pstmt3.setString(2, uspassword);
			
			ResultSet rs = pstmt3.executeQuery();
			if(rs.next()){
				GetSetUserid.setUsid(rs.getInt(1));
				System.out.println("User login sucess !!!!");
				response.sendRedirect("04_user/c_userDashboard.html");
			}else{
				System.out.println("User login fail !!!!");
				response.sendRedirect("04_user/d_userError.html");
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		doGet(request, response);
	}

}
