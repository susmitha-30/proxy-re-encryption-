<%@page import="java.sql.*"%>
<%@page import="action.Dbconnection"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proxy Re Encryption - Cloud Download</title>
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
                    <li class="nav-item"><a class="nav-link" href="cloudhome.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="cloudviewfiles.jsp">View Files</a></li>
                    <li class="nav-item"><a class="nav-link" href="cvuserreq.jsp">View Request</a></li>
                    <li class="nav-item"><a class="nav-link active" href="cdown.jsp">Download</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <div class="card p-4">
            <h2 class="text-center mb-4">Download Encrypted Files</h2>
            <%
                HttpSession ses = request.getSession(true);
                String user = ses.getAttribute("clouduser").toString();

                try {
                    Connection con = Dbconnection.getConnection();
                    PreparedStatement pst = con.prepareStatement("select * from enc where cloud=?");
                    pst.setString(1, user);
                    ResultSet rs = pst.executeQuery();
            %>
            <div class="table-responsive">
                <table class="table table-striped table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>File Name</th>
                            <th>File Content</th>
                            <th>Key</th>
                            <th>Download</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            while (rs.next()) {
                        %>
                        <tr>
                            <td><%=rs.getString(1)%></td>
                            <td><%=rs.getString("f2")%></td>
                            <td><%=rs.getString("skey1")%></td>
                            <td><a href="cdown2.jsp?fname=<%=rs.getString(1)%>" class="btn btn-primary btn-sm">Download</a></td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
            <%
                } catch (Exception e) {
                    System.out.println(e);
                }
            %>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-3">
      
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>