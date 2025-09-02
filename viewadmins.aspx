<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="viewadmins.aspx.cs" Inherits="GYM_EQUIPMENT_16.viewadmins" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div col-md-4 col-lg-12>
                             <div class="form-group">
                          
                             <asp:Button runat="server" ID="cmdlogin"  onclick="cmdlogin_Click" CssClass="btn btn-primary mt-1 ms-2" Text="Add New Admin"></asp:Button>
                             </div>
                         </div>


    <asp:GridView runat="server" ID="GV" AutoGenerateColumns="false" CssClass="table table-bordered" OnRowCommand="GV_RowCommand" OnRowEditing="GV_RowEditing" OnRowDeleting="GV_RowDeleting"> 
        <Columns>
            <asp:BoundField DataField="firstname" HeaderText="First Name" />
            <asp:BoundField DataField="lastname" HeaderText="Last Name" />
            <asp:BoundField DataField="phone" HeaderText="Phone" />
            <asp:BoundField DataField="email" HeaderText="E Mail" />
            <asp:BoundField DataField="status" HeaderText="Status" />
            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <asp:LinkButton runat="server" ID="cmdedit" Text="Edit" CommandName="edit" CommandArgument='<%# Eval("id") %>' ForeColor="BlueViolet"></asp:LinkButton>  / 
                    <asp:LinkButton runat="server" ID="cmddelete" Text="Delete" ForeColor="Red" CommandName="delete" CommandArgument='<%# Eval("id") %>' OnClientClick="return confirm('Are you sure you want to delete this admin?');"></asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>
    </asp:GridView>
</asp:Content>
