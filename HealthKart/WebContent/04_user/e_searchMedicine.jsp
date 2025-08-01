<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    <%@ page import="java.sql.*" %>
    <%@ page import="com.healthkart.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>

<style>
/* search-medicine.css - Premium Dark Theme */

body {
  margin: 0;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background: linear-gradient(rgba(10,10,10,0.85), rgba(10,10,10,0.85)),
              url('https://c8.alamy.com/comp/2PHY53J/medical-technology-concept-the-doctor-presses-virtual-2PHY53J.jpg')
              no-repeat center center fixed;
  background-size: cover;
  color: #e0f7fa;
  min-height: 100vh;
  padding: 40px 20px;
  text-align: center;
}

h1 {
  font-size: 2.5em;
  color: #1de9b6;
  text-shadow: 1px 1px 8px rgba(0, 0, 0, 0.9);
  margin-bottom: 30px;
}

input[type="text"] {
  padding: 10px;
  border-radius: 20px;
  border: none;
  width: 250px;
  font-size: 1em;
  margin-right: 10px;
}

button {
  padding: 10px 20px;
  border-radius: 30px;
  font-size: 1em;
  background: linear-gradient(135deg, #1de9b6, #00bfa5);
  border: none;
  color: #000;
  font-weight: bold;
  cursor: pointer;
  box-shadow: 0 0 10px rgba(0, 255, 213, 0.4);
  transition: 0.3s ease all;
}

button:hover {
  transform: scale(1.05);
  box-shadow: 0 0 20px rgba(0, 255, 213, 0.6);
}

table {
  margin: 30px auto;
  border-collapse: collapse;
  width: 90%;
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

@media (max-width: 768px) {
  table {
    font-size: 0.9em;
  }

  input[type="text"] {
    width: 80%;
    margin-bottom: 10px;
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




<center>
<h1>Search Medicines</h1>
<br>
<form action="e_searchMedicine.jsp" method="get">
    <input type="text" name="meid" placeholder="Enter Medicine ID to find">
    <button type="submit">Search</button>
</form>
</center>

<%
    Connection con = null;
    con = DbConnection.connect();
    String meid = request.getParameter("meid");
    PreparedStatement pst;
    ResultSet rs;

    if (meid != null && !meid.trim().isEmpty()) {
        int medId = Integer.parseInt(meid);
        pst = con.prepareStatement("select * from medicines where meid = ?");
        pst.setInt(1, medId);
    } else {
        pst = con.prepareStatement("select * from medicines");
    }

    rs = pst.executeQuery();
%>

<center>
    <br>
    <table border="1" cellpadding="5" >
        <tr>
            <th>Medicine ID</th>
            <th>Pharmacy ID</th>
            <th>Medicine Name</th>
            <th>Quantity</th>
            <th>Update Date</th>
        </tr>
        <%
            while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("meid") %></td>
            <td><%= rs.getInt("phid") %></td>
            <td><%= rs.getString("mename") %></td>
            <td><%= rs.getString("mequantity") %></td>
            <td><%= rs.getString("meupdateDate") %></td>
        </tr>
        <%
            }
        %>
    </table>
    <br>
    <a href="/HealthKart/index.html"><button>Back to Dashboard</button></a>
</center>





</body>
</html>