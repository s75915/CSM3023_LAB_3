<%-- 
    Document   : memberDirectory
    Created on : 14 Apr 2026, 3:36:13 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Member Directory</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%@ include file="header.jsp" %>

<%
    ArrayList<String> members = new ArrayList<String>();

    members.add("Sri Yanti Binti Abdul Ghafar");
    members.add("Kamaruzzaman Bin Jaafar");
    members.add("Patrick Anak Lisson");
    members.add("Mei Ling Ahcong");
    members.add("Kumar A/l Muthu");
%>

<div class="container mt-5">
    <div class="card shadow p-4">

        <h3 class="text-center mb-4">Member Directory</h3>

        <table class="table table-bordered table-striped table-hover text-center">
            <thead class="table-dark">
                <tr>
                    <th>No</th>
                    <th>Name</th>
                </tr>
            </thead>

            <tbody>
                <%
                    for(int i = 0; i < members.size(); i++){
                %>
                <tr>
                    <td><%= (i+1) %></td>
                    <td><%= members.get(i) %></td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>

        <div style="background-color: lightgray; text-align:center;">
                <p>©2026 Faculty of Computer Science and Mathematics, UMT</p>
        </div>

</body>
</html>