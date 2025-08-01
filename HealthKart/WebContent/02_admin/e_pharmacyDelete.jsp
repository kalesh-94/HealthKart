<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.sql.*" %>
    <%@ page import="com.healthkart.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Delete Pharmacy</title>
</head>
<body>
<% 
int phid = Integer.parseInt(request.getParameter("phid"));
Connection con = DbConnection.connect();

PreparedStatement pstmt5 = con.prepareStatement("delete from pharmacy where phid=?");
pstmt5.setInt(1, phid);

int i = pstmt5.executeUpdate();
if(i>0){
	response.sendRedirect("d_viewPharmacy.jsp");
}



	
%>
</body>
</html>