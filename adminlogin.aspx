<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="adminlogin.aspx.cs" Inherits="GYM_EQUIPMENT_16.adminlogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/css/bootstrap.min.css">

    <style>
        
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h5 class="my-2">Admin Login</h5>
        <hr />
        <div class="center">

            <div class="w-50 m-auto my-5">
                 <div class="row py-5 m-auto">


                    <asp:Label runat="server" ID="lblerror" Text="" ForeColor="Red"></asp:Label>


                     <div col-md-4 col-lg-12>
                         <div class="form-group"> 
                         <asp:Label runat="server" Text="EMail Address:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="txtemail" type="text"  CssClass="form-control" placeholder="EMail"></asp:TextBox>
                         <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtemail"  Text="*" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                         </div>
                     </div>
                     <div col-md-4 col-lg-12>
                         <div class="form-group">
                         <asp:Label runat="server" Text="Password:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="txtpass" type="password"  CssClass="form-control" placeholder="Password"></asp:TextBox>
                             <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtpass"  Text="* Password Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                         </div>
                     </div>

                     <div col-md-4 col-lg-12>
                         <div class="form-group">
                      
                         <asp:Button runat="server" ID="cmdlogin"  onclick="cmdlogin_Click" CssClass="btn btn-primary w-100" BackColor="#ff6600" Text="Login"></asp:Button>
                         </div>
                     </div>
                 </div>
             </div>
            </div>
    </form>
</body>
</html>
