<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proxy Re Encryption - File Upload</title>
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
        <script>alert('File Uploaded Successfully..!')</script>
    <%}
    if(request.getParameter("m1")!=null){%>
        <script>alert('Login Failed..!')</script>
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
                    <li class="nav-item"><a class="nav-link" href="ownerhome.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link active" href="fileupload.jsp">File Upload</a></li>
                    <li class="nav-item"><a class="nav-link" href="ownerviewfiles.jsp">View Files</a></li>
                    <li class="nav-item"><a class="nav-link" href="viewencfiles.jsp">View Split Data</a></li>
                    <li class="nav-item"><a class="nav-link" href="vuserreq.jsp">View Request</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4">
                    <h2 class="text-center mb-4">File Upload</h2>
                    <form name="f2" action="Upload" method="post" enctype="multipart/form-data">
                        <div class="mb-3">
                            <label for="fname" class="form-label">File Name</label>
                            <input type="text" class="form-control" id="fname" name="fname" required>
                        </div>
                        <div class="mb-3">
                            <label for="file" class="form-label">File Browse</label>
                            <input type="file" class="form-control" id="file" name="file" required>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-primary">Submit</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <div class="row mt-5">
            <div class="col-md-8">
                <div class="card p-4">
                    <h2>About This</h2>
                    <p>By the various security measures deployed within the targeted services. For instance, although these services relied on encryption mechanisms to guarantee data confidentiality</p>
                    <p>The necessary keying material was acquired by means of back doors, bribe, or coercion.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4">
                    <h2>Know More..!</h2>
                    <img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" alt="Data Upload" class="img-fluid mb-3">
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