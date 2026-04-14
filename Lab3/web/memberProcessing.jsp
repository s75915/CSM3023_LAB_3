<%-- 
    Document   : memberProcessing
    Created on : 14 Apr 2026, 12:25:14 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Member Details</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <h1 class="text-center mb-4">Registration Result</h1>

    <div class="card shadow">
        <div class="card-body">

            <fieldset>
                <legend class="mb-3">Member Details</legend>

                <% 
                    // Define variables
                    String myIC = request.getParameter("my_icno");
                    String myName = request.getParameter("my_name");
                %>

                <!-- Display output -->
                <div class="alert alert-success">
                    Thank you for registering in this event!
                </div>

                <p><strong>This is your details:</strong></p>

                <ul class="list-group">
                    <li class="list-group-item">
                        <strong>IC No:</strong> <%= myIC %>
                    </li>
                    <li class="list-group-item">
                        <strong>Name:</strong> <%= myName %>
                    </li>
                </ul>

            </fieldset>

        </div>
    </div>

    <div class="text-center mt-4">
        <a href="memberRegister.jsp" class="btn btn-primary">Back</a>
    </div>

    <footer class="text-center mt-4">
        &copy; 2026 - Syaffiq
    </footer>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
