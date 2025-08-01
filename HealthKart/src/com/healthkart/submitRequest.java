package com.healthkart;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.sql.*;

/**
 * Servlet implementation class submitRequest
 */
public class submitRequest extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public submitRequest() {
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
		int reid =0;
		int usid = GetSetUserid.getUsid();
		String mename = request.getParameter("mename");
		String redate = request.getParameter("redate");
		
		
		Connection con = DbConnection.connect();
		
		PreparedStatement pstmt13;
		try {
			pstmt13 = con.prepareStatement("insert into requests values(?,?,?,?,?)");
			
			pstmt13.setInt(1, reid);
			pstmt13.setInt(2, usid);
			pstmt13.setString(3, mename);
			pstmt13.setString(4, redate);
			pstmt13.setString(5, "pending");
			
			int i = pstmt13.executeUpdate();
			
			if(i>0){
				response.sendRedirect("04_user/c_userDashboard.html");
			}else{
				response.sendRedirect("04_user/d_userError.html");;
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		doGet(request, response);
	}

}
