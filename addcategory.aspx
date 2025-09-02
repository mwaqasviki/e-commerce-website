<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="addcategory.aspx.cs" Inherits="GYM_EQUIPMENT_16.addcategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <h3 class="my-2">Add Category</h3>
            <div class="center">
    
                <div class="w-70 m-auto my-2">
                     <div class="row py-5 m-auto">
    
    
                        <asp:Label runat="server" ID="lblmsg" Text="" ForeColor="Green"></asp:Label>

                         <table>
                        
    
    
                         <tr class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server" CssClass="mt-3" Text="Category Title:"></asp:Label>
                             </td>
                             <td>
                             <asp:TextBox runat="server" ID="txttitle" type="text"  CssClass="form-control mt-2" placeholder="Category Title"></asp:TextBox>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="rq1" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>

                         <tr  class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server"  CssClass="mt-3" Text="Category Description:"></asp:Label>
                             </td>
                             <td>
                            <%-- <textarea runat="server" ID="TextBox1" type="text"  CssClass="form-control mt-3" placeholder="Product Description"></textarea>--%>

                                 <textarea runat="server" class="form-control mt-3" rows="5" id="txtdescription" name="text" placeholder="Describe Category"></textarea>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>
                             

             


                             <tr col-md-4 col-lg-12>
                             <div class="form-group">
                                 <td>


                                 </td>
                             <td>

                                 <asp:Button runat="server" ID="cmdlogin" onclick="cmdadd_Click"  CssClass="btn btn-primary  mt-2" Text="Add Category"></asp:Button>

                                 <asp:LinkButton runat="server" href="admin.aspx" AutoPostBack="false" CssClass="btn btn-danger  mt-2" Text="Cancel"></asp:LinkButton>
                             </td>
                                 
                             </div>
                         </tr>
    

                             </table>




                             

                         

                     </div>
                 </div>
                </div>

</asp:Content>
