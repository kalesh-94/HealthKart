package com.healthkart;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

/**
 * Servlet implementation class addMedicine
 */
public class addMedicine extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public addMedicine() {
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
		
		
		 String mename = request.getParameter("mename");
	        String mequantity = request.getParameter("mequantity");
	        String meupdateDate = request.getParameter("meupdateDate");

	        int meid = 0; 
	        int phid = GetSetpharm.getPhid(); // From session or global static class

	        Connection con = null;
	        try {
	            con = DbConnection.connect();
	            PreparedStatement pstm10 = con.prepareStatement("INSERT INTO medicines VALUES (?, ?, ?, ?, ?)");

	            pstm10.setInt(1, meid);
	            pstm10.setInt(2, phid);
	            pstm10.setString(3, mename);
	            pstm10.setString(4, mequantity);
	            pstm10.setString(5, meupdateDate);
	            
	            
	            System.out.println(meid);
	            System.out.println(phid);
	            System.out.println(mename);
	            System.out.println(mequantity);
	            System.out.println(meupdateDate);

	            int i = pstm10.executeUpdate();

	            if (i > 0) {
	                response.sendRedirect("03_pharmacy/c_pharmacyDashboard.html");
	            } else {
	                response.sendRedirect("03_pharmacy/e_pharmacy_Error.html");
	            }

	        } catch (SQLException e) {
	            e.printStackTrace();
	            response.sendRedirect("03_pharmacy/e_pharmacy_Error.html");
	        }
		
		
		doGet(request, response);
	}

}
