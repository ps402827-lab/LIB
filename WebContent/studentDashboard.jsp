<% 
Integer StudentId = (Integer) session.getAttribute("studentId);")
if (studentId == null) {
    response.sendRedirect("index.jsp");
    }
 %>
 
 <h2>Welcome Student</h2>
 
 <ul>
       <li><a href="viewAttendenceStudent.jsp">View Attendence</a></li>
       <li><a href="downLoadReport.jsp">Download Report</a></li>
       </ul>
       
       <a href="logout.jsp">Logout</a>"
       