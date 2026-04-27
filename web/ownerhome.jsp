<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proxy Re Encryption - Owner Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="icon" href="img/favicon.ico">
    <style>
        body { background-color: #f8f9fa; }
        .navbar { background-color: #343a40; }
        .card { border: none; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        .hero { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 50px 0; }
    </style>
</head>
<body>
    <%
    if(request.getParameter("msg")!=null){%>
        <script>alert('Login Successfully..!')</script>
    <%}
    if(request.getParameter("m2")!=null){%>
        <script>alert('Key sent successfully..!')</script>
    <%}
    %>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">Security Analysis and Performance Evaluation</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" href="ownerhome.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="fileupload.jsp">File Upload</a></li>
                    <li class="nav-item"><a class="nav-link" href="ownerviewfiles.jsp">View Files</a></li>
                    <li class="nav-item"><a class="nav-link" href="viewencfiles.jsp">Re-Encrypt Data</a></li>
                    <li class="nav-item"><a class="nav-link" href="vuserreq.jsp">View Request</a></li>
                    <li class="nav-item"><a class="nav-link" href="odown.jsp">Download</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="hero text-center">
        <div class="container">
            <h1>Proxy Re Encryption</h1>
            <p>Recent news reveal a powerful attacker which breaks data confidentiality by acquiring cryptographic keys, by means of coercion or back doors in cryptographic software. Once the encryption key is exposed, the only viable measure to preserve data confidentiality is to limit the attacker's access to the ciphertext.</p>
            <img src="https://images.unsplash.com/photo-1639762681485-074b7f938ba0?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" alt="Blockchain Security" class="img-fluid mt-3" style="max-width: 200px;">
        </div>
    </section>

    <div class="container my-5">
        <div class="row">
            <div class="col-md-8">
                <div class="card p-4">
                    <h2>About This Project</h2>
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