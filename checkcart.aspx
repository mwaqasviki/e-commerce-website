<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="checkcart.aspx.cs" Inherits="GYM_EQUIPMENT_16.checkcart" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>check Cart</title>
    <!-- fontawesome cdn -->
     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" />
    <!-- bootstrap css -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0-beta3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- custom css -->
    <link rel = "stylesheet" href = "css/main.css">
     <link href="css/style.css" rel="stylesheet">
    <%-- <link href="css/dashboardstyle.css" rel="stylesheet">--%>
</head>
<body>
    <form id="form1" runat="server">
        <nav class = "navbar navbar-expand-lg navbar-light bg-white py-4 fixed-top">
        <div class = "container">
            <a class = "navbar-brand d-flex justify-content-between align-items-center order-lg-0" href = "index.html">
                <%--<img src = "images/shopping-bag-icon.png" alt = "site icon">--%>
                <span class = "text-uppercase fw-lighter ms-2">Gym Equipment</span>
            </a>

            <div class = "order-lg-2 nav-btns">
                <button type = "button" class = "btn position-relative">
                    <i class = "fa fa-shopping-cart"></i>
                    <span class = "position-absolute top-0 start-100 translate-middle badge bg-primary">5</span>
                </button>
                <%--<button type = "button" class = "btn position-relative">
                    <i class = "fa fa-heart"></i>
                    <span class = "position-absolute top-0 start-100 translate-middle badge bg-primary">2</span>
                </button>
                <button type = "button" class = "btn position-relative">
                    <i class = "fa fa-search"></i>
                </button>--%>
            </div>

            <button class = "navbar-toggler border-0" type = "button" data-bs-toggle = "collapse" data-bs-target = "#navMenu">
                <span class = "navbar-toggler-icon"></span>
            </button>

            <div class = "collapse navbar-collapse order-lg-1" id = "navMenu">
                <ul class = "navbar-nav mx-auto text-center">

                    <li class = "nav-item px-2 py-2">
                        <a class = "nav-link text-uppercase text-dark" href = "#header">home</a>
                    </li>

                     
                    <li class = "nav-item px-2 py-2">
                        <a class = "nav-link text-uppercase text-dark" href = "#collection">collection</a>
                    </li>
                    <li class = "nav-item px-2 py-2">
                        <a class = "nav-link text-uppercase text-dark" href = "#special">specials</a>
                    </li>
                    <li class = "nav-item px-2 py-2">
                        <a class = "nav-link text-uppercase text-dark" href = "#blogs">blogs</a>
                    </li>
                    <li class = "nav-item px-2 py-2">
                        <a class = "nav-link text-uppercase text-dark" href = "#about">about us</a>
                    </li>
                    
                </ul>
            </div>



        </div>
    </nav>


        <div class="row" style="padding-top: 20px;">
 
       <div class="col-md-9">
  
          <h5 class="proNameViewCart" runat="server" id="h4Noitems"></h5>

 
           <asp:Repeater ID="rptrcart" runat="server">
  
              <ItemTemplate>
                    <div class="media my-3" style="border: 1px solid #eaeaec;">
                        <div class=" media-left align-self-center mr-3">
                            <a href="ProductView.aspx?PID=<%#Eval("pid") %>" target="_blank">
                                <img width="110px" class="media-object" src="Images/bg.jpg" onerror="this.src='images/noimage.jpg'">
                            </a>
                        </div>
                        <div class="media-body">
                            <h5 class="media-heading proNameViewCart"><%#Eval("ptitle") %></h5>
                            <p class="proPriceDiscountView">Size : <%#Eval("pdescription") %></p>
                            <span class="proPriceView"><%#Eval("pprice","{0:c}") %></span>
                            
                            <p>
                                <asp:Button CommandArgument='<%#Eval("pid")%>' ID="btnRemoveItem"  CssClass="RemoveButton1" runat="server" Text="REMOVE" />
                            </p>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div class="col-md-3 pt-5" runat="server" id="divpricedetails">
            <div style="border-bottom: 1px solid #eaeaec;">
                <h5 class="proNameViewCart">PRICE DETAILS</h5>
                <div>
                    <label>Cart Total</label>
                    <span class="float-right priceGray" id="spanCartTotal" runat="server"></span>
                </div>
                <div>
                    <label>Cart Discount</label>
                    <span class="float-right priceGreen" id="spanDiscount" runat="server"></span>
                </div>
            </div>
            <div>
                <div class="proPriceView">
                    <label>Total</label>
                    <span class="float-right" id="spanTotal" runat="server"></span>
                </div>
                <div>
                    

<asp:Button ID="btnBuyNow" CssClass="buyNowbtn" runat="server" Text="BUY NOW" />
     
           </div>
 
           </div>
 
       </div>
   
 </div>
    
    </form>
</body>
</html>
