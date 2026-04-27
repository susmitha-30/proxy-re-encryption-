<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proxy Re Encryption - Server Login</title>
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
        <script>alert('Registration Successfully..!')</script>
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
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="owner.jsp">Owner</a></li>
                    <li class="nav-item"><a class="nav-link" href="cloud.jsp">Cloud</a></li>
                    <li class="nav-item"><a class="nav-link" href="user.jsp">User</a></li>
                    <li class="nav-item"><a class="nav-link active" href="judge.jsp">Server</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">About</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4">
                    <h2 class="text-center mb-4">Server Login</h2>
                    <form action="judgeact.jsp" method="post">
                        <div class="mb-3">
                            <label for="username" class="form-label">User Name</label>
                            <input type="text" class="form-control" id="username" name="username" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-primary">Login</button>
                        </div>
                    </form>
                    <p class="text-center mt-3">New User? <a href="ownerreg.jsp">Click Here</a> To Register</p>
                </div>
            </div>
        </div>
        <div class="row mt-5">
            <div class="col-md-8">
                <div class="card p-4">
                    <h2>About Login</h2>
                    <p>Server has to enter valid username and password. Server Home page will be displayed if login Successfully.</p>
                    <p>Error message will be displayed if login failed.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4">
                    <h2>Know More..!</h2>
                    <img src="https://images.unsplash.com/photo-1563013544-824ae1b704d3?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" alt="Secure Login" class="img-fluid mb-3">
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