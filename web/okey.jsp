
<%@page import="action.Mail"%>
<%@page import="java.security.PrivateKey"%>
<%@page import="java.security.PublicKey"%>
<%@page import="java.security.KeyPair"%>

<%@page import="action.RSAEncryptio"%>
<%@page import="action.DESDecryption"%>
<%@page import="java.io.FileOutputStream"%>
<%@page import="java.io.FileInputStream"%>
<%@page import="action.RSADecryption"%>
<%@page import="action.JavaDESEncryption"%>
<%@page import="revocation.RSAEncryption"%>
<%@page import="action.DESEncryption"%>
<%@page import="javax.crypto.SecretKey"%>
<%@page import="javax.crypto.KeyGenerator"%>
<%@page import="com.sun.org.apache.xerces.internal.impl.dv.util.Base64"%>
<%@page import="action.encryption"%>
<%@page import="java.sql.*"%>
<%@page import="action.Dbconnection"%>
<%@ page session="true" %>
<%@page import="java.sql.Blob"%>

<%
    String email = request.getParameter("email");    
    
    String fname = request.getParameter("fname");
    String owner = request.getParameter("owner");
    
    String parta = null;  String partb = null; String partc = null;
  
   String key = null;
    try{

    Connection con=Dbconnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("select * from enc where filename= '"+fname+"' and owner = '"+owner+"' ");
    if(rs.next())
    {
        key= rs.getString("skey");

        // Get blockchain from file table
        PreparedStatement psFile = con.prepareStatement("select blockchain from file where filename=? and owner=?");
        psFile.setString(1, fname);
        psFile.setString(2, owner);
        ResultSet rsFile = psFile.executeQuery();
        String blockchain = null;
        if (rsFile.next()) {
            blockchain = rsFile.getString("blockchain");
        }

     PreparedStatement ps=con.prepareStatement("update request set key1 = '"+key+"', key3 = '"+blockchain+"', status='yes' where filename = '"+fname+"' and owner = '"+owner+"' and email = '"+email+"'");
     ps.executeUpdate();

     Mail m = new Mail();
          String msg ="File Name:"+fname+"\ndecryption owner key :"+key+"\nblockchain hash :"+blockchain;
          m.secretMail(msg,fname,email);
     
     response.sendRedirect("ownerhome.jsp?m2=Verified"); 
    }
    
       
       
    }
    catch(Exception e)
    {
        System.out.println("Error in emplogact"+e.getMessage());
    }
%>