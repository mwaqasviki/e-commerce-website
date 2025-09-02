<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="addproduct.aspx.cs" Inherits="GYM_EQUIPMENT_16.addproduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h3 class="my-2">Add Product</h3>
            <div class="center">
    
                <div class="w-70 m-auto my-2">
                     <div class="row py-5 m-auto">
    
    
                        <asp:Label runat="server" ID="lblmsg" Text="" ForeColor="Green"></asp:Label>

                         <table>
                        
    
    
                         <tr class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server" CssClass="mt-3" Text="Product Title:"></asp:Label>
                             </td>
                             <td>
                             <asp:TextBox runat="server" ID="txttitle" type="text"  CssClass="form-control mt-2" placeholder="Product Title"></asp:TextBox>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="rq1" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>

                         </tr>
                             

                         <tr  class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server"  CssClass="mt-3" Text="Product Description:"></asp:Label>
                             </td>
                             <td>
                            <%-- <textarea runat="server" ID="TextBox1" type="text"  CssClass="form-control mt-3" placeholder="Product Description"></textarea>--%>

                                 <textarea runat="server" class="form-control mt-3" rows="5" id="txtdescription" name="text" placeholder="Describe Product"></textarea>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>

                              <tr  class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server"  CssClass="mt-3" Text="Product Discount:"></asp:Label>
                             </td>
                             <td>
                            <%-- <textarea runat="server" ID="TextBox1" type="text"  CssClass="form-control mt-3" placeholder="Product Description"></textarea>--%>

                                 <asp:TextBox runat="server" class="form-control mt-3" rows="5" id="txtdiscount" name="text" placeholder="Product Discount"></asp:TextBox>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>

                              <tr  class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server"  CssClass="mt-3" Text="Product Brand:"></asp:Label>
                             </td>
                             <td>
                            <%-- <textarea runat="server" ID="TextBox1" type="text"  CssClass="form-control mt-3" placeholder="Product Description"></textarea>--%>

                                 <asp:TextBox runat="server" class="form-control mt-3" rows="5" id="txtbrand" name="text" placeholder="Product Brand"></asp:TextBox>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>

                              <tr  class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server"  CssClass="mt-3" Text="Product Price:"></asp:Label>
                             </td>
                             <td>
                            <%-- <textarea runat="server" ID="TextBox1" type="text"  CssClass="form-control mt-3" placeholder="Product Description"></textarea>--%>

                                 <asp:TextBox runat="server" onblur='makeMoney(this);' onkeypress="return event.keyCode != 13;" class="form-control mt-3" rows="5" id="txtprice" name="text" placeholder="Product Price"></asp:TextBox>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>

                             <tr  class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server" CssClass="mt-3" Text="Product Category:"></asp:Label>
                             </td>
                             <td>
                             <asp:DropDownList runat="server" ID="ddlcat" CssClass="form-control mt-3" ></asp:DropDownList>
                             </td>
                                 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>

                          <tr  class="col-md-4 col-lg-12">
                             <div class="form-group">
                             <td>
                             <asp:Label runat="server" CssClass="mt-3" Text="Product Image:"></asp:Label>
                             </td>
                             <td>
                                 <asp:FileUpload ID="productimage" runat="server" class="form-control form-control-sm mt-3"  />
                             <%--<asp:TextBox runat="server" ID="TextBox3" type="text"  CssClass="form-control mt-3" placeholder="Product Image"></asp:TextBox>--%>
                             </td>
                                 <div class="col-md-2">
                                 <asp:Image ID="productimge" runat="server" AlternateText="no image" width="140" height="100"/>
                                 </div>
                                 <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtfname" Text="* Required" SetFocusOnError="true" ForeColor="red"></asp:RequiredFieldValidator>--%>
                             </div>
                         </tr>


                             <tr class= "col-md-4 col-lg-12">
                             <div class="form-group">
                                 <td>


                                 </td>
                             <td>

                                 <asp:Button runat="server" ID="cmdlogin"  onclick="cmdaddproduct_Click" CssClass="btn btn-primary  mt-2" Text="Add Product"></asp:Button>

                                 <asp:LinkButton runat="server" href="admin.aspx" AutoPostBack="false" CssClass="btn btn-danger  mt-2" Text="Cancel"></asp:LinkButton>
                             </td>
                                 
                             </div>
                         </tr>
    

                             </table>




                             

                         

                     </div>
                 </div>
                </div>

    <script type='text/javascript'>
        function makeMoney(source) {
            //Grab the value from the element
            var money = parseFloat(source.value, 10).toFixed(2);

            //Format your value
            source.value = '$' + money.toString();
        }
    </script>

</asp:Content>