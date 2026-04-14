<%-- 
    Document   : memberRegister
    Created on : 14 Apr 2026, 12:19:29 pm
    Author     : MOHD AZAMUDDIN BIN MAT YAMAN (S75915)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Member Registration</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    
    <h1 class="text-center mb-4">Passing Data from Main JSP Page</h1>

    <div class="card shadow">
        <div class="card-body">

            <form id="memberFrm" action="memberProcessing.jsp" method="post"
                  onsubmit="return checkICNo()">

                <fieldset>
                    <legend class="mb-3">Member Registration</legend>

                    <!-- IC No -->
                    <div class="mb-3">
                        <label for="icno" class="form-label">IC No</label>
                        <input type="text" class="form-control" id="icno" name="my_icno"
                               placeholder="E.g. 930123034567">
                    </div>

                    <!-- Name -->
                    <div class="mb-3">
                        <label for="name" class="form-label">Name</label>
                        <input type="text" class="form-control" id="name" name="my_name"
                               placeholder="Key-in your name">
                    </div>

                    <!-- Buttons -->
                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary">Submit</button>
                        <button type="reset" class="btn btn-secondary">Cancel</button>
                    </div>

                </fieldset>
            </form>

        </div>
    </div>

    <footer class="text-center mt-4">
        &copy; 2026 - Syaffiq
    </footer>

</div>

<!-- Bootstrap JS (optional) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>