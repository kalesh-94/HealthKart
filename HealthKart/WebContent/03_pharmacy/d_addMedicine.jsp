<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
    <%@ page import="com.healthkart.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>add Medicines</title>
</head>
<body>


<center>
<h1>Add User</h1>
<form action="d_addMedicine.jsp" method="post">



<label>Medicine's Name:</label>
<input type="text" name="mename" placeholder="Enter Med Name" required="required">
<br><br>

<label>Medicine's Quantity:</label>
<input type="text" name="mequantity" placeholder="Enter Address" required="required">
<br><br>
<label>Update Date:</label>
<input type="date" name="meupdateDate" placeholder="Enter Email" required="required">
<br><br>


<button type="submit">Add</button>

</form>
<br><br>

<a href="/HealthKart/index.html">Back to Dashboard</a>
</center>






<%

try {
	Connection con = DbConnection.connect();
	int meid = 100;
	int phid = GetSetpharm.getPhid();
String mename = request.getParameter("mename");
String mequantity = request.getParameter("mequantity");
String meupdateDate = request.getParameter("meupdateDate");



	PreparedStatement pstsm9 = con.prepareStatement("Insert into medicines values(?,?,?,?,?)");
	pstsm9.setInt(1,meid);
	pstsm9.setInt(2,phid);
	pstsm9.setString(3, mename);
	pstsm9.setString(4, mequantity);
	pstsm9.setString(5, meupdateDate);
	
	
	int i = pstsm9.executeUpdate();
	if(i>0){
		response.sendRedirect("c_pharmacyDashboard.html");
	}else{
		response.sendRedirect("e_pharmacy_Error.html");
	}
} 
catch (SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
} 

%>




</body>
</html>