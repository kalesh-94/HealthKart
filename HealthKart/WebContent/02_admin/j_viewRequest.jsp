<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
          <%@ page import="java.sql.*" %>
    <%@ page import="com.healthkart.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Requests</title>
</head>
<style>
/* view-request.css - Premium Dark Theme for View Requests Page */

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
  text-decoration: none;
}

button {
  padding: 10px 18px;
  font-size: 1em;
  font-weight: bold;
  background: linear-gradient(135deg, #1de9b6, #00bfa5);
  color: #000;
  border: none;
  border-radius: 30px;
  cursor: pointer;
  margin: 10px 0;
  box-shadow: 0 0 10px rgba(0, 255, 213, 0.4);
  transition: all 0.3s ease;
}

button:hover {
  transform: scale(1.05);
  box-shadow: 0 0 20px rgba(0, 255, 213, 0.6);
}

table {
  width: 95%;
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

select {
  padding: 8px 12px;
  border-radius: 20px;
  border: none;
  font-size: 1em;
  background: rgba(255, 255, 255, 0.1);
  color: #e0f7fa;
  outline: none;
  cursor: pointer;
}

select option {
  background: #1c1c1c;
  color: #e0f7fa;
}

@media (max-width: 768px) {
  table {
    font-size: 0.9em;
  }

  table th, table td {
    padding: 10px;
  }

  button {
    width: 90%;
  }

  h1 {
    font-size: 2em;
  }
}



</style>


<body>

<%

Connection con = DbConnection.connect();


PreparedStatement pstsm14 = con.prepareStatement("select * from requests ");
	
	ResultSet rs = pstsm14.executeQuery();
	
%>
<center>


<h1>View Requests</h1>
<br>


<br>
<a href="/HealthKart/index.html"><button>Back to Dashboard</button></a>
<br>
<br>
	<table border="1" cellpadding="2" height="5">
	
	<tr>
	<th>Request ID</th>
	<th>User ID</th>
	<th>Medicine Name</th>
	<th>Req Date</th>
	<th>Req Status</th>
	<th>Change Status</th>
	
	</tr>
	
	<% while(rs.next()){ %>

	<tr>
	<td><%= rs.getInt(1) %></td>
	<td><%= rs.getString(2) %></td>
	<td><%= rs.getString(3) %></td>
	<td><%= rs.getString(4) %></td>
	<td><%= rs.getString(5) %></td>
	 <td>
            <form action="/HealthKart/UpdateRequest" method="post">
                <input type="hidden" name="reid" value="<%= rs.getInt(1) %>">
                <select name="status">
                    <option value="Available">Available</option>
                    <option value="Not Available">Not Available</option>
                </select>
                <button type="submit">Update</button>
            </form>
        </td>
	</tr>
	
	<% } %>
	

</center>


</body>
</html>