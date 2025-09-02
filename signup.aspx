<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="signup.aspx.cs" Inherits="GYM_EQUIPMENT_16.signup" %>

<!DOCTYPE html>
<html>
<head runat="server">
  <title>Login Form</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <link rel="stylesheet" type="text/css" href="style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
  
  <link href="css/style.css" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/css/bootstrap.min.css">
</head>
<body>
    
    
  <div class="container">
    <div class="row px-3">
      <div class="col-lg-10 col-xl-9 card flex-row mx-auto px-0">
        <div style="width: 100%;
  background: url('bg.jpg') center;
  background-size: cover;" class="img-left d-none d-md-flex"></div>

        <div class="card-body">
          <h4 class="title text-center mt-4">
            Register Here
          </h4>
          <form runat="server" class="form-box px-3">
               <div class="w-70 m-auto my-5">
           <div class="row">


                    <asp:Label runat="server" ID="lblmsg" Text="" ForeColor="Green"></asp:Label>


                     <div col-md-4 col-lg-12>
                         <div class="form-group"> 
                         <asp:Label runat="server" Text="First Name:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="txtfname" type="text"  CssClass="form-control" placeholder="Fist Name"></asp:TextBox>
                         <%--<asp:requiredfieldvalidator id="user" runat="server" controltovalidate="txtemail"   
                         errormessage="please enter email" forecolor="red"></asp:requiredfieldvalidator>--%>
                         </div>
                     </div>

                     <div col-md-4 col-lg-12>
                         <div class="form-group"> 
                         <asp:Label runat="server" Text="Last Name:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="txtlname" type="text"  CssClass="form-control" placeholder="Last Name"></asp:TextBox>
                         <%--<asp:requiredfieldvalidator id="user" runat="server" controltovalidate="txtemail"   
                         errormessage="please enter email" forecolor="red"></asp:requiredfieldvalidator>--%>
                         </div>
                     </div>
                     
                     <div col-md-4 col-lg-12>
                         <div class="form-group"> 
                         <asp:Label runat="server" Text="Email:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="txtemail" type="text"  CssClass="form-control" placeholder="EMail"></asp:TextBox>
                         <%--<asp:requiredfieldvalidator id="user" runat="server" controltovalidate="txtemail"   
                         errormessage="please enter email" forecolor="red"></asp:requiredfieldvalidator>--%>
                         </div>
                     </div>
                     
                     <div col-md-4 col-lg-12>
                         <div class="form-group"> 
                         <asp:Label runat="server" Text="Phone Number:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="txtphone" type="text"  CssClass="form-control" placeholder="Phone Number"></asp:TextBox>
          
                         </div>
                     </div>

                     <div col-md-4 col-lg-12>
                         <div class="form-group">
                         <asp:Label runat="server" Text="Password:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="txtpass" type="password"  CssClass="form-control" placeholder="Password"></asp:TextBox>
                         </div>
                     </div>

                     <div col-md-4 col-lg-12>
                         <div class="form-group">
                         <asp:Label runat="server" Text="Confirm Password:"></asp:Label> <br />
                         <asp:TextBox runat="server" ID="TextBox1" type="password"  CssClass="form-control" placeholder="Confirm Password"></asp:TextBox>
                         </div>
                     </div>

             

                     <div col-md-4 col-lg-12>
                         <div class="form-group">
                      
                         <asp:Button runat="server" ID="cmdlogin"  onclick="cmdlogin_Click" CssClass="btn btn-primary w-100" Text="Register"></asp:Button>
                         </div>
                     </div>


                 </div>
                   </div>

            <hr class="my-4">

            <div class="text-center mb-2">
              Already have an account?
              <a href="userlogin.aspx" class="register-link">
                Login here
              </a>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
        

</body>
</html>
