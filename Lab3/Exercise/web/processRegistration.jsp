<%-- 
    Document   : processRegistration
    Created on : 14 Apr 2026, 3:25:41 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Details</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%@ include file="header.jsp" %>

<%
    String name = request.getParameter("name");
    String matric = request.getParameter("matric");
    String club = request.getParameter("club");
%>

<div class="container mt-5">
    <div class="card shadow p-4">

        <h3 class="text-center mb-4">Registration Details</h3>

        <table class="table table-bordered">
            <tr>
                <th>Name</th>
                <td><%= (name != null ? name : "N/A") %></td>
            </tr>
            <tr>
                <th>Matric No</th>
                <td><%= (matric != null ? matric : "N/A") %></td>
            </tr>
            <tr>
                <th>Club</th>
                <td><%= (club != null ? club : "N/A") %></td>
            </tr>
        </table>

        <div class="text-center mt-3">
            <a href="registerClub.jsp" class="btn btn-secondary">Back</a>
        </div>

        <div style="background-color: lightgray; text-align:center;">
                <p>©2026 Faculty of Computer Science and Mathematics, UMT</p>
        </div>

</body>
</html>