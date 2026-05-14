<%-- layout header: include at top of every view --%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>HMS — ${pageTitle != null ? pageTitle : 'Hospital Management'}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        /* ── Reset & Tokens ── */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --bg:       #f4f1ec;
            --surface:  #fffdf8;
            --border:   #e0dbd0;
            --text:     #1a1814;
            --muted:    #6b6660;
            --accent:   #c0392b;
            --accent2:  #2c7a4b;
            --accent3:  #1a5276;
            --warn:     #d35400;
            --radius:   8px;
            --shadow:   0 2px 12px rgba(0,0,0,.08);
        }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
        }

        /* ── Sidebar ── */
        .app-shell { display: flex; min-height: 100vh; }

        .sidebar {
            width: 240px;
            background: var(--text);
            color: #e8e4dd;
            display: flex;
            flex-direction: column;
            padding: 0;
            flex-shrink: 0;
        }

        .sidebar-logo {
            padding: 28px 24px 20px;
            border-bottom: 1px solid rgba(255,255,255,.1);
        }
        .sidebar-logo .cross {
            font-size: 22px;
            color: var(--accent);
            margin-right: 6px;
        }
        .sidebar-logo h1 {
            font-family: 'DM Serif Display', serif;
            font-size: 18px;
            color: #fff;
            line-height: 1.2;
        }
        .sidebar-logo span { font-size: 11px; color: #9e9890; letter-spacing: .08em; text-transform: uppercase; }

        nav { flex: 1; padding: 16px 0; }
        nav a {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 24px;
            color: #bfbab2;
            text-decoration: none;
            font-size: 14px;
            font-weight: 400;
            transition: background .15s, color .15s;
            border-left: 3px solid transparent;
        }
        nav a:hover { background: rgba(255,255,255,.06); color: #fff; }
        nav a.active { background: rgba(255,255,255,.1); color: #fff; border-left-color: var(--accent); }
        nav .nav-section {
            font-size: 10px;
            letter-spacing: .1em;
            text-transform: uppercase;
            color: #5a5650;
            padding: 18px 24px 6px;
        }
        nav .icon { font-size: 16px; width: 20px; text-align: center; }

        /* ── Main ── */
        .main { flex: 1; display: flex; flex-direction: column; overflow: hidden; }

        .topbar {
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            padding: 14px 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .topbar h2 { font-family: 'DM Serif Display', serif; font-size: 20px; }
        .topbar-meta { font-size: 13px; color: var(--muted); }

        .content { padding: 32px; flex: 1; }

        /* ── Flash messages ── */
        .flash {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 18px;
            border-radius: var(--radius);
            margin-bottom: 24px;
            font-size: 14px;
            font-weight: 500;
        }
        .flash.success { background: #eaf6ef; border: 1px solid #a8dbb9; color: #1e6e41; }
        .flash.error   { background: #fef0ee; border: 1px solid #f5b8b0; color: #8b2318; }

        /* ── Cards ── */
        .card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            padding: 28px;
            box-shadow: var(--shadow);
        }
        .card-title {
            font-family: 'DM Serif Display', serif;
            font-size: 16px;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* ── Form ── */
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 18px; }
        .form-grid.single { grid-template-columns: 1fr; }
        .form-group { display: flex; flex-direction: column; gap: 6px; }
        .form-group.full { grid-column: 1 / -1; }
        label { font-size: 12px; font-weight: 600; letter-spacing: .04em; text-transform: uppercase; color: var(--muted); }
        input, select, textarea {
            border: 1.5px solid var(--border);
            border-radius: var(--radius);
            padding: 10px 14px;
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            color: var(--text);
            background: var(--bg);
            outline: none;
            transition: border-color .15s;
        }
        input:focus, select:focus { border-color: var(--accent3); background: #fff; }

        /* ── Buttons ── */
        .btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 10px 20px;
            border-radius: var(--radius);
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            border: none;
            text-decoration: none;
            transition: opacity .15s, transform .1s;
        }
        .btn:hover { opacity: .88; transform: translateY(-1px); }
        .btn:active { transform: translateY(0); }
        .btn-primary { background: var(--accent3); color: #fff; }
        .btn-success { background: var(--accent2); color: #fff; }
        .btn-danger  { background: var(--accent);  color: #fff; }
        .btn-warning { background: var(--warn);    color: #fff; }
        .btn-ghost   { background: transparent; border: 1.5px solid var(--border); color: var(--text); }
        .btn-sm { padding: 6px 14px; font-size: 12px; }

        .actions { display: flex; gap: 10px; margin-top: 24px; align-items: center; }

        /* ── Table ── */
        .table-wrap { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; font-size: 14px; }
        th {
            background: var(--bg);
            font-size: 11px;
            font-weight: 600;
            letter-spacing: .06em;
            text-transform: uppercase;
            color: var(--muted);
            padding: 10px 16px;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }
        td {
            padding: 12px 16px;
            border-bottom: 1px solid var(--border);
            vertical-align: middle;
        }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: rgba(0,0,0,.02); }

        /* ── Badges ── */
        .badge {
            display: inline-block;
            padding: 2px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: .04em;
        }
        .badge-green  { background: #d4edda; color: #1a5c2a; }
        .badge-red    { background: #fde8e7; color: #8b2318; }
        .badge-blue   { background: #dbeafe; color: #1a3c6e; }
        .badge-gray   { background: #e8e4dd; color: #5a5650; }

        /* ── Dashboard cards ── */
        .stat-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 32px; }
        .stat-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            padding: 22px 24px;
            box-shadow: var(--shadow);
        }
        .stat-label { font-size: 11px; text-transform: uppercase; letter-spacing: .08em; color: var(--muted); margin-bottom: 8px; }
        .stat-value { font-family: 'DM Serif Display', serif; font-size: 36px; line-height: 1; }
        .stat-value.red  { color: var(--accent); }
        .stat-value.green{ color: var(--accent2); }
        .stat-value.blue { color: var(--accent3); }

        .quick-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 14px; }
        .quick-btn {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 8px;
            padding: 22px 16px;
            background: var(--surface);
            border: 1.5px solid var(--border);
            border-radius: var(--radius);
            text-decoration: none;
            color: var(--text);
            font-size: 13px;
            font-weight: 600;
            text-align: center;
            transition: border-color .15s, box-shadow .15s;
            box-shadow: var(--shadow);
        }
        .quick-btn:hover { border-color: var(--accent3); box-shadow: 0 4px 20px rgba(0,0,0,.12); }
        .quick-btn .qicon { font-size: 26px; }

        .empty-state { text-align: center; padding: 48px 24px; color: var(--muted); font-size: 15px; }
        .empty-state .eicon { font-size: 40px; margin-bottom: 12px; }
    </style>
</head>
<body>
<div class="app-shell">
<aside class="sidebar">
    <div class="sidebar-logo">
        <div><span class="cross">✚</span></div>
        <h1>Hospital<br>Management</h1>
        <span>System v1.0</span>
    </div>
    <nav>
        <span class="nav-section">Overview</span>
        <a href="${pageContext.request.contextPath}/" class="${section == 'home' ? 'active' : ''}">
            <span class="icon">🏠</span> Dashboard
        </a>

        <span class="nav-section">Patients</span>
        <a href="${pageContext.request.contextPath}/patients" class="${section == 'patients' ? 'active' : ''}">
            <span class="icon">👤</span> All Patients
        </a>
        <a href="${pageContext.request.contextPath}/patients/add">
            <span class="icon">➕</span> Add Patient
        </a>
        <a href="${pageContext.request.contextPath}/patients/search">
            <span class="icon">🔍</span> Search Patient
        </a>

        <span class="nav-section">Doctors</span>
        <a href="${pageContext.request.contextPath}/doctors" class="${section == 'doctors' ? 'active' : ''}">
            <span class="icon">👨‍⚕️</span> All Doctors
        </a>
        <a href="${pageContext.request.contextPath}/doctors/add">
            <span class="icon">➕</span> Add Doctor
        </a>
        <a href="${pageContext.request.contextPath}/doctors/search">
            <span class="icon">🔍</span> Search Doctor
        </a>

        <span class="nav-section">Appointments</span>
        <a href="${pageContext.request.contextPath}/appointments" class="${section == 'appointments' ? 'active' : ''}">
            <span class="icon">📋</span> All Appointments
        </a>
        <a href="${pageContext.request.contextPath}/appointments/book">
            <span class="icon">📅</span> Book Appointment
        </a>
        <a href="${pageContext.request.contextPath}/appointments/by-patient">
            <span class="icon">🔎</span> By Patient
        </a>
    </nav>
</aside>
<div class="main">
