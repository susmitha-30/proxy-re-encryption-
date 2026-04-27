<%@page import="java.sql.*"%>
<%@page import="action.Dbconnection"%>
<%@ page session="true" %>
<%
    String username = request.getParameter("username");
    System.out.println(username);
    String password = request.getParameter("password");
    System.out.println(password);
    try{
       
        String user=null;
       
        Connection con=Dbconnection.getConnection();
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("select * from cloud where username='"+username+"' and password='"+password+"'");
       if(rs.next())
        {
          session.setAttribute("clouduser", username);
   response.sendRedirect("cloudhome.jsp?msg=Login Success...!");
        }
       else 
        {
            response.sendRedirect("cloud.jsp?m1=LoginFail");
        }
	}
    catch(Exception e)
    {
        System.out.println("Error in emplogact"+e.getMessage());
    }
%>