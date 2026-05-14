<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Appointment</title>
</head>
<body>

	<h2>Book Appointment</h2>

	<form action="saveAppointment" method="post">

		Patient Id :
		<input type="number" name="patientId">
		<br><br>

		Doctor Id :
		<input type="number" name="doctorId">
		<br><br>

		<button type="submit">Book Appointment</button>

	</form>

</body>
</html>