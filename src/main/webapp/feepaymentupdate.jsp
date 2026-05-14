<%@ page import="com.model.FeePayment"%>

<!DOCTYPE html>
<html>
<head>

<title>Update Fee</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
background:#f4f6f9;
font-family:Arial;
}

.main-box{
width:500px;
margin:40px auto;
background:white;
padding:30px;
border-radius:15px;
box-shadow:0 0 15px rgba(0,0,0,0.1);
}

h1{
text-align:center;
margin-bottom:25px;
font-weight:bold;
color:#333;
}

.form-control{
height:42px;
border-radius:8px;
}

.btn{
border-radius:8px;
padding:10px 20px;
font-weight:bold;
}

hr{
margin:25px 0;
}

</style>

</head>

<body>

<div class="main-box">

<h1>Update Fee</h1>

<!-- SEARCH FORM -->

<form action="FetchFeeServlet" method="get">

<div class="mb-3">

<label>Enter Student ID</label>

<input
type="number"
name="studentID"
class="form-control"
required>

</div>

<button class="btn btn-primary">
Search
</button>

</form>

<hr>

<%

FeePayment f =
(FeePayment)request.getAttribute("data");

if(f!=null){

%>

<!-- UPDATE FORM -->

<form
action="UpdateFeePaymentServlet"
method="post">

<input
type="hidden"
name="paymentID"
value="<%=f.getPaymentID()%>">

<input
type="hidden"
name="studentID"
value="<%=f.getStudentID()%>">

<div class="mb-3">

<label>Student ID</label>

<input
type="text"
class="form-control"
value="<%=f.getStudentID()%>"
readonly>

</div>

<div class="mb-3">

<label>Name</label>

<input
type="text"
name="studentName"
class="form-control"
value="<%=f.getStudentName()%>"
required>

</div>

<div class="mb-3">

<label>Amount</label>

<input
type="number"
step="0.01"
name="amount"
class="form-control"
value="<%=f.getAmount()%>"
required>

</div>

<div class="mb-4">

<label>Status</label>

<select
name="status"
class="form-control">

<option
<%=f.getStatus().equals("Paid")?"selected":""%>>
Paid
</option>

<option
<%=f.getStatus().equals("Overdue")?"selected":""%>>
Overdue
</option>

</select>

</div>

<div class="d-flex gap-2">

<button class="btn btn-success">
Update
</button>

<a href="index.jsp"
class="btn btn-secondary">
Back
</a>

</div>

</form>

<%
}
%>

</div>

</body>
</html>