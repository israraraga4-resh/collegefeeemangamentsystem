<!DOCTYPE html>
<html>
<head>

<title>Delete Fee</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
background:#f4f6f9;
font-family:Arial;
}

.main-box{
width:450px;
margin:60px auto;
background:white;
padding:30px;
border-radius:15px;
box-shadow:0 0 15px rgba(0,0,0,0.1);
}

h1{
text-align:center;
margin-bottom:30px;
font-weight:bold;
color:#333;
}

.form-control{
height:45px;
border-radius:8px;
}

.btn{
border-radius:8px;
padding:10px 20px;
font-weight:bold;
}

</style>

<script>

function confirmDelete(){

return confirm(
"Are you sure you want to delete this student payment?"
);

}

</script>

</head>

<body>

<div class="main-box">

<h1>Delete Fee</h1>

<form
action="DeleteFeePaymentServlet"
method="post"
onsubmit="return confirmDelete()">

<div class="mb-4">

<label class="mb-2">
Enter Student ID
</label>

<input
type="number"
name="studentID"
class="form-control"
required>

</div>

<div class="d-flex gap-2">

<button
type="submit"
class="btn btn-danger">

Delete

</button>

<a
href="index.jsp"
class="btn btn-secondary">

Back

</a>

</div>

</form>

</div>

</body>
</html>