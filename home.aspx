<%@ Page Title="" Language="C#" MasterPageFile="~/user.Master" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="GYM_EQUIPMENT_16.home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <%--<!-- header -->
    <header id = "header" class = "vh-100 carousel slide" data-bs-ride = "carousel" style = "padding-top: 104px;">
        <div class = "container h-100 d-flex align-items-center carousel-inner">
            <div class = "text-center carousel-item active">
                <h2 class = "text-capitalize text-white">best collection</h2>
                <h1 class = "text-uppercase py-2 fw-bold text-white">new arrivals</h1>
                <a href = "#" class = "btn mt-3 text-uppercase">shop now</a>
            </div>
            <div class = "text-center carousel-item">
                <h2 class = "text-capitalize text-white">best price & offer</h2>
                <h1 class = "text-uppercase py-2 fw-bold text-white">new season</h1>
                <a href = "#" class = "btn mt-3 text-uppercase">buy now</a>
            </div>
        </div>

        <button class = "carousel-control-prev" type = "button" data-bs-target="#header" data-bs-slide = "prev">
            <span class = "carousel-control-prev-icon"></span>
        </button>
        <button class = "carousel-control-next" type = "button" data-bs-target="#header" data-bs-slide = "next">
            <span class = "carousel-control-next-icon"></span>
        </button>
    </header>
    <!-- end of header -->--%>

    <!-- collection -->
    <section id = "collection" class = "py-5">
        <div class = "container">
            <div class = "title text-center">
                <h2 class = "position-relative d-inline-block">New Collection</h2>
            </div>

            <div class = "row g-0">
                <div class = "d-flex flex-wrap justify-content-center mt-5 filter-button-group">
                    <button type = "button" class = "btn m-2 text-dark active-filter-btn" data-filter = "*">All</button>
                    <asp:Repeater runat="server" ID="RepBtnCategory" >
                        <ItemTemplate>
                            <button type = "button" class = "btn m-2 text-dark " data-filter = '.cat-<%# Eval("catid") %>'><%# Eval("cattitle") %></button>
                           <%-- <asp:Button runat="server" ID="btnCategory"  CssClass="btn m-2 text-dark" Text='<%# Eval("categorytitle") %>' CommandName="Category" CommandArgument='<%# Eval("categoryid") %>' OnClick="btnCategory_Click" />--%>
                             </ItemTemplate>
                        </asp:Repeater>
                    
                </div>

                <div class = "collection-list mt-4 row gx-0 gy-3">
                    <asp:Repeater runat="server" ID="repproducts" OnItemCommand="RepAllProducts_ItemCommand">
                        <ItemTemplate>
                    <div class = "col-md-6 col-lg-4 col-xl-3 p-2 cat-<%# Eval("catid") %>">
                        <div class = "collection-img position-relative">
                            <asp:Image runat="server" src='<%# Eval("pimage") %>' cssClass="w-100" Height="250px" Width="350px"/>
                            
                            <span class = "position-absolute bg-primary text-white d-flex align-items-center justify-content-center">Sale</span>
                        </div>
                        <div class = "text-center">
                            <div class = "rating mt-3">
                                <span class = "text-primary"><i class = "fas fa-star"></i></span>
                                <span class = "text-primary"><i class = "fas fa-star"></i></span>
                                <span class = "text-primary"><i class = "fas fa-star"></i></span>
                                <span class = "text-primary"><i class = "fas fa-star"></i></span>
                                <span class = "text-primary"><i class = "fas fa-star"></i></span>
                            </div>
                            <p class = "text-capitalize my-1"><%# Eval("ptitle") %></p>
                            <p class = "text-capitalize my-1"><%# Eval("pdescription") %></p>
                             <h4 class = "text-capitalize my-1"><%# Eval("pdiscount") %> % Discount</h4>
                            <span class = "fw-bold d-block">Rs <%# Convert.ToInt32(Eval("pprice")) %></span>
                        
                        <asp:Button runat="server" Text="Add To Cart" CssClass="btn btn-primary mt-3" CommandName="addtocart" CommandArgument='<%# Eval("pid") %>'></asp:Button>
                        </div>
                    </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    
                </div>
            </div>
        </div>
    </section>
    <!-- end of collection -->

    <!-- special products -->
    <section id = "special" class = "py-5">
        <div class = "container">
            <div class = "title text-center py-5">
                <h2 class = "position-relative d-inline-block">Special Selection</h2>
            </div>

            <div class = "special-list row g-0">
                <asp:Repeater runat="server" ID="RepAllProducts" OnItemCommand="RepAllProducts_ItemCommand">
                        <ItemTemplate>
                <div class = "col-md-6 col-lg-4 col-xl-3 p-2">
                    <div class = "special-img position-relative overflow-hidden">
                        <asp:Image runat="server" src='<%# Eval("pimage") %>' cssClass="w-100" Height="250px" Width="350px"/>
                        <span class = "position-absolute d-flex align-items-center justify-content-center text-primary fs-4">
                            <i class = "fas fa-heart"></i>
                        </span>
                    </div>
                    <div class = "text-center">
                        <p class = "text-capitalize  mt-3 mb-1"><%# Eval("ptitle") %></p>
                            <span class = "fw-bold d-block">Rs <%# Convert.ToInt32(Eval("pprice")) %></span>
                        
                        <%--<a href = "#" class = "btn btn-primary mt-3">Add to Cart</a>--%>
                        <%--<asp:Button runat="server" ID="btnaddtocart" Text="Add To Cart" CssClass="btn btn-primary mt-3" CommandName="addtocart" CommandArgument='<%# Eval("pid") %>'></asp:Button>--%>
                    </div>
                </div>

                            </ItemTemplate>
                        </asp:Repeater>
                
            </div>
        </div>
    </section>
    <!-- end of special products -->

   

    

    <!-- about us -->
    <section id = "about" class = "py-5">
        <div class = "container">
            <div class = "row gy-lg-5 align-items-center">
                <div class = "col-lg-6 order-lg-1 text-center text-lg-start">
                    <div class = "title pt-3 pb-5">
                        <h2 class = "position-relative d-inline-block ms-4">About Us</h2>
                    </div>
                    <p class = "lead text-muted">Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis, ipsam.</p>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Voluptatem fuga blanditiis, modi exercitationem quae quam eveniet! Minus labore voluptatibus corporis recusandae accusantium velit, nemo, nobis, nulla ullam pariatur totam quos.</p>
                </div>
                <div class = "col-lg-6 order-lg-0">
                    <img src = "images/about_us.jpg" alt = "" class = "img-fluid">
                </div>
            </div>
        </div>
    </section>
    <!-- end of about us -->

    

    <!-- newsletter -->
    <section id = "newsletter" class = "py-5">
        <div class = "container">
            <div class = "d-flex flex-column align-items-center justify-content-center">
                <div class = "title text-center pt-3 pb-5">
                    <h2 class = "position-relative d-inline-block ms-4">Newsletter Subscription</h2>
                </div>

                <p class = "text-center text-muted">Lorem ipsum dolor sit amet consectetur adipisicing elit. Possimus rem officia accusantium maiores quisquam dolorum?</p>
                <div class = "input-group mb-3 mt-3">
                    <input type = "text" class = "form-control" placeholder="Enter Your Email ...">
                    <button class = "btn btn-primary" type = "submit">Subscribe</button>
                </div>
            </div>
        </div>
    </section>
    <!-- end of newsletter -->

</asp:Content>
