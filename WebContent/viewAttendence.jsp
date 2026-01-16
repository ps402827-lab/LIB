<%@ page import="java.sql.*,com..portal.dao.DBConnection"%>

<%
Integer sid = (Integer) session.getAttribute("studentId");
if (sid == null) {
out.println("<h3>Session expired.Please login again.</h3>");
return;
}
%>

<h2>Attendence Report<h2>

<table border="1" cellspacing="0">
<tr style="background-color:#f2f2f2;">
<th>Student Id</th>
<th>Date</th>
<th>Status</th>
</tr>
<%
Connection con = DBConnection.getConnection();
PreparedStatement ps =
       Con.prepareStatement("SELECT * FROM attendencemst WHERE student_id=?");
       ps.setInt(1, Sid);
       
       ResultSet rs = ps.executeQuery();
       
       boolean found = false;
       
       while (rs.next()) {
       found = true;
       %>
       </tr>
       <td><%= rs.getInt("student_id") %></td> 
       <td><%= rs.getDate("att_date")%></td>
       <td><%= rs.getString("status) %></td>
       tr>
       <% }
       
       if (!found) {
       %>
       <tr>
       <td colspan="3" align="center">NO attendence record found</td>
       </tr>
       <% } %>
       
       </table>
