<%@page import="java.sql.*"%>
<%@page import="action.Dbconnection"%>
<%@ page session="true" %>
<%
    String filename = request.getParameter("fname");
   
    S
    try{
       
        String user=null;
       
       
Connection con=Dbconnection.getConnection();

PreparedStatement ps=con.prepareStatement("insert into cmaliciuos values(?,?)");
ps.setString(1,filename);
ps.setString(2,"cloud");

ps.executeUpdate();

response.sendRedirect("cloudhome.jsp?m2=success");
	}
    catch(Exception e)
    {
        System.out.println("Error in emplogact"+e.getMessage());
    }
%>