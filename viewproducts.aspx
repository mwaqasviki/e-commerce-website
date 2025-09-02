<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="viewproducts.aspx.cs" Inherits="GYM_EQUIPMENT_16.viewproducts" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div col-md-4 col-lg-12>
                             <div class="form-group">
                          
                             <asp:Button runat="server" ID="cmdlogin" onclick="cmdaddproduct_Click"  CssClass="btn btn-primary mt-1 ms-2" Text="Add New Product"></asp:Button>
                             </div>
                         </div>


    <asp:GridView runat="server" ID="GVproducts" AutoGenerateColumns="false" CssClass="table table-bordered" OnRowCommand="GVproducts_RowCommand" OnRowEditing="GVproducts_RowEditing" OnRowDeleting="GVproducts_RowDeleting"> 
        <Columns>
            <asp:BoundField DataField="ptitle" HeaderText="Title" />
            <asp:BoundField DataField="catid" HeaderText="Category" />
            <asp:BoundField DataField="pdescription" HeaderText="Description" />
            <asp:BoundField DataField="pprice" HeaderText="Price" />
            <asp:BoundField DataField="pdiscount" HeaderText="Discount" />
            <asp:BoundField DataField="pbrand" HeaderText="Brand" />
            <asp:BoundField DataField="pimage" HeaderText="Image Path" />
             <%--<asp:BoundField DataField="cattitle" HeaderText="Category" />--%>
            <asp:BoundField DataField="pstatus" HeaderText="Status" />
            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <asp:LinkButton runat="server" ID="cmdedit" Text="Edit" CommandName="edit" CommandArgument='<%# Eval("pid") %>' ForeColor="BlueViolet"></asp:LinkButton>  / 
                     <asp:LinkButton runat="server" ID="cmddelete" Text="Delete" ForeColor="Red" CommandName="delete" CommandArgument='<%# Eval("pid") %>' OnClientClick="return confirm('Are you sure you want to delete this admin?');"></asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>
    </asp:GridView>
</asp:Content>
