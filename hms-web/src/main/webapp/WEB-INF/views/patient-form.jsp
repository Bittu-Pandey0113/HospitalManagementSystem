<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Patient</title>
</head>
<body>

	<h2>Add Patient</h2>

	<form action="savePatient" method="post">

		Name : <input type="text" name="patientName"> <br><br>
		Age : <input type="number" name="patientAge"> <br><br> 
		Gender : <input type="text" name="gender"> <br><br>

		<button type="submit">Save Patient</button>

	</form>

</body>
</html>
