<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
    <%@ page import="com.healthkart.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Add User</title>
</head>
<style>

/* add-user.css - Premium Black Theme for Add User Page */

body {
  margin: 0;
  padding: 0;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background: linear-gradient(rgba(10,10,10,0.85), rgba(10,10,10,0.85)),
              url('https://c8.alamy.com/comp/2PHY53J/medical-technology-concept-the-doctor-presses-virtual-2PHY53J.jpg')
              no-repeat center center fixed;
  background-size: cover;
  color: #e0f7fa;
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  flex-direction: column;
  text-align: center;
  padding: 40px 20px;
}

h1 {
  font-size: 2.5em;
  color: #1de9b6;
  text-shadow: 1px 1px 8px rgba(0,0,0,0.9);
  margin-bottom: 30px;
}

form {
  background: rgba(255, 255, 255, 0.05);
  padding: 30px;
  border-radius: 12px;
  box-shadow: 0 0 15px rgba(0, 255, 213, 0.1);
  width: 90%;
  max-width: 500px;
}

label {
  display: block;
  text-align: left;
  margin-bottom: 6px;
  font-weight: bold;
  color: #b2ebf2;
}

input[type="text"],
input[type="email"],
input[type="password"] {
  width: 100%;
  padding: 10px;
  border-radius: 5px;
  border: none;
  margin-bottom: 20px;
  background: rgba(255, 255, 255, 0.08);
  color: #e0f7fa;
  font-size: 1em;
}

input::placeholder {
  color: #a7ffeb;
}

button {
  width: 100%;
  padding: 12px 0;
  font-size: 1em;
  font-weight: bold;
  background: linear-gradient(135deg, #1de9b6, #00bfa5);
  color: #000;
  border: none;
  border-radius: 30px;
  cursor: pointer;
  box-shadow: 0 0 10px rgba(0, 255, 213, 0.4);
  transition: 0.3s ease all;
}

button:hover {
  transform: scale(1.05);
  box-shadow: 0 0 20px rgba(0, 255, 213, 0.6);
}

a {
  margin-top: 20px;
  display: inline-block;
  color: #80deea;
  font-weight: bold;
  text-decoration: none;
  padding: 10px 18px;
  background: linear-gradient(135deg, #1de9b6, #00bfa5);
  color: #000;
  border-radius: 25px;
  transition: all 0.3s ease;
  box-shadow: 0 0 10px rgba(0, 255, 213, 0.4);
}

a:hover {
  transform: scale(1.05);
  box-shadow: 0 0 20px rgba(0, 255, 213, 0.6);
}

@media (max-width: 500px) {
  form {
    padding: 20px;
  }
  h1 {
    font-size: 2em;
  }
}








</style>

<body>

<center>
<h1>Add User</h1>
<form action="i_addUser.jsp" method="post">

<label>User Name:</label>
<input type="text" name="usname" placeholder="Enter Name" required="required">
<br><br>

<label>Contact:</label>
<input type="text" name="uscontact" placeholder="Enter Contact" required="required">
<br><br>

<label>Address:</label>
<input type="text" name="usaddress" placeholder="Enter Address" required="required">
<br><br>
<label>Email:</label>
<input type="email" name="usemail" placeholder="Enter Email" required="required">
<br><br>
<label>Password:</label>
<input type="password" name="uspassword" placeholder="Enter password" required="required">
<br><br>

<button type="submit">Add</button>

</form>
<br><br>

<a href="/HealthKart/index.html">Back to Dashboard</a>
</center>






<%
Connection con = null;
try {
	con = DbConnection.connect();
int usid = 0;
String usname = request.getParameter("usname");
String uscontact = request.getParameter("uscontact");
String usaddress = request.getParameter("usaddress");
String usemail = request.getParameter("usemail");
String uspassword = request.getParameter("uspassword");


	PreparedStatement pstsm8 = con.prepareStatement("Insert into user values(?,?,?,?,?,?)");
	pstsm8.setInt(1,usid);
	pstsm8.setString(2, usname);
	pstsm8.setString(3, uscontact);
	pstsm8.setString(4, usaddress);
	pstsm8.setString(5, usemail);
	pstsm8.setString(6, uspassword);
	
	int i = pstsm8.executeUpdate();
	if(i>0){
		
		response.sendRedirect("g_viewUser.jsp");
	}	 
} 
catch (SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
} 

%>
</body>
</html>