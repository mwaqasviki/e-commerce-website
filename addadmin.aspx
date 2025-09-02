<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="addadmin.aspx.cs" Inherits="GYM_EQUIPMENT_16.addadmin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h3 class="my-2">Add Administrators</h3>
            <div class="center">
    
                <div class="w-70 m-auto my-2">
                     <div class="row py-5 m-auto">
    
    
                        <asp:Label runat="server" ID="lblmsg" Text="" ForeColor="Green"></asp:Label>
                        
    
    
                         <div col-md-4 col-lg-12>
                             <div class="form-group"> 
                             <asp:Label runat="server" Text="First Name:"></asp:Label> <br />
                             <asp:TextBox runat="server" ID="txtfname" type="text"  CssClass="form-control" placeholder="First Name"></asp:TextBox>
                             <asp:RequiredFieldValidator ID="rq1" runat="server" ControlToValidate="txtfname"  Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>
                             
                             </div>
                         </div>
    
                         <div col-md-4 col-lg-12>
                             <div class="form-group"> 
                             <asp:Label runat="server" Text="Last Name:"></asp:Label> <br />
                             <asp:TextBox runat="server" ID="txtlname" type="text"  CssClass="form-control" placeholder="Last Name"></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtlname"  Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>
                             
                             </div>
                         </div>
                         <div col-md-4 col-lg-12>
                             <div class="form-group"> 
                             <asp:Label runat="server" Text="Phone Number:"></asp:Label> <br />
                             <asp:TextBox runat="server" ID="txtphone" type="text"  CssClass="form-control" placeholder="Phone Number"></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtphone"  Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>
                             </div>
                         </div>
                         <div col-md-4 col-lg-12>
                             <div class="form-group"> 
                             <asp:Label runat="server" Text="EMail Address:"></asp:Label> <br />
                             <asp:TextBox runat="server" ID="txtemail" type="text"  CssClass="form-control" placeholder="E Mail"></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtemail"  Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>
                             </div>
                         </div>
    
                         <div col-md-4 col-lg-12>
                             <div class="form-group">
                             <asp:Label runat="server" Text="Password:"></asp:Label> <br />
                             <asp:TextBox runat="server" ID="txtpass" type="password"  CssClass="form-control" placeholder="Password"></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtpass"  Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>
                             </div>
                         </div>
    
                         <div col-md-4 col-lg-12>
                             <div class="form-group">
                             <asp:Label runat="server" Text="Confirm Password:"></asp:Label> <br />
                             <asp:TextBox runat="server" ID="txtconfpass" type="password"  CssClass="form-control" placeholder="Confirm Password"></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtconfpass"  Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>
                             </div>
                         </div>


                         <%--<div col-md-4 col-lg-12>
                             <div class="form-group">
                             <asp:Label runat="server" Text="Status:"></asp:Label> <br />
                             <asp:TextBox runat="server" ID="TextBox1" type="text"  CssClass="form-control" placeholder="Status"></asp:TextBox>
                             </div>
                         </div>--%>
    
                         <div col-md-4 col-lg-12>
                             <div class="form-group">
                          
                             <asp:Button runat="server" ID="cmdlogin"  onclick="cmdadd_Click" CssClass="btn btn-primary  mt-2" Text="Submit"></asp:Button>

                                 <asp:LinkButton runat="server" href="viewadmins.aspx" AutoPostBack="false" CssClass="btn btn-danger  mt-2" Text="Cancel"></asp:LinkButton>

                             </div>
                         </div>

                         

                     </div>
                 </div>
                </div>
</asp:Content>
