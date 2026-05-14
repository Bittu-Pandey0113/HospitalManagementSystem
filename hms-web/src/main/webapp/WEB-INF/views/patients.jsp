<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.hms.dto.Patient"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patients</title>
</head>
<body>

	<h2>Patient List</h2>

	<table border="1">

		<tr>
			<th>Id</th>
			<th>Name</th>
			<th>Age</th>
			<th>Gender</th>
		</tr>

		<%
		List<Patient> list = (List<Patient>) request.getAttribute("patients");

		for (Patient p : list) {
		%>

		<tr>
			<td><%=p.getPatientId()%></td>
			<td><%=p.getPatientName()%></td>
			<td><%=p.getPatientAge()%></td>
			<td><%=p.getGender()%></td>
		</tr>

		<%
		}
		%>

	</table>

</body>
</html>