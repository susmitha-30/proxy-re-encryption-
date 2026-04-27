<%@page import="javax.crypto.spec.SecretKeySpec"%>
<%@page import="java.security.KeyPair"%>
<%@page import="action.RSAEncryptio"%>
<%@page import="java.security.PublicKey"%>
<%@page import="action.decryption"%>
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
   String filename = request.getQueryString();
   Statement st1 = null;
   String owner = session.getAttribute("owner").toString();

String skey3 = null;
String skey1 = null;
String skey2 = null;
String p1 = null;
String p2 = null;
String p3 = null;
String data = null;

    try {
            
      
        Connection con = Dbconnection.getConnection();
        String q = "select * from enc where owner='"+owner+"' and filename='"+filename+"'";
        Statement st = con.createStatement();
        ResultSet rs1 = st.executeQuery(q);
        
        
        
        
        
        if(rs1.next())
        {
           
            skey1 = rs1.getString("skey");
             skey2 = rs1.getString("skey1");

             p1 = rs1.getString("f1");
             p2 = rs1.getString("f2");

             data = rs1.getString("data");

             System.out.println("Database values:");
             System.out.println("skey1 (AES): " + skey1);
             System.out.println("skey2 (DES): " + skey2);
             System.out.println("p1 (AES encrypted): " + p1);
             System.out.println("p2 (DES encrypted): " + p2);
             System.out.println("data (original): " + data);
            
            
            
         
            
            String first = new decryption().decrypt(p1, skey1);
            if (first == null) {
                System.out.println("AES decryption failed for p1: " + p1 + " with key: " + skey1);
                first = "";
            }

            String des = "";
            try {
                des = new DESEncryption().dec(p2, skey2);
                if (des == null) {
                    System.out.println("DES decryption returned null for p2: " + p2 + " with key: " + skey2);
                    des = "";
                }
            } catch (Exception e) {
                System.out.println("DES decryption exception: " + e.getMessage());
                e.printStackTrace();
                des = "";
            }

            System.out.println("dec11111"+first);
            System.out.println("dec22222"+des);

          // Get third part as plain text (same splitting logic as in split.jsp)
            int datalen = data.length();
            int len = datalen / 3;
            int s1 = len + len;
            String third = (s1 < datalen) ? data.substring(s1, datalen) : "";

            System.out.println("Original data: " + data + " (length: " + datalen + ")");
            System.out.println("len: " + len + ", s1: " + s1);
            System.out.println("third: " + third);

            String fina = first + des + third;

            System.out.println("Finalllllllll"+first);
            System.out.println("third"+third);




            /* RSA Decryption Starts*/

           
            String p = data;

            //String p = first;
            
            
            
            /* END */
            
            
            
            
            
            
            
         //   System.out.println("dec33333"+dec);
            
             response.setHeader("Content-Disposition", "attachment;filename=\"" + filename + "\"");
            
           
            out.write(p);
            
              
       
            
               
          //response.sendRedirect("download.jsp");
            }
            else 
            {
                response.sendRedirect("download.jsp?dmsg=kerys are not matched");
            }
            
            
        
    } catch (Exception ex) {
        ex.printStackTrace();
    }

%>