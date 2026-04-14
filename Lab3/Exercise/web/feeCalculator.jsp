<%-- 
    Document   : feeCalculator
    Created on : 14 Apr 2026, 3:27:11 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fee Calculator</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%@ include file="header.jsp" %>

<div class="container mt-5">
    <div class="card shadow p-4">

        <h3 class="text-center mb-4">Fee Calculator</h3>

        <form method="post">

            <div class="mb-3">
                <label class="form-label">Activities Joined [RM10/each]</label>
                <input type="number" name="activity" class="form-control" required>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-primary">Calculate</button>
                <button type="reset" class="btn btn-secondary">Reset</button>
            </div>

        </form>

        <%
            if(request.getParameter("activity") != null){
                int act = Integer.parseInt(request.getParameter("activity"));
                double total = act * 10.0;
        %>

        <!-- Result Display -->
        <div class="alert alert-success text-center mt-4">
            <b>Total Fee: RM <%= String.format("%.2f", total) %></b>
        </div>

        <%
            }
        %>

        <div style="background-color: lightgray; text-align:center;">
                <p>©2026 Faculty of Computer Science and Mathematics, UMT</p>
        </div>

</body>
</html>