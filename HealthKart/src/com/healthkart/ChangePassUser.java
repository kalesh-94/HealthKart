package com.healthkart;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ChangePassUser
 */
public class ChangePassUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChangePassUser() {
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
		String usemail = request.getParameter("usemail");
		String oldPassword = request.getParameter("oldPassword");
		
		
		Connection con = DbConnection.connect();
		try {
			PreparedStatement pstmt15 = con.prepareStatement("Update user set uspassword=? where usemail=? and uspassword=?");
			pstmt15.setString(1, newPassword);
			pstmt15.setString(2, usemail);
			pstmt15.setString(3, oldPassword);
			
			System.out.println(newPassword);
			System.out.println(usemail);
			System.out.println(oldPassword);
			int i = pstmt15.executeUpdate();
			if (i > 0) {
				response.sendRedirect("04_user/b_userLogin.html");
			} else {
				response.sendRedirect("04_user/d_userError.html");
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	
		
	}

}
