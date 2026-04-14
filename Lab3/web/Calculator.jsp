<%-- 
    Document   : Calculator
    Created on : 14 Apr 2026, 12:39:38 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Calculator</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-info-subtle">

<div class="container mt-5">

    <h2 class="text-center mb-4">Basic Calculator Program in JSP</h2>

    <div class="card shadow mx-auto" style="max-width: 500px;">
        <div class="card-body text-center">

            <%
                // Retrieve values and perform calculation
                String num1 = "0", num2 = "0";
                int result = 0;
                String op = "0";

                if (request.getParameter("op") != null) {
                    op = request.getParameter("op");
                    char opchar = op.charAt(0);

                    num1 = request.getParameter("operand1");
                    num2 = request.getParameter("operand2");

                    int n1 = Integer.parseInt(num1);
                    int n2 = Integer.parseInt(num2);

                    switch (opchar) {
                        case '0':
                            result = n1 + n2;
                            break;
                        case '1':
                            result = n1 - n2;
                            break;
                        case '2':
                            result = n1 * n2;
                            break;
                        case '3':
                            if (n2 != 0)
                                result = n1 / n2;
                            else
                                out.println("<div class='alert alert-danger'>Cannot divide by zero!</div>");
                            break;
                        case '4':
                            result = n1 % n2;
                            break;
                    }
                }
            %>

            <!-- Form -->
            <form method="get" name="f1">

                <div class="row g-2 mb-3">
                    <div class="col">
                        <input type="text" class="form-control text-center" 
                               name="operand1" value="<%= num1 %>">
                    </div>

                    <div class="col-3">
                        <select name="op" class="form-select text-center">
                            <option value="0" <%= op.equals("0") ? "selected" : "" %>>+</option>
                            <option value="1" <%= op.equals("1") ? "selected" : "" %>>-</option>
                            <option value="2" <%= op.equals("2") ? "selected" : "" %>>*</option>
                            <option value="3" <%= op.equals("3") ? "selected" : "" %>>/</option>
                            <option value="4" <%= op.equals("4") ? "selected" : "" %>>%</option>
                        </select>
                    </div>

                    <div class="col">
                        <input type="text" class="form-control text-center" 
                               name="operand2" value="<%= num2 %>">
                    </div>
                </div>

                <button type="submit" class="btn btn-primary w-100">
                    Calculate
                </button>

            </form>

            <!-- Result -->
            <div class="mt-4">
                <h4>Result:</h4>
                <div class="alert alert-success">
                    <%= result %>
                </div>
            </div>

        </div>
    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
