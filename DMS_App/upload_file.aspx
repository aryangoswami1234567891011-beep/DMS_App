<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="upload_file.aspx.cs" Inherits="DMS_App.upload_file" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Upload File - DMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="UTF-8" />
    <link rel="icon" type="image/x-icon" href="Images/Kamal.jpg" />
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600&family=DM+Serif+Display&display=swap" rel="stylesheet" />
    <style>
        :root {
            --bg: #2d6a4f;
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
            font-family: 'DM Sans', Arial, sans-serif;
            background: var(--bg);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ── TOPBAR ── */
        .topbar {
            position: fixed; top: 0; left: 0; right: 0; z-index: 100;
            height: 56px;
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            display: flex; align-items: center; justify-content: space-between;
            padding: 0 28px;
        }
        .topbar-brand { display: flex; align-items: center; gap: 12px; }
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
        .topbar-right { display: flex; align-items: center; gap: 20px; }
        .topbar-user { display: flex; align-items: center; gap: 8px; font-size: 13px; color: var(--text-muted); }
        .avatar {
            width: 32px; height: 32px; border-radius: 50%;
            background: var(--accent-light);
            display: flex; align-items: center; justify-content: center;
            font-size: 13px; font-weight: 600; color: var(--accent);
            border: 1px solid var(--border);
        }

        /* ── LAYOUT ── */
        .layout { display: flex; padding-top: 56px; min-height: 100vh; }

        /* ── SIDEBAR ── */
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
        .nav-icon { width: 16px; height: 16px; flex-shrink: 0; opacity: 0.6; }
        .nav-item.active .nav-icon, .nav-item:hover .nav-icon { opacity: 1; }
        .nav-divider { height: 1px; background: var(--border); margin: 12px 0; }

        /* ── MAIN ── */
        .main { margin-left: var(--sidebar-w); flex: 1; padding: 36px 40px; }

        .page-header { margin-bottom: 32px; }
        .page-title {
            font-family: 'DM Serif Display', serif;
            font-size: 26px; font-weight: 400; color: #ffffff;
        }
        .page-subtitle { font-size: 13px; color: rgba(255,255,255,0.75); margin-top: 4px; }

        /* ── PANEL ── */
        .panel {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 8px; overflow: hidden;
            max-width: 700px;
        }
        .panel-header {
            display: flex; align-items: center; justify-content: space-between;
            padding: 16px 20px;
            border-bottom: 1px solid var(--border);
        }
        .panel-title { font-size: 13px; font-weight: 600; letter-spacing: 0.02em; }
        .panel-body { padding: 24px 20px; }

        /* ── FORM ── */
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            font-size: 11px; font-weight: 600; letter-spacing: 0.08em;
            text-transform: uppercase; color: var(--text-muted);
            margin-bottom: 6px;
        }
        .required { color: var(--danger); }

        .form-group input[type="text"],
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid var(--border);
            border-radius: 4px;
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            color: var(--text-primary);
            background: #fff;
            transition: border-color 0.15s, box-shadow 0.15s;
            outline: none;
        }
        .form-group input[type="text"]:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(45,106,79,0.08);
        }
        .form-group textarea { resize: vertical; }

        /* File upload box */
        .file-upload-box {
            border: 2px dashed var(--border);
            border-radius: 6px;
            padding: 28px 20px;
            text-align: center;
            background: #f9f8f5;
            cursor: pointer;
            transition: border-color 0.15s, background 0.15s;
        }
        .file-upload-box:hover {
            border-color: var(--accent);
            background: var(--accent-light);
        }
        .file-upload-icon { font-size: 28px; margin-bottom: 8px; display: block; }
        .file-upload-hint {
            font-size: 12px; color: var(--text-muted); margin-bottom: 10px; display: block;
        }
        .file-upload-box input[type="file"] { font-size: 13px; }

        /* Submit button */
        .btn-upload {
            width: 100%;
            padding: 11px;
            background-color: var(--accent);
            color: white;
            border: none;
            border-radius: 4px;
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            font-weight: 500;
            letter-spacing: 0.04em;
            cursor: pointer;
            margin-top: 6px;
            transition: background 0.2s, opacity 0.2s;
        }
        .btn-upload:hover { background: #1f4d38; }

        /* Alerts */
        .alert-success {
            background: var(--accent-light); color: #155724;
            padding: 12px 16px; border-radius: 4px;
            margin-bottom: 18px; font-size: 13px;
            border-left: 3px solid var(--accent);
        }
        .alert-error {
            background: #f8d7da; color: #721c24;
            padding: 12px 16px; border-radius: 4px;
            margin-bottom: 18px; font-size: 13px;
            border-left: 3px solid var(--danger);
        }

        /* Divider inside form */
        .form-divider { height: 1px; background: var(--border); margin: 20px 0; }

        @media (max-width: 900px) {
            .sidebar { display: none; }
            .main { margin-left: 0; padding: 24px 20px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">

    <!-- TOP NAV -->
    <header class="topbar">
        <div class="topbar-brand">
            <span class="brand-badge">OHRMS</span>
            <span class="brand-sub">Kamal Cement</span>
        </div>
        <div class="topbar-right">
            <div class="topbar-user">
                <div class="avatar">U</div>
                User
            </div>
        </div>
    </header>

    <div class="layout">

        <!-- SIDEBAR -->
        <nav class="sidebar">
            <div class="nav-section-label">Main</div>
            <a class="nav-item" href="DMSHome.aspx">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path stroke-linecap="round" stroke-linejoin="round" d="M3 9.75L12 3l9 6.75V21a.75.75 0 01-.75.75H15v-6h-6v6H3.75A.75.75 0 013 21V9.75z"/></svg>
                Dashboard
            </a>

            <div class="nav-divider"></div>
            <div class="nav-section-label">Do</div>
            <a class="nav-item" href="#">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path stroke-linecap="round" stroke-linejoin="round" d="M3 7h18M3 12h18M3 17h12"/></svg>
                DMS Records
            </a>
            <a class="nav-item" href="#">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path stroke-linecap="round" stroke-linejoin="round" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414A1 1 0 0120 9.414V19a2 2 0 01-2 2z"/></svg>
                Reports
            </a>
            <a class="nav-item active" href="upload_file.aspx">
                <svg class="nav-icon" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-8l-4-4m0 0L8 8m4-4v12"/>
                </svg>
                Upload File
            </a>
        </nav>

        <!-- MAIN CONTENT -->
        <main class="main">
            <div class="page-header">
                <div class="page-title">Upload Document</div>
                <div class="page-subtitle">Add a new file to the document management system.</div>
            </div>

            <div class="panel">
                <div class="panel-header">
                    <span class="panel-title">📁 File Details</span>
                </div>
                <div class="panel-body">

                    <!-- Success / Error Message -->
                    <asp:Label ID="lblMessage" runat="server" Visible="false"></asp:Label>

                    <div class="form-group">
                        <label>File Code <span class="required">*</span></label>
                        <asp:TextBox ID="txtFileCode" runat="server" placeholder="e.g. FC-0011" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>File Name <span class="required">*</span></label>
                        <asp:TextBox ID="txtFileName" runat="server" placeholder="e.g. Annual Report.pdf" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" placeholder="Enter file description..." CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Tags</label>
                        <asp:TextBox ID="txtTags" runat="server" placeholder="e.g. report, finance, 2024" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Value="1">Active</asp:ListItem>
                            <asp:ListItem Value="0">Inactive</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-divider"></div>

                    <div class="form-group">
                        <label>Select File <span class="required">*</span></label>
                        <div class="file-upload-box">
                            <span class="file-upload-icon">📂</span>
                            <span class="file-upload-hint">Click to browse or drag &amp; drop your file here</span>
                            <asp:FileUpload ID="fuDocument" runat="server" />
                        </div>
                    </div>

                    <asp:Button ID="btnUpload" runat="server" Text="Upload File"
                        CssClass="btn-upload" OnClick="BtnUpload_Click" />

                </div>
            </div>
        </main>
    </div>

    </form>
</body>
</html>
