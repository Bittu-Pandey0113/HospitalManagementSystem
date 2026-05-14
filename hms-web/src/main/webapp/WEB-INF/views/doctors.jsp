<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.hms.dto.Doctor"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctors</title>
</head>
<body>

	<h2>Doctor List</h2>

	<table border="1">

		<tr>
			<th>Id</th>
			<th>Name</th>
			<th>Specialization</th>
		</tr>

		<%
		List<Doctor> list = (List<Doctor>) request.getAttribute("doctors");

		for (Doctor d : list) {
		%>

		<tr>
			<td><%=d.getDoctorId()%></td>
			<td><%=d.getDoctorName()%></td>
			<td><%=d.getSpecialization()%></td>
		</tr>

		<%
		}
		%>

	</table>

</body>
</html>