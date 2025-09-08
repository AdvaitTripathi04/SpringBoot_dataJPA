<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Search Result</h1>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Account Details</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg rounded-4">
        <div class="card-header bg-primary text-white text-center fs-4">
            Account Information
        </div>
        <div class="card-body">
            <table class="table table-striped table-hover table-bordered align-middle text-center">
                <tbody>
                    <tr>
                        <th class="bg-light">Account Number</th>
                        <td>${data.accno}</td>
                    </tr>
                    <tr>
                        <th class="bg-light">Name</th>
                        <td>${data.accnm}</td>
                    </tr>
                    <tr>
                        <th class="bg-light">Type</th>
                        <td>${data.acctype}</td>
                    </tr>
                    <tr>
                        <th class="bg-light">Balance</th>
                        <td>${data.balance}</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Bootstrap JS (optional) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

</body>
</html>