<%@ Page Title="" Language="C#" MasterPageFile="~/user.Master" AutoEventWireup="true" CodeBehind="checkout.aspx.cs" Inherits="GYM_EQUIPMENT_16.checkout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <main>

     <!-- DEMO HTML -->
     <div class="container py-5">
  <div class="py-5 text-center">
    
  </div>

  <div class="row">
    <div class="col-md-4 order-md-2 mb-4">
      <h4 class="d-flex justify-content-between align-items-center mb-3">
        <span class="text-muted">Your cart</span>
        <span class="badge badge-secondary badge-pill">3</span>
      </h4>
      <ul class="list-group mb-3">
        <li class="list-group-item d-flex justify-content-between lh-condensed">
          <div>
            <h6 class="my-0">Product name</h6>
            <small class="text-muted">Brief description</small>
          </div>
          <span class="text-muted">$12</span>
        </li>
        <li class="list-group-item d-flex justify-content-between lh-condensed">
          <div>
            <h6 class="my-0">Second product</h6>
            <small class="text-muted">Brief description</small>
          </div>
          <span class="text-muted">$8</span>
        </li>
        <li class="list-group-item d-flex justify-content-between lh-condensed">
          <div>
            <h6 class="my-0">Third item</h6>
            <small class="text-muted">Brief description</small>
          </div>
          <span class="text-muted">$5</span>
        </li>
        <li class="list-group-item d-flex justify-content-between bg-light">
          <div class="text-success">
            <h6 class="my-0">Promo code</h6>
            <small>EXAMPLECODE</small>
          </div>
          <span class="text-success">-$5</span>
        </li>
        <li class="list-group-item d-flex justify-content-between">
          <span>Total (USD)</span>
          <strong>$20</strong>
        </li>
      </ul>

      <div class="card p-2">
        <div class="input-group">
          <input type="text" class="form-control" placeholder="Promo code"/>
          <div class="input-group-append">
            <button type="submit" class="btn btn-secondary">Redeem</button>
          </div>
        </div>
      </div>
    </div>
    <div class="col-md-8 order-md-1">
        <asp:Label runat="server" ID="lblmsg" Text="" ForeColor="Green"></asp:Label>
      <h4 class="mb-3">Billing Address</h4>
      <div class="needs-validation">
        <div class="row">
          <div class="col-md-6 mb-3">
              <asp:Label runat="server" CssClass="" Text="First Name" ID="lblfname" ></asp:Label>
              <asp:TextBox runat="server" ID="txtfname" Placeholder="First Name" CssClass="form-control"></asp:TextBox>
            
            <div class="invalid-feedback">
              Valid first name is required.
            </div>
          </div>
          <div class="col-md-6 mb-3">
              <asp:Label runat="server" CssClass="" Text="Last Name" ID="lbllname" ></asp:Label>
              <asp:TextBox runat="server" ID="txtlname" Placeholder="Last Name" CssClass="form-control"></asp:TextBox>
            
            <div class="invalid-feedback">
              Valid last name is required.
            </div>
          </div>
        </div>

       

        <div class="mb-3">
            <asp:Label runat="server" CssClass="" Text="EMail Address" ID="lblEmail" ></asp:Label>
              <asp:TextBox runat="server" ID="txtemail" Placeholder="Email" CssClass="form-control"></asp:TextBox>
          
        </div>

        <div class="mb-3">
            <asp:Label runat="server" CssClass="" Text="Phone No" ID="Label3" ></asp:Label>
              <asp:TextBox runat="server" ID="txtphone" Placeholder="Phone Number" CssClass="form-control"></asp:TextBox>
          
         
        </div>
          <div class="mb-3">
              <asp:Label runat="server" CssClass="" Text="Address" ID="Label4" ></asp:Label>
              <asp:TextBox runat="server" ID="txtaddress" Placeholder="Permanent Address" CssClass="form-control"></asp:TextBox>
          
         
        </div>

        <div class="mb-3">
            <asp:Label runat="server" CssClass="" Text="Address" ID="lblAddressOp" >Address<span class="text-muted">(Optional)</span></asp:Label>
              <asp:TextBox runat="server" ID="txtaddressop" Placeholder="Optional Address" CssClass="form-control"></asp:TextBox>
          
        </div>

        
       
        <asp:Button runat="server" Text="Continue to checkout" cssClass="btn btn-primary btn-lg btn-block" ID="btnCheckout" onclick="btnCheckout_Click"/>
        
      </div>
    </div>
  </div>

 
</div>
     <!-- End Demo HTML -->
     
 </main>
</asp:Content>
