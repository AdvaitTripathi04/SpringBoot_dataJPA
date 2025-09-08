<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Account Management</title>
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Optional: Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #a8edea, #fed6e3);
        }
        .navbar {
            background-color: #007bff !important;
        }
        .navbar a {
            color: white !important;
        }
        .form-container {
            background-color: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            margin-top: 2rem;
        }
    </style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="#"><i class="bi bi-bank2"></i> MyBank</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#bankMenu" aria-controls="bankMenu" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="bankMenu">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link" href="deposit">Deposit</a></li>
                <li class="nav-item"><a class="nav-link" href="withdraw">Withdraw</a></li>
                <li class="nav-item"><a class="nav-link" href="transfer">Transfer</a></li>
                <li class="nav-item"><a class="nav-link" href="search">Search</a></li>
                <li class="nav-item"><a class="nav-link" href="report">Report</a></li>
                <li class="nav-item"><a class="nav-link" href="close">Close Account</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Page Header -->
<div class="container text-center mt-4">
    <h2 class="text-primary fw-bold">Add New Bank Account</h2>
    <p class="text-secondary">Fill the form below to add a new account</p>
</div>

<!-- Form Section -->
<div class="container col-md-6">
    <div class="form-container">
        <form action="/addac" method="post">
            <div class="mb-3">
                <label for="accountNumber" class="form-label">Account Number</label>
                <input type="text" class="form-control" id="accno" name="accno" required>
            </div>
            <div class="mb-3">
                <label for="holderName" class="form-label">Account Holder Name</label>
                <input type="text" class="form-control" id="accnm" name="accnm" required>
            </div>
            <div class="mb-3">
                <label for="accountType" class="form-label">Account Type</label>
                <select class="form-select" id="acctype" name="acctype" required>
                    <option selected disabled value="">Choose...</option>
                    <option value="saving">Savings</option>
                    <option value="current">Current</option>
                    <option value="fixed ">Fixed Deposit</option>
                    <option value="ppf ">ppf</option>
                </select>
            </div>
            <div class="mb-3">
                <label for="balance" class="form-label">Initial Balance</label>
                <input type="number" class="form-control" id="balance" name="balance" min="0" required>
            </div>
            <button type="submit" class="btn btn-success w-100">Submit</button>
        </form>
    </div>
</div>

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
