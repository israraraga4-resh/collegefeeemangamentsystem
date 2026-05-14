<!DOCTYPE html>
<html>
<head>

<title>Reports</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

<h2>Reports</h2>

<a href="ReportServlet?type=all"
class="btn btn-primary">
All Payments
</a>

<a href="ReportServlet?type=overdue"
class="btn btn-danger">
Overdue Payments
</a>

<hr>

<form action="ReportServlet"
method="post">

<label>From Date</label>

<input type="date"
name="fromDate"
class="form-control"
required>

<br>

<label>To Date</label>

<input type="date"
name="toDate"
class="form-control"
required>

<br>

<button class="btn btn-success">
Date Range Report
</button>

</form>

<br>

<a href="index.jsp"
class="btn btn-secondary">
Back
</a>

</div>

</body>
</html>