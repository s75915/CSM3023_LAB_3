<%-- 
    Document   : populateArray
    Created on : 14 Apr 2026, 2:25:05 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Populate Array</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow p-4">

        <h3 class="text-center mb-4">
            Read Java array and populate it into HTML table
        </h3>

        <%
            // Create 2D array: [row][column]
            int[][] sales = {
                {2500, 2100, 2200},  // Salesman 1
                {2000, 1900, 2400},  // Salesman 2
                {1800, 2200, 2450}   // Salesman 3
            };

            String[] names = {"Salesman 1", "Salesman 2", "Salesman 3"};
        %>

        <table class="table table-bordered table-striped text-center">
            <thead class="table-warning">
                <tr>
                    <th>Salesman</th>
                    <th>Jan</th>
                    <th>Feb</th>
                    <th>Mar</th>
                </tr>
            </thead>

            <tbody>
                <%
                    for(int i = 0; i < sales.length; i++){
                %>
                <tr>
                    <td><%= names[i] %></td>
                    <td><%= sales[i][0] %></td>
                    <td><%= sales[i][1] %></td>
                    <td><%= sales[i][2] %></td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>

    <footer style="text-align:left; margin-top:20px;">
        &copy; 2026 - Syafiq
    </footer>

</body>
</html>