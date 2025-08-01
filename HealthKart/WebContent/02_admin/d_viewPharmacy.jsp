<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    <%@ page import="java.sql.*" %>
    <%@ page import="com.healthkart.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<link rel="stylesheet" href="/css_files/viewpharmacies.css">
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Pharmacies</title>

</head>	



<style>
  /* Premium Black Theme - Cleaned and Enhanced */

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
    text-align: center;
    padding: 40px 20px;
  }

  h1 {
    font-size: 2.5em;
    color: #1de9b6;
    text-shadow: 1px 1px 8px rgba(0,0,0,0.9);
    margin-bottom: 30px;
  }

  a {
    color: #80deea;
    text-decoration: none;
    font-weight: bold;
    margin: 10px;
    display: inline-block;
    padding: 10px 18px;
    border-radius: 25px;
    background: linear-gradient(135deg, #1de9b6, #00bfa5);
    color: #000;
    transition: 0.3s ease all;
    box-shadow: 0 0 10px rgba(0, 255, 213, 0.4);
  }

  a:hover {
    color: #000;
    box-shadow: 0 0 20px rgba(0, 255, 213, 0.6);
    transform: scale(1.05);
  }

  table {
    width: 90%;
    margin: 30px auto;
    border-collapse: collapse;
    background: rgba(255, 255, 255, 0.05);
    box-shadow: 0 0 15px rgba(0, 255, 213, 0.1);
    border-radius: 10px;
    overflow: hidden;
  }

  table th, table td {
    padding: 12px 15px;
    border: 1px solid rgba(255, 255, 255, 0.1);
    color: #e0f7fa;
  }

  table th {
    background: rgba(0, 191, 165, 0.8);
    color: #000;
    font-weight: bold;
  }

  table td a {
    color: #ff5252;
    font-weight: bold;
    text-decoration: none;
  }

  table td a:hover {
    text-decoration: underline;
    color: #ff867f;
  }

  @media (max-width: 768px) {
    table {
      font-size: 0.9em;
    }

    table th, table td {
      padding: 10px;
    }

    a {
      padding: 8px 14px;
    }
  }
</style>






<body>
<%

Connection con = DbConnection.connect();


PreparedStatement pstsm4 = con.prepareStatement("select * from pharmacy");
	
	ResultSet rs = pstsm4.executeQuery();
	
%>
<center>


<h1>View Pharmacies</h1>
<br>
<a href="f_addPharmacy.jsp">Add Pharmacy</a>
<br>
<br>
<a href="/HealthKart/index.html">Back to Dashboard</a>
<br>
<br>
	<table border="1" cellpadding="2" height="5">
	
	<tr>
	<th>id</th>
	<th>Pharmacy Name</th>
	<th>Location</th>
	<th>Contact</th>
	<th>Emails</th>
	<th>Delete</th>
	
	</tr>
	
	<% while(rs.next()){ %>

	<tr>
	<td><%= rs.getInt(1) %></td>
	<td><%= rs.getString(2) %></td>
	<td><%= rs.getString(3) %></td>
	<td><%= rs.getString(4) %></td>
	<td><%= rs.getString(5) %></td>
	<td><a href="e_pharmacyDelete.jsp?phid=<%= rs.getInt(1)%>">Remove</a></td>
	</tr>
	
	<% } %>
	

</center>
</body>
</html>