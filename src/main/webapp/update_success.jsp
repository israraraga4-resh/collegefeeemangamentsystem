<!DOCTYPE html>
<html>
<head>

<title>Update Success</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

<div class="card shadow p-4">

<h2 class="text-success">
Fee Updated Successfully
</h2>

<table class="table table-bordered mt-3">

<tr>
<th>Payment ID</th>
<td><%=session.getAttribute("paymentID")%></td>
</tr>

<tr>
<th>Student ID</th>
<td><%=session.getAttribute("studentID")%></td>
</tr>

<tr>
<th>Name</th>
<td><%=session.getAttribute("studentName")%></td>
</tr>

<tr>
<th>Amount</th>
<td><%=session.getAttribute("amount")%></td>
</tr>

<tr>
<th>Status</th>
<td><%=session.getAttribute("status")%></td>
</tr>

</table>

<a href="index.jsp"
class="btn btn-primary">
Home
</a>

<a href="DisplayFeePaymentsServlet"
class="btn btn-success">
View Payments
</a>

</div>

</div>

</body>
</html>