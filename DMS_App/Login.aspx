   <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="HMS.Login" %>

    <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="HMS.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DMS - Login</title>
    <link rel="icon" type="image/x-icon" href="Images/Kamal.jpg" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="UTF-8" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="css/matrix-login.css" />
    <link href="font-awesome/css/font-awesome.css" rel="stylesheet" />
    <link href='https://fonts.googleapis.com/css?family=Open+Sans:400,700,800' rel='stylesheet' type='text/css' />

    <style>
        .custom-btn { padding: 12px 24px; font-size: 16px; font-weight: 600; border: none; border-radius: 5px; cursor: pointer; transition: background-color 0.3s ease, transform 0.2s ease; }
        .custom-btn-success { background-color: #28a745; color: white; }
        .custom-btn-danger { background-color: #dc3545; color: white; }
        .custom-btn:hover { transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); }
    </style>

    <script type="text/javascript">
        function ShowMessageBox(message, type) {
            var alertDiv = document.createElement('div');
            alertDiv.style.cssText = 'padding:10px; margin-bottom:20px; border-radius:5px; color:#fff; font-weight:bold; position:fixed; top:20px; right:20px; z-index:9999;';
            if (type === 'success') alertDiv.style.backgroundColor = 'green';
            else if (type === 'error') alertDiv.style.backgroundColor = 'red';
            else if (type === 'Alert') alertDiv.style.backgroundColor = 'orange';
            alertDiv.innerHTML = message;
            document.body.appendChild(alertDiv);
            setTimeout(function () { alertDiv.remove(); }, 3000);
        }
    </script>
</head>
<body style="background: linear-gradient(to bottom, #a0c5f2, #4d74a3);">
    <div class="container vh-100 d-flex align-items-center justify-content-center">
        <div class="row w-100 shadow-lg bg-white rounded-4 p-4">
            <!-- Left Side - Login Form -->
            <div class="col-md-5 d-flex flex-column justify-content-center">
                <h5 class="form-control text-center text-secondary p-2" style="border: 2px solid; background-image: linear-gradient(to right, #f8f9fa, #ced4da);">OHRMS</h5>
                <form id="form2" runat="server">
                    <div class="mb-3">
                        <asp:TextBox ID="UserID" runat="server" CssClass="form-control" placeholder="Enter UserID" oninput="this.value = this.value.toUpperCase();"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="UserIDRequired" runat="server" ControlToValidate="UserID" CssClass="text-danger" ErrorMessage="User ID is required." ValidationGroup="LoginUserValidationGroup"></asp:RequiredFieldValidator>
                    </div>
                    <div class="mb-3">
                        <asp:TextBox ID="Password" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="Password" CssClass="text-danger" ErrorMessage="Password is required." ValidationGroup="LoginUserValidationGroup"></asp:RequiredFieldValidator>
                    </div>
                    <asp:DropDownList ID="ddlRoles" runat="server" CssClass="form-control mb-3" DataTextField="RoleName" DataValueField="RoleID" Visible="false"></asp:DropDownList>
                    <div class="d-grid gap-2">
                        <asp:Button runat="server" ID="btn_Login" 
                            Style="padding: 12px 24px; font-size: 16px; font-weight: 600; border: none; border-radius: 5px; cursor: pointer; background-color: #28a745; color: white; transition: background-color 0.3s ease, transform 0.2s ease;" 
                            Text="SIGN IN" OnClick="Btn_Login_Click" ValidationGroup="LoginUserValidationGroup" />
                    </div>
                    <asp:Label ID="lblStatus" runat="server" Text="" Font-Bold="true" ForeColor="Red" CssClass="d-block text-center mt-2"></asp:Label>
                </form>
            </div>

            <!-- Center Logo -->
            <div class="col-md-2 d-flex align-items-center justify-content-center">
                <asp:Image ID="Image1" runat="server" Width="100px" Height="100px" ImageUrl="~/Images/Kamal.jpg" CssClass="img-fluid rounded-circle" Style="border: 1px solid #FF5733;" />
            </div>

            <!-- Right Side - Image -->
            <div class="col-md-5 d-flex align-items-center justify-content-center">
                <h1 class="text-center text-secondary p-2 rounded-5" style="border: 1px solid; background-image: linear-gradient(to left, #d1f2eb, #76d7c4);">SDCCL
                    <asp:Image ID="Image3" runat="server" ImageUrl="~/Images/SDCCL.png" CssClass="img-fluid rounded-5" Style="border: 1px solid #FF5733;" />
                </h1>
            </div>
        </div>
    </div>

    <!-- Tidio Script (Fixed for ASP.NET) -->
    <script type="text/javascript" src="https://code.tidio.co/your_id_here.js" async="async"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>