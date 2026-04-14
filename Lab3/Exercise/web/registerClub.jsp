<%-- 
    Document   : registerClub
    Created on : 14 Apr 2026, 3:24:12 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register Club</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%@ include file="header.jsp" %>

<div class="container mt-5">
    <div class="card shadow p-4">

        <h3 class="text-center mb-4">Register Club</h3>

        <form action="processRegistration.jsp" method="post">

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Matric No</label>
                <input type="text" name="matric" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Club</label>
                <select name="club" class="form-select">
                    <option>Football</option>
                    <option>Badminton</option>
                    <option>Chess</option>
                </select>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary">Register</button>
                <button type="reset" class="btn btn-secondary">Reset</button>
            </div>

        </form>

        <div style="background-color: lightgray; text-align:center;">
                <p>©2026 Faculty of Computer Science and Mathematics, UMT</p>
        </div>

</body>
</html>