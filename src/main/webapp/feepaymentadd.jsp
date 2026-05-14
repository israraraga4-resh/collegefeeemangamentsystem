<!DOCTYPE html>
<html>
<head>

<title>Add Fee Payment</title>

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

h2{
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

</style>

<script>

function validateForm(){

let amount =
document.forms["feeForm"]["amount"].value;

if(amount < 0){

alert("Negative Amount Not Allowed");

return false;
}

return true;
}

</script>

</head>

<body>

<div class="main-box">

<h2>Add Fee Payment</h2>

<form
name="feeForm"
action="AddFeePaymentServlet"
method="post"
onsubmit="return validateForm()">

<div class="mb-3">

<label>Student ID</label>

<input
type="number"
name="studentID"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Student Name</label>

<input
type="text"
name="studentName"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Payment Date</label>

<input
type="date"
name="paymentDate"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Amount</label>

<input
type="number"
step="0.01"
name="amount"
class="form-control"
required>

</div>

<div class="mb-4">

<label>Status</label>

<select
name="status"
class="form-control">

<option>Paid</option>
<option>Overdue</option>

</select>

</div>

<div class="d-flex gap-2">

<button class="btn btn-primary">
Add Payment
</button>

<a href="index.jsp"
class="btn btn-secondary">
Back
</a>

</div>

</form>

</div>

</body>
</html>