package com.healthkart;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

/**
 * Servlet implementation class UpdateRequest
 */
public class UpdateRequest extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateRequest() {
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
		
		int reid = Integer.parseInt(request.getParameter("reid"));
        String status = request.getParameter("status");
		
		
        try {
            Connection con = DbConnection.connect();
            PreparedStatement pst = con.prepareStatement("update requests set restatus=? where reid=?");
            pst.setString(1, status);
            pst.setInt(2, reid);

            int i = pst.executeUpdate();

            if (i > 0) {
                response.sendRedirect("03_pharmacy/h_viewRequest.jsp"); // Success - reload updated page
            } else {
                response.sendRedirect("e_pharmacy_Error.html"); // If no rows updated
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("e_pharmacy_Error.html");
        }
		
		doGet(request, response);
	}

}
