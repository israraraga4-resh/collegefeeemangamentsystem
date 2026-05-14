<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f1f1f1;
}

.box{
width:500px;
margin:auto;
margin-top:80px;
text-align:center;
}

.btn{
padding:15px;
font-size:20px;
}

</style>

</head>

<body>

<div class="box">

<h1 class="mb-4">College Fee Payment System</h1>

<div class="d-grid gap-3">

<a href="feepaymentadd.jsp" class="btn btn-primary">
Add Fee
</a>

<a href="DisplayFeePaymentsServlet" class="btn btn-success">
View Fees
</a>

<a href="feepaymentupdate.jsp" class="btn btn-warning">
Update Fee
</a>

<a href="feepaymentdelete.jsp" class="btn btn-danger">
Delete Fee
</a>

<a href="reports.jsp" class="btn btn-dark">
Reports
</a>

</div>

</div>

</body>
</html>