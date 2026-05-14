<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Patient</title>
</head>
<body>

	<h2>Search Patient</h2>

	<form action="findPatient" method="get">

		Patient Id :
		<input type="number" name="id">
		<br><br>

		<button type="submit">Search</button>

	</form>

</body>
</html>