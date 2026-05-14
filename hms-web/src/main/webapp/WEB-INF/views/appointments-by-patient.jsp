<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="pageTitle" value="Appointments by Patient"/>
<%@ include file="layout-header.jsp" %>

<div class="topbar">
    <h2>🔎 Appointments by Patient</h2>
    <a class="btn btn-ghost" href="${pageContext.request.contextPath}/appointments">← Back</a>
</div>
<div class="content">
    <div class="card" style="max-width:520px; margin-bottom:24px;">
        <div class="card-title">Filter by Patient</div>
        <form method="get" action="${pageContext.request.contextPath}/appointments/by-patient">
            <div class="form-group">
                <label>Select Patient</label>
                <select name="patientId" required>
                    <option value="" disabled selected>— Choose a patient —</option>
                    <c:forEach var="p" items="${patients}">
                        <option value="${p.id}" ${selectedPatientId == p.id ? 'selected' : ''}>
                            #${p.id} — ${p.name}
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="actions">
                <button class="btn btn-primary" type="submit">🔍 View Appointments</button>
            </div>
        </form>
    </div>

    <c:if test="${selectedPatientId != null}">
        <div class="card">
            <div class="card-title">Appointments for Patient #${selectedPatientId}</div>
            <c:choose>
                <c:when test="${empty appointments}">
                    <div class="empty-state">
                        <div class="eicon">📋</div>
                        No appointments found for this patient.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrap">
                        <table>
                            <thead>
                                <tr>
                                    <th>Appt. ID</th>
                                    <th>Doctor</th>
                                    <th>Token</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="a" items="${appointments}">
                                    <tr>
                                        <td><span class="badge badge-blue">#${a.appointmentId}</span></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${a.doctor != null}">Dr. ${a.doctor.name}</c:when>
                                                <c:otherwise>—</c:otherwise>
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
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </c:if>
</div>
<%@ include file="layout-footer.jsp" %>
