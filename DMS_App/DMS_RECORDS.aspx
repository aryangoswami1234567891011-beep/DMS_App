    <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DMS_RECORDS.aspx.cs" Inherits="DMS_App.DMS_RECORDS" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DMS Records - OHRMS</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            color: #333;
        }
        .page-wrapper {
            padding: 30px;
        }
        .page-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
        }
        .page-title {
            font-size: 22px;
            font-weight: 700;
            color: #1a5c38;
        }
        .record-count {
            background-color: #1a5c38;
            color: #fff;
            padding: 4px 14px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }
        .filter-bar {
            background: #fff;
            border-radius: 10px;
            padding: 16px 20px;
            margin-bottom: 20px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.08);
            display: flex;
            align-items: center;
            gap: 14px;
            flex-wrap: wrap;
        }
        .filter-bar input[type="text"],
        .filter-bar select {
            padding: 9px 14px;
            border: 1px solid #dde2e8;
            border-radius: 7px;
            font-size: 14px;
            color: #333;
            outline: none;
        }
        .filter-bar input[type="text"] {
            width: 260px;
        }
        .filter-bar select {
            width: 170px;
        }
        .btn-search {
            background-color: #1a5c38;
            color: #fff;
            border: none;
            padding: 9px 22px;
            border-radius: 7px;
            font-size: 14px;
            cursor: pointer;
            font-weight: 600;
        }
        .btn-reset {
            background-color: #fff;
            color: #555;
            border: 1px solid #dde2e8;
            padding: 9px 18px;
            border-radius: 7px;
            font-size: 14px;
            cursor: pointer;
        }
        .card {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 1px 4px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        .grid-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        .grid-table th {
            background-color: #1a5c38;
            color: #fff;
            padding: 13px 16px;
            text-align: left;
            font-weight: 600;
            font-size: 13px;
        }
        .grid-table td {
            padding: 12px 16px;
            border-bottom: 1px solid #f0f2f5;
            color: #444;
            vertical-align: middle;
        }
        .grid-table tr:last-child td {
            border-bottom: none;
        }
        .grid-table tr:hover td {
            background-color: #f0faf4;
        }
        .alert-msg {
            display: block;
            padding: 12px 18px;
            border-radius: 8px;
            margin-bottom: 16px;
            font-size: 14px;
            font-weight: 500;
        }
        .alert-danger {
            background: #fdecea;
            color: #c0392b;
            border-left: 4px solid #c0392b;
        }
        .alert-success {
            background: #e6f4ee;
            color: #1a5c38;
            border-left: 4px solid #1a5c38;
        }
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
            font-size: 15px;
        }
        .pager-row td {
            background-color: #f8f9fa !important;
            padding: 10px 16px !important;
            text-align: right;
        }
        .pager-row a,
        .pager-row span {
            display: inline-block;
            padding: 5px 11px;
            margin: 0 2px;
            border-radius: 5px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            border: 1px solid #dde2e8;
            color: #1a5c38;
        }
        .pager-row span {
            background-color: #1a5c38;
            color: #fff;
            border-color: #1a5c38;
        }
        .view-link {
            color: #1a5c38;
            font-size: 18px;
            text-decoration: none;
        }
    </style>
</head>
<body>
<form id="form1" runat="server">
<div class="page-wrapper">

    <!-- Page Header -->
    <div class="page-header">
        <div class="page-title">&#128194; DMS Records</div>
        <asp:Label ID="lblRecordCount" runat="server" CssClass="record-count" Text="0 Records" />
    </div>

    <!-- Alert Panel -->
    <asp:Panel ID="pnlAlert" runat="server" Visible="false">
        <asp:Label ID="lblAlert" runat="server" CssClass="alert-msg" />
    </asp:Panel>

    <!-- Search / Filter Bar -->
    <div class="filter-bar">
        <asp:TextBox ID="txtSearch" runat="server" placeholder="Search document name..." />

        <asp:DropDownList ID="ddlDocType" runat="server">
            <asp:ListItem Value="">-- All Types --</asp:ListItem>
            <asp:ListItem Value="PDF">PDF</asp:ListItem>
            <asp:ListItem Value="Excel">Excel</asp:ListItem>
            <asp:ListItem Value="Word">Word</asp:ListItem>
            <asp:ListItem Value="Other">Other</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlStatus" runat="server">
            <asp:ListItem Value="">-- All Status --</asp:ListItem>
            <asp:ListItem Value="Active">Active</asp:ListItem>
            <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
        </asp:DropDownList>

        <asp:Button ID="btnSearch" runat="server" Text="Search"
                    CssClass="btn-search" OnClick="BtnSearch_Click" />
        <asp:Button ID="btnReset"  runat="server" Text="Reset"
                    CssClass="btn-reset"  OnClick="BtnReset_Click" />
    </div>

    <!-- Documents Grid -->
    <div class="card">
        <asp:GridView ID="gvDocuments" runat="server"
            AutoGenerateColumns="False"
            CssClass="grid-table"
            GridLines="None"
            AllowPaging="True"
            PageSize="10"
            OnPageIndexChanging="GvDocuments_PageIndexChanging">

            <PagerStyle CssClass="pager-row" HorizontalAlign="Right" />

            <Columns>
                <asp:BoundField DataField="DocID"      HeaderText="#" />
                <asp:BoundField DataField="DocName"    HeaderText="Document Name" />
                <asp:BoundField DataField="DocType"    HeaderText="Type" />
                <asp:BoundField DataField="UploadedBy" HeaderText="Uploaded By" />
                <asp:BoundField DataField="UploadDate" HeaderText="Upload Date"
                                DataFormatString="{0:dd MMM yyyy}"
                                HtmlEncode="false" />
                <asp:BoundField DataField="Remarks"    HeaderText="Remarks" />
                <asp:BoundField DataField="Status"     HeaderText="Status" />

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <a class="view-link"
                           href='<%# Eval("FilePath") %>'
                           target="_blank" title="View">&#128065;</a>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

            <EmptyDataTemplate>
                <div class="empty-state">No documents found.</div>
            </EmptyDataTemplate>

        </asp:GridView>
    </div>

</div>
</form>
</body>
</html>
