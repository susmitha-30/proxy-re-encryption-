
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
    String email = request.getParameter("owner");    
    String data = request.getParameter("data");
    String fname = request.getParameter("fname");
    
    String parta = null;  String partb = null; String partc = null;
    
    int size = data.length();
    System.out.println("sizeeeee"+size);
    String blobb = null;
    int a = 0; int b = 0; int c = 0; int d = 0;
   
    try{
   
    
   
  

    /* FIRST KEY GENERATION*/
                                KeyGenerator keyGen = KeyGenerator.getInstance("AES");
                                keyGen.init(128);
                                SecretKey secretKey = keyGen.generateKey();
                                System.out.println("secret key:" + secretKey);                            
                                byte[] be = secretKey.getEncoded();
                                String skey = Base64.encode(be);
                               
                                System.out.println("First KEY--------"+skey);
                               
                               /* END */
                               
                               
                               
                               /* SECOND KEY GENERATION*/
                               
                                KeyGenerator keyGen1 = KeyGenerator.getInstance("AES");
                                keyGen1.init(128);
                                SecretKey secretKey1 = keyGen1.generateKey();
                                byte[] be1 = secretKey1.getEncoded();
                                String skey1 = Base64.encode(be1);
                                System.out.println("SECOND KEY---------"+skey1);
                          
                               
                               /* END */
                                
                            
                               /* THIRD KEY GENERATION*/
                               
                               KeyGenerator keyGen2 = KeyGenerator.getInstance("AES");
                               keyGen2.init(128);
                               SecretKey secretKey2 = keyGen2.generateKey();
                               byte[] be2 = secretKey2.getEncoded();
                               String skey2 = Base64.encode(be2);
                               System.out.println("THIRD KEY----------"+skey2);
                               
                               
                               /* END */
                             
   /*  eNcryption */ 
                               
    String first = new encryption().encrypt(data, secretKey1);    
  
      
    Connection con=Dbconnection.getConnection();
    PreparedStatement ps=con.prepareStatement("update enc set f2= '"+first+"', skey1= '"+skey+"' where filename = '"+fname+"' and owner = '"+email+"'");
    ps.executeUpdate();

    
    System.out.println("Query----------"+ps);
    
   
    /*  end */
                            
   
    
   
response.sendRedirect("viewencfiles.jsp?m1=success");
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
       
    }
    catch(Exception e)
    {
        System.out.println("Error in emplogact"+e.getMessage());
    }
%>