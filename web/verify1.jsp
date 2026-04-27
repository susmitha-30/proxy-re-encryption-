<%@page import="java.util.Scanner"%>
<%@page import="java.io.File"%>
<%@page import="action.Dbconnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    Connection con = null;
    Statement st = null;
    ResultSet rs = null;
     ResultSet rs1 = null;
    String filename = request.getParameter("filename");
   Statement st1 = null;
   
   HttpSession ses=request.getSession(true);
            String email=ses.getAttribute("email").toString();
  //String polatt1 = "D:/keypolicy_attri.txt";
    String okey = request.getParameter("okey");
    try {
            
      
        con = Dbconnection.getConnection();
        st = con.createStatement();
         st1 = con.createStatement();
        rs = st.executeQuery("select * from request where filename='" + filename + "' and key1 = '"+okey+"' and email = '"+email+"'");
           
  
       
        
        if (rs.next()) {
            
            String owner = rs.getString("owner");
          
            
               
               response.sendRedirect("download2act.jsp?" + filename + " ");
            }
            else 
            {
                response.sendRedirect("download.jsp?m1=key is not matched");
            }
            
            
        
    } catch (Exception ex) {
        ex.printStackTrace();
    }

%>