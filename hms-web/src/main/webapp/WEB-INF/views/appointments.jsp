<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="pageTitle" value="Appointments"/>
<%@ include file="layout-header.jsp" %>

<div class="topbar">
    <h2>📋 Appointments</h2>
    <a class="btn btn-success" href="${pageContext.request.contextPath}/appointments/book">📅 Book Appointment</a>
</div>
<div class="content">

    <c:if test="${not empty success}"><div class="flash success">✅ ${success}</div></c:if>
    <c:if test="${not empty error}"><div class="flash error">❌ ${error}</div></c:if>

    <div class="card">
        <div class="card-title">All Appointments</div>
        <c:choose>
            <c:when test="${empty appointments}">
                <div class="empty-state">
                    <div class="eicon">📅</div>
                    No appointments found. <a href="${pageContext.request.contextPath}/appointments/book">Book one →</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Appt. ID</th>
                                <th>Patient</th>
                                <th>Doctor</th>
                                <th>Token</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="a" items="${appointments}">
                                <tr>
                                    <td><span class="badge badge-blue">#${a.appointmentId}</span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${a.patient != null}">${a.patient.name}</c:when>
                                            <c:otherwise><span class="badge badge-gray">—</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${a.doctor != null}">Dr. ${a.doctor.name}</c:when>
                                            <c:otherwise><span class="badge badge-gray">—</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${a.tokenNumber > 0 ? a.tokenNumber : '—'}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${a.status == 'BOOKED'}">
                                                <span class="badge badge-green">BOOKED</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-red">CANCELLED</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${a.status == 'BOOKED'}">
                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/appointments/cancel/${a.appointmentId}"
                                                  onsubmit="return confirm('Cancel appointment #${a.appointmentId}?')">
                                                <button class="btn btn-warning btn-sm" type="submit">✖ Cancel</button>
                                            </form>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<%@ include file="layout-footer.jsp" %>
