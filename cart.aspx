<%@ Page Title="" Language="C#" MasterPageFile="~/user.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="GYM_EQUIPMENT_16.cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <section class="h-100 mt-10" style="background-color: #d2c9ff;  margin-top:100px;">
  <div class="container py-5 h-100 " >
    <div class="row d-flex justify-content-center align-items-center h-100">
      <div class="col-12">
        <div
          class="card card-registration card-registration-2"
          style="border-radius: 15px"
        >
          <div class="card-body p-0">
            <div class="row g-0">
              <div class="col-lg-8">
                <div class="p-5">
                  <div
                    class="d-flex justify-content-between align-items-center mb-5"
                  >
                    <h1 class="fw-bold mb-0 text-black">Shopping Cart</h1>
                    <h6 class="mb-0 text-muted">3 items</h6>
                  </div>
                  <hr class="my-4" />

                    <asp:Repeater runat="server" ID="repcartproducts" OnItemCommand="repcartproducts_ItemCommand">
                        <ItemTemplate>
                  <div
                    class="row mb-4 d-flex justify-content-between align-items-center"
                  >
                    <div class="col-md-2 col-lg-2 col-xl-2">
                            <asp:Image runat="server" src='<%# Eval("pimage") %>' cssClass="img-fluid rounded-3" Height="100px" Width="100px"/>
                        
                    
                    </div>
                    <div class="col-md-3 col-lg-3 col-xl-3">
                      <%--<h6 class="text-muted">Shirt</h6>--%>
                      <h6 class="text-black mb-0"><%# Eval("ptitle") %></h6>
                    </div>
                    <%--<div class="col-md-2 col-lg-2 col-xl-2 d-flex">
                      

                         <asp:TextBox runat="server" ID="txtqty" type="number"  CssClass="form-control form-control-sm" Text="1" ></asp:TextBox>
                      

                     
                    </div>--%>
                    <div class="col-md-3 col-lg-3 col-xl-2 offset-lg-1">
                      <h6 class="mb-0"><%# Eval("pprice", "{0:C}") %></h6>
                    </div>
                    <div class="col-md-2 col-lg-2 col-xl-2 text-end">
                       <asp:LinkButton runat="server" ID="cmddelete" Text="Remove" ForeColor="Red" CommandName="delete" CommandArgument='<%# Eval("cartid") %>' 
                       OnClientClick="return confirm('Are you sure you want to delete this admin?');"></asp:LinkButton>
                    </div>
                  </div>

                  <hr class="my-4" />
                            </ItemTemplate>
                        </asp:Repeater>
                 

                  <div class="pt-5">
                    <h6 class="mb-0">
                      <a href="#!" class="text-body"
                        ><i class="fas fa-long-arrow-alt-left me-2"></i>Back to
                        shop</a
                      >
                    </h6>
                  </div>
                </div>
              </div>
              <div class="col-lg-4 bg-grey">
                <div class="p-5">
                  <h3 class="fw-bold mb-5 mt-2 pt-1">Summary</h3>
                  <hr class="my-4" />

                  

                  <h5 class="text-uppercase mb-3">Shipping</h5>

                  <div class="mb-4 pb-2">
                    <select class="select">
                      <option value="1">Standard-Delivery- Rs 100.00</option>
                      <option value="2">Two</option>
                      <option value="3">Three</option>
                      <option value="4">Four</option>
                    </select>
                  </div>

                  <h5 class="text-uppercase mb-3">Give code</h5>

                  <div class="mb-5">
                    <div class="form-outline">
                      <input
                        type="text"
                        id="form3Examplea2"
                        class="form-control form-control-lg"
                      />
                      <label class="form-label" for="form3Examplea2"
                        >Enter your code</label
                      >
                    </div>
                  </div>

                  <hr class="my-4" />

                  <div class="d-flex justify-content-between mb-5">
                    <h5 class="text-uppercase">Total price</h5>
                    <h5>Rs 4030</h5>
                  </div>
                    <asp:LinkButton runat="server" ID="cmdcheckout"  href="checkout.aspx" CssClass="btn btn-dark btn-block btn-lg" Text="Checkout"></asp:LinkButton>
                  
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
</asp:Content>
