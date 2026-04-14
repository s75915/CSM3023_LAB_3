<%-- 
    Document   : ArrayList
    Created on : 14 Apr 2026, 2:37:51 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Use Java ArrayList</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h1 class="text-center mb-4">Use JSP Page Directive</h1>

    <div class="card shadow mx-auto" style="max-width: 600px;">
        <div class="card-body">

            <%
                // Create ArrayList
                ArrayList<String> studentList = new ArrayList<String>();

                // Add student names
                studentList.add("Mohamad Azam");
                studentList.add("Peter Chong");
                studentList.add("Rahimah Mansor");
                studentList.add("Sri Devi");
                studentList.add("Ng Hue Ween");
                studentList.add("S. Nagarajan");
            %>

            <!-- Total Records -->
            <div class="alert alert-info">
                The number of records in ArrayList is 
                <strong><%= studentList.size() %></strong>
            </div>

            <!-- Student List -->
            <ul class="list-group">
                <%
                    for (int i = 0; i < studentList.size(); i++) {
                %>
                    <li class="list-group-item">
                        Record <%= (i + 1) %> : <%= studentList.get(i) %>
                    </li>
                <%
                    }
                %>
            </ul>

        </div>
    </div>

    <footer class="text-center mt-4">
        &copy; 2026 - Syafiq
    </footer>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>