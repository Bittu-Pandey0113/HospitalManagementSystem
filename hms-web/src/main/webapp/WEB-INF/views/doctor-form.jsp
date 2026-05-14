<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Doctor</title>
</head>
<body>

	<h2>Add Doctor</h2>

	<form action="saveDoctor" method="post">

		Name : <input type="text" name="doctorName"> <br>
		<br> Specialization : <input type="text" name="specialization">
		<br>
		<br>

		<button type="submit">Save Doctor</button>

	</form>

</body>
</html>