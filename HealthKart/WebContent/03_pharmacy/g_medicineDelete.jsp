<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.sql.*" %>
    <%@ page import="com.healthkart.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Delete Medicine</title>
</head>
<body>


<% 
int meid = Integer.parseInt(request.getParameter("meid"));
Connection con = DbConnection.connect();

PreparedStatement pstmt11 = con.prepareStatement("delete from medicines where meid=?");
pstmt11.setInt(1, meid);

int i = pstmt11.executeUpdate();
if(i>0){
	response.sendRedirect("f_viewMedicine.jsp");
}


	
%>


</body>
</html>