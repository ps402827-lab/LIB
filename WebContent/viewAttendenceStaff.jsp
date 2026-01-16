<%@ page import="java.sql.*,com..portal.dao.DBConnection"%>

<h2>Attendence Report<h2>

<table border="1">
<tr>
<th>Student Id</th>
<th>Date</th>
<th>Status</th>
</tr>
<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM attendencemst ");

while (rs.next()) {
 %>
</tr>
<td><%= rs.getInt("student_id") %></td> 
<td><%= rs.getDate("att_date")%></td>
<td><%= rs.getString("status") %></td>
</tr>
 <% } %>
</table>
