<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DMSHome.aspx.cs" Inherits="DMS_App.DMSHome" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kamal Cemnt DMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="UTF-8" />
    <link rel="icon" type="image/x-icon" href="Images/Kamal.jpg" />
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600&family=DM+Serif+Display&display=swap" rel="stylesheet" />
    <style>
        :root {
            --bg: #0f8ce1;
            --surface: #ffffff;
            --border: #e2e0d8;
            --text-primary: #1a1a18;
            --text-muted: #7a7870;
            
            --accent: #2d6a4f;
            --accent-light: #d1f2eb;
            --danger: #c0392b;
            --sidebar-w: 240px;
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: Arial, sans-serif;
            background: var(--bg);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

       
        .topbar {
            position: fixed; top: 0; left: 0; right: 0; z-index: 100;
            height: 56px;
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            display: flex; align-items: center; justify-content: space-between;
            padding: 0 28px;
        }
        .topbar-brand {
            display: flex; align-items: center; gap: 12px;
        }
        .brand-badge {
            background: var(--accent);
            color: #ffffff;
            font-family: 'DM Serif Display', serif;
            font-size: 13px;
            letter-spacing: 0.04em;
            padding: 4px 10px;
            border-radius: 4px;
        }
        .brand-sub {
            font-size: 13px;
            color: var(--text-muted);
            font-weight: 300;
            letter-spacing: 0.08em;
            text-transform: uppercase;
        }
        .topbar-right {
            display: flex; align-items: center; gap: 20px;
        }
        .topbar-user {
            display: flex; align-items: center; gap: 8px;
            font-size: 13px; color: var(--text-muted);
        }
        .avatar {
            width: 32px; height: 32px; border-radius: 50%;
            background: var(--accent-light);
            display: flex; align-items: center; justify-content: center;
            font-size: 13px; font-weight: 600; color: var(--accent);
            border: 1px solid var(--border);
        }
        .btn-logout {
            font-family: 'DM Sans', sans-serif;
            font-size: 12px; font-weight: 500;
            color: var(--danger);
            background: none; border: 1px solid var(--danger);
            border-radius: 4px; padding: 5px 12px;
            cursor: pointer; letter-spacing: 0.04em;
            transition: background 0.2s, color 0.2s;
        }
        .btn-logout:hover { background: var(--danger); color: #fff; }

        /* ── SIDEBAR ── */
        .layout { display: flex; padding-top: 56px; min-height: 100vh; }

        .sidebar {
            position: fixed; top: 56px; left: 0; bottom: 0;
            width: var(--sidebar-w);
            background: var(--surface);
            border-right: 1px solid var(--border);
            padding: 24px 0;
            overflow-y: auto;
        }
        .nav-section-label {
            font-size: 10px; font-weight: 600; letter-spacing: 0.12em;
            text-transform: uppercase; color: var(--text-muted);
            padding: 0 20px 8px;
        }
        .nav-item {
            display: flex; align-items: center; gap: 10px;
            padding: 9px 20px;
            font-size: 13px; font-weight: 400; color: var(--text-primary);
            cursor: pointer; text-decoration: none;
            border-left: 2px solid transparent;
            transition: background 0.15s, border-color 0.15s, color 0.15s;
        }
        .nav-item:hover { background: var(--bg); color: var(--accent); }
        .nav-item.active {
            background: var(--accent-light);
            border-left-color: var(--accent);
            color: var(--accent); font-weight: 500;
        }
        .nav-icon {
            width: 16px; height: 16px; flex-shrink: 0;
            opacity: 0.6;
        }
        .nav-item.active .nav-icon, .nav-item:hover .nav-icon { opacity: 1; }
        .nav-divider { height: 1px; background: var(--border); margin: 12px 0; }

        /* ── MAIN ── */
        .main {
            margin-left: var(--sidebar-w);
            flex: 1; padding: 36px 40px;
        }

        .page-header { margin-bottom: 32px; }
        .page-title {
            font-family: 'DM Serif Display', serif;
            font-size: 26px; font-weight: 400;
            color: var(--text-primary);
        }
        .page-subtitle { font-size: 13px; color: var(--text-muted); margin-top: 4px; }

        /* ── STAT CARDS ── */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 16px; margin-bottom: 32px;
        }
        .stat-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 8px; padding: 20px 22px;
            transition: box-shadow 0.2s;
        }
        .stat-card:hover { box-shadow: 0 4px 16px rgba(0,0,0,0.06); }
        .stat-label { font-size: 11px; font-weight: 500; letter-spacing: 0.08em; text-transform: uppercase; color: var(--text-muted); }
        .stat-value { font-size: 28px; font-weight: 300; color: var(--text-primary); margin: 6px 0 2px; line-height: 1; }
        .stat-delta { font-size: 11px; color: var(--accent); }
        .stat-card.accent-card { background: var(--accent); border-color: var(--accent); }
        .stat-card.accent-card .stat-label, .stat-card.accent-card .stat-value, .stat-card.accent-card .stat-delta { color: rgba(255,255,255,0.9); }
        .stat-card.accent-card .stat-value { color: #fff; }

        /* ── CONTENT ROW ── */
        .content-row { display: grid; grid-template-columns: 1fr 340px; gap: 20px; }

        .panel {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 8px; overflow: hidden;
        }
        .panel-header {
            display: flex; align-items: center; justify-content: space-between;
            padding: 16px 20px;
            border-bottom: 1px solid var(--border);
        }
        .panel-title { font-size: 13px; font-weight: 600; letter-spacing: 0.02em; }
        .panel-action { font-size: 11px; color: var(--accent); cursor: pointer; font-weight: 500; }
        .panel-body { padding: 8px 0; }

        /* ── TABLE ── */
        .mini-table { width: 100%; border-collapse: collapse; }
        .mini-table th {
            font-size: 10px; font-weight: 600; letter-spacing: 0.1em; text-transform: uppercase;
            color: var(--text-muted); padding: 8px 20px; text-align: left;
            border-bottom: 1px solid var(--border);
        }
        .mini-table td { font-size: 13px; padding: 11px 20px; border-bottom: 1px solid #f0ede6; }
        .mini-table tr:last-child td { border-bottom: none; }
        .mini-table tr:hover td { background: var(--bg); }
        .status-pill {
            display: inline-block; padding: 2px 8px; border-radius: 10px;
            font-size: 10px; font-weight: 600; letter-spacing: 0.05em; text-transform: uppercase;
        }
        .status-active { background: #d1f2eb; color: #1a7a52; }
        .status-pending { background: #fef3cd; color: #856404; }
        .status-inactive { background: #f8d7da; color: #842029; }

        /* ── ACTIVITY FEED ── */
        .activity-item {
            display: flex; gap: 12px; padding: 12px 20px;
            border-bottom: 1px solid #f0ede6;
        }
        .activity-item:last-child { border-bottom: none; }
        .activity-dot {
            width: 8px; height: 8px; border-radius: 50%;
            background: var(--accent); flex-shrink: 0; margin-top: 4px;
        }
        .activity-dot.yellow { background: #e9c46a; }
        .activity-dot.red { background: var(--danger); }
        .activity-text { font-size: 12px; color: var(--text-primary); line-height: 1.5; }
        .activity-time { font-size: 11px; color: var(--text-muted); margin-top: 2px; }

        /* ── QUICK LINKS ── */
        .quick-links { display: grid; grid-template-columns: 1fr 1fr; gap: 1px; background: var(--border); }
        .quick-link {
            background: var(--surface); padding: 18px 20px;
            font-size: 12px; font-weight: 500; color: var(--text-primary);
            cursor: pointer; display: flex; align-items: center; gap: 8px;
            transition: background 0.15s;
            text-decoration: none;
        }
        .quick-link:hover { background: var(--accent-light); color: var(--accent); }
        .ql-icon { font-size: 18px; }

        @media (max-width: 900px) {
            .sidebar { display: none; }
            .main { margin-left: 0; padding: 24px 20px; }
            .content-row { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

    <!-- TOP NAV -->
    <header class="topbar">
        <div class="topbar-brand">
            <span class="brand-badge">OHRMS</span>
            <span class="brand-sub">Kamal Cement</span>
        </div>

        <div class="topbar-right">
            <div class="topbar-user">
                <div class="avatar">
                    <asp:Literal ID="ltlAvatarChar" runat="server" Text="U"></asp:Literal>
                </div>
                <asp:Literal ID="ltlUsername" runat="server" Text="User"></asp:Literal>
            </div>
        </div>
    </header>

    <div class="layout">

        <!-- SIDEBAR -->
        <nav class="sidebar">
            <div class="nav-section-label">Main</div>
            <a class="nav-item active" href="DMSHome.aspx">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path stroke-linecap="round" stroke-linejoin="round" d="M3 9.75L12 3l9 6.75V21a.75.75 0 01-.75.75H15v-6h-6v6H3.75A.75.75 0 013 21V9.75z"/></svg>
                Dashboard
            </a>

            <div class="nav-divider"></div>
            <div class="nav-section-label">Do</div>

            <!-- ✅ FIXED: DMS Records now links to DMS_RECORDS.aspx -->
            <a class="nav-item" href="DMS_RECORDS.aspx">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path stroke-linecap="round" stroke-linejoin="round" d="M3 7h18M3 12h18M3 17h12"/></svg>
                DMS Records
            </a>

            <a class="nav-item" href="#">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path stroke-linecap="round" stroke-linejoin="round" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414A1 1 0 0120 9.414V19a2 2 0 01-2 2z"/></svg>
                Reports
            </a>

            <a class="nav-item" href="upload_file.aspx">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414A1 1 0 0120 9.414V19a2 2 0 01-2 2z"/>
                </svg>
                Upload file
            </a>
        </nav>

        <!-- MAIN CONTENT -->
        <main class="main">
            <div class="page-header">
                <div class="page-title">Good To see you</div>
                <div class="page-subtitle">Here's what's happening at kamal cement.</div>
            </div>

            <!-- STATS -->
            <div class="stats-grid">
                <div class="stat-card accent-card">
                    <div class="stat-label">Total File</div>
                    <div class="stat-value">
                        <asp:Literal ID="ltlTotalEmp" runat="server" Text="—"></asp:Literal>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Department</div>
                    <div class="stat-value">
                        <asp:Literal ID="ltlPresent" runat="server" Text="—"></asp:Literal>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Status(Active/NotActive)</div>
                    <div class="stat-value">
                        <asp:Literal ID="ltlOnLeave" runat="server" Text="—"></asp:Literal>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">View</div>
                    <div class="stat-value">
                        <asp:Literal ID="ltlPending" runat="server" Text="—"></asp:Literal>
                    </div>
                </div>
            </div>

            <!-- CONTENT ROW -->
            <div class="content-row">

                <!-- Files Table -->
                <div class="panel">
                    <div class="panel-header">
                        <span class="panel-title">Files</span>
                        <span class="panel-action">Search file →</span>
                    </div>
                    <div class="panel-body">
                        <table class="mini-table">
                            <thead>
                                <tr>
                                    <th>File ID</th>
                                    <th>Department</th>
                                    <th>Status</th>
                                    <th>View</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptEmployees" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td><%# Eval("EmpID") %></td>
                                            <td><%# Eval("EmpName") %></td>
                                            <td><%# Eval("Department") %></td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                                <asp:PlaceHolder ID="phNoData" runat="server" Visible="false">
                                    <tr><td colspan="4" style="text-align:center; color:#7a7870; padding:24px; font-size:13px;">No records found</td></tr>
                                </asp:PlaceHolder>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Right Column -->
                <div style="display:flex; flex-direction:column; gap:20px;">

                    <!-- Quick Links -->
                    <div class="panel">
                        <div class="panel-header">
                            <span class="panel-title">Quick Access</span>
                        </div>
                        <div class="quick-links">
                            <a class="quick-link" href="#"><span class="ql-icon">📝</span> Recently Edited</a>
                            <a class="quick-link" href="upload_file.aspx"><span class="ql-icon">➕</span> Add New File</a>
                            <!-- ✅ FIXED: View File now links to DMS_RECORDS.aspx -->
                            <a class="quick-link" href="DMS_RECORDS.aspx"><span class="ql-icon">👁️</span> View File</a>
                            <a class="quick-link" href="upload_file.aspx"><span class="ql-icon">📤</span> Upload Doc</a>
                        </div>
                    </div>

                    <!-- Activity Feed -->
                    <div class="panel">
                        <div class="panel-header">
                            <span class="panel-title">Recent Activity</span>
                            <span class="panel-action">Clear</span>
                        </div>
                        <div class="panel-body">
                            <asp:Repeater ID="rptActivity" runat="server">
                                <ItemTemplate>
                                    <div class="activity-item">
                                        <div class="activity-dot <%# Eval("DotClass") %>"></div>
                                        <div>
                                            <div class="activity-text"><%# Eval("Message") %></div>
                                            <div class="activity-time"><%# Eval("Time") %></div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                            <asp:PlaceHolder ID="phNoActivity" runat="server" Visible="false">
                                <div style="padding:20px; text-align:center; font-size:13px; color:#7a7870;">No recent activity</div>
                            </asp:PlaceHolder>
                        </div>
                    </div>

                </div>
            </div>
        </main>
    </div>

    </form>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
</body>
</html>
