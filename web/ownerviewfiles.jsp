<%@page import="java.sql.*"%>
<%@page import="action.Dbconnection"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proxy Re Encryption - Owner View Files</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="icon" href="img/favicon.ico">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #343a40; }
        .card { border: none; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">Security Analysis and Performance Evaluation</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="ownerhome.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="fileupload.jsp">File Upload</a></li>
                    <li class="nav-item"><a class="nav-link active" href="ownerviewfiles.jsp">View Files</a></li>
                    <li class="nav-item"><a class="nav-link" href="viewencfiles.jsp">Re-Encrypt Data</a></li>
                    <li class="nav-item"><a class="nav-link" href="vuserreq.jsp">View Request</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <div class="card p-4">
            <h2 class="text-center mb-4">View Uploaded Files</h2>
            <%
                HttpSession ses = request.getSession(true);
                String user = ses.getAttribute("user").toString();

                try{
                    Connection con=Dbconnection.getConnection();
                    PreparedStatement pst=con.prepareStatement("select * from file where owner='"+user+"'");
                    ResultSet rs=pst.executeQuery();
            %>
            <div class="table-responsive">
                <table class="table table-striped table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>File Name</th>
                            <th>File Content</th>
                            <th>Date</th>
                            <th>Owner</th>
                            <th>Blockchain Key</th>
                            <th>Encrypt</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            while(rs.next()){
                        %>
                        <tr>
                            <td><%=rs.getString(1)%></td>
                            <td><%=rs.getString(3)%></td>
                            <td><%=rs.getString(5)%></td>
                            <td><%=rs.getString(4)%></td>
                            <td><%=rs.getString(6)%></td>
                            <td><%=rs.getString(10)%></td>
                            <td><a href="split.jsp?fname=<%=rs.getString(3)%>&data=<%=rs.getString("data")%>&owner=<%=rs.getString("owner")%>" class="btn btn-primary btn-sm">Encrypt</a></td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
            <%
                } catch(Exception e) {
                    System.out.println(e);
                }
            %>
        </div>
        <div class="row mt-5">
            <div class="col-md-8">
                <div class="card p-4">
                    <h2>About This</h2>
                    <p>THE world recently witnessed a massive surveillance program aimed at breaking users' privacy. Perpetrators were not hindered by the various security measures deployed within the targeted services.</p>
                    <p>Although these services relied on encryption mechanisms to guarantee data confidentiality, the necessary keying material was acquired by means of back doors, bribe, or coercion.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4">
                    <h2>Know More..!</h2>
                    <img src="https://images.unsplash.com/photo-1544197150-b99a580bb7a8?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" alt="Cloud Computing" class="img-fluid mb-3">
                    <p>The encryption key is exposed and only the viable means to guarantee confidentiality is to limit the adversary access to the ciphertext.</p>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-3">
      
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>