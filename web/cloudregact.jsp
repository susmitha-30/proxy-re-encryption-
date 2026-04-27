<%@page import="java.sql.*"%>
<%@page import="action.Dbconnection"%>

<%

String username= request.getParameter("username");
String password= request.getParameter("password");
String cost= request.getParameter("cost");

try
{

Connection con=Dbconnection.getConnection();

PreparedStatement ps=con.prepareStatement("insert into cloud values(?,?,?)");
ps.setString(1,username);
ps.setString(2,password);
ps.setString(3,cost);

ps.executeUpdate();


//out.print(Successfully Registered);

response.sendRedirect("cloud.jsp?msg=success");
    out.println("CLOUD REGISTERED SUCCESSFULLY");
}
catch(Exception e1)
{
out.println(e1.getMessage());
}


%>
</body>
</html>