<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css">
</head>
<body>
    <div >
        <h3 >Login</h3>
        <form action="${pageContext.request.contextPath}/login" method="post">
    <div class="form-group">
        <label for="cin">CIN</label>
        <input type="text" id="cin" name="cin" class="form-control" required>
    </div>
    <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" class="form-control" required>
    </div>
    <button type="submit" class="btn btn-primary">Login</button>
</form>

        
        <!-- Register link added under the login form -->
        <div >
            <p>Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Register here</a></p>
        </div>
    </div>
</body>
</html>
