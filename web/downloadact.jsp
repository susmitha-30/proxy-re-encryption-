<%@page import="java.sql.*"%>
<%@page import="action.Dbconnection"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proxy Re Encryption - Key Verification</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="icon" href="img/favicon.ico">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #343a40; }
        .card { border: none; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
    <%
    if(request.getParameter("msg")!=null){%>
        <script>alert('Login Successfully..!')</script>
    <%}
    if(request.getParameter("m1")!=null){%>
        <script>alert('Login Failed..!')</script>
    <%}
    %>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">🔐 Proxy Re-Encryption</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="user.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="vf.jsp">View Files</a></li>
                    <li class="nav-item"><a class="nav-link active" href="download.jsp">Verify</a></li>
                    <li class="nav-item"><a class="nav-link" href="dload.jsp">Download</a></li>
                    <li class="nav-item"><a class="nav-link" href="user.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4">
                    <h2 class="text-center mb-4">Part-1 Key Verification System</h2>
                    <%
                        String filename = request.getQueryString();
                        String dkey = request.getParameter("dkey");
                        String owner = request.getParameter("owner");
                        session.setAttribute("filename", filename);
                        session.setAttribute("owner", owner);
                    %>
                    <form action="verify1.jsp" method="post">
                        <div class="mb-3">
                            <label for="filename" class="form-label">File Name</label>
                            <input type="text" class="form-control" id="filename" name="filename" value="<%=filename%>" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="okey" class="form-label">Owner Key</label>
                            <input type="text" class="form-control" id="okey" name="okey" required>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-primary">Verify</button>
                        </div>
                    </form>
                </div>
            </div>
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