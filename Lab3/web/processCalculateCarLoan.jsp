<%-- 
    Document   : processCalculateCarLoan
    Created on : 14 Apr 2026, 2:33:15 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Car Loan Result</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center mb-4">Car Loan Calculation Result</h2>

    <div class="card shadow mx-auto" style="max-width: 500px;">
        <div class="card-body">

            <%
                // Retrieve correct parameters
                double loanAmount = Double.parseDouble(request.getParameter("amount"));
                int period = Integer.parseInt(request.getParameter("period"));

                double interestRate = 0.045;
                double totalInterest = loanAmount * interestRate * period;
                double totalLoan = loanAmount + totalInterest;
            %>

            <h5 class="text-primary mb-3">Details of Car Loan:</h5>

            <ul class="list-group mb-3">
                <li class="list-group-item">
                    <strong>Loan Amount:</strong> RM <%= String.format("%.2f", loanAmount) %>
                </li>
                <li class="list-group-item">
                    <strong>Period:</strong> <%= period %> years
                </li>
                <li class="list-group-item">
                    <strong>Interest Rate:</strong> 4.5% per year
                </li>
            </ul>

            <div class="alert alert-success">
                <strong>Total Loan (+ interest):</strong><br>
                RM <%= String.format("%.2f", totalLoan) %>
            </div>

        </div>
    </div>

    <div class="text-center mt-4">
        <a href="calculateCarLoan.html" class="btn btn-primary">Back</a>
    </div>

    <footer class="text-center mt-4">
        &copy; 2026 - Syaffiq
    </footer>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>