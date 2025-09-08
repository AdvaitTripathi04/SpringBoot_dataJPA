<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accounts Report</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #ffecd2, #fcb69f);
            min-height: 100vh;
        }
        .card {
            border-radius: 20px;
        }
        th {
            background-color: #ff7f50;
            color: white;
        }
        td {
            background-color: #fff5e6;
        }
    </style>
</head>
<body onload="showDateTime()">

<div class="container py-5">
    <div class="card shadow-lg">
        <div class="card-header text-white text-center fs-3 fw-bold" style="background-color: #ff4500;">
            Accounts Report
        </div>
        <div class="card-body">
            <p class="text-end text-muted mb-3" id="dateTime"></p>
            <table class="table table-bordered table-hover text-center">
                <thead>
                    <tr>
                        <th>Account Number</th>
                        <th>Name</th>
                        <th>Type</th>
                        <th>Balance</th>
                    </tr>
                </thead>
                <tbody>
               <c:forEach items="${acclist}" var ="ac">
                    <tr>
                        <td>${ac.accno }</td>
                        <td>${ac.accnm }</td>
                        <td>${ac.acctype }</td>
                        <td>₹${ac.balance }</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            
            <div class="text-center mt-4">
                <a href="/" class="btn btn-success px-4">🏠 Back to Home</a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function showDateTime() {
        const now = new Date();
        const formatted = now.toLocaleString();
        document.getElementById("dateTime").textContent = "Report generated on: " + formatted;
    }
</script>
</body>
</html>
