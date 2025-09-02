<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="GYM_EQUIPMENT_16.index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

     <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GymEquipment Home</title>
    <!-- fontawesome cdn -->
     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" />
    <!-- bootstrap css -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0-beta3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- custom css -->
    <link rel = "stylesheet" href = "css/main.css">
     <link href="css/style.css" rel="stylesheet">
     <link href="css/dashboardstyle.css" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
        <!-- navbar -->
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

                    <li class = "nav-item px-2 py-2 border-0">
                        <asp:DropDownList runat="server" CssClass = "btn text-dark" ID="ddlcat" ></asp:DropDownList>
                    </li>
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
    









        <!-- collection -->
    <section id = "collection" class = "py-5">


        <div class = "container">
            <div>
               <p>Hello there?</p>
            </div>
            <%--<div class = "title text-center">
                <h2 class = "position-relative d-inline-block">New Collection</h2>
            </div>--%>

            <div class = "row g-0">
                <div class = "d-flex flex-wrap justify-content-center mt-5 filter-button-group">
                    <%--<button type = "button" class = "btn m-2 text-dark active-filter-btn" data-filter = "*">All</button>--%>
                   <%-- <button type = "button" class = "btn m-2 text-dark" data-filter = ".best">Best Sellers</button>--%>
                   <%-- <asp:DropDownList runat="server" CssClass = "btn m-2 text-dark" ID="ddlcat" ></asp:DropDownList>--%>
                    <%--<button type = "button" class = "btn m-2 text-dark" data-filter = ".feat">Featured</button>
                    <button type = "button" class = "btn m-2 text-dark" data-filter = ".new">New Arrival</button>--%>
               </div>

                <div class = "collection-list mt-4 row gx-0 gy-3">

            <asp:Repeater runat="server" ID="repproducts">
            <ItemTemplate>
                    <div class = "col-md-6 col-lg-4 col-xl-3 p-2 best">
                        <div class = "collection-img position-relative">
                            <img src = "images/c_formal_gray_shirt.png" class = "w-100">
                            <%--<span class = "position-absolute bg-primary text-white d-flex align-items-center justify-content-center">sale</span>--%>
                        </div>
                        <div class = "text-center">

                            <p class = "text-capitalize my-1"><%# Eval("ptitle") %></p>
                            <span class = "fw-bold">$<%# Convert.ToInt32(Eval("pprice")) %></span>
                             <div class="row p-2">
                             <div class="col-md-6 py-1 pl-4">
                             <b>Quantity : </b>
                              </div>
                               <div class="col-md-6">
                              <input type="number" class="form-control pqty" value="1">
                            </div>
                           </div>
                            <asp:Button runat="server" Text="Add To Cart" OnClick ="addtocart_Click" class="btn btn-info btn-block fas fa-cart-plus addItemBtn blue"></asp:Button>
                      </div>
                    </div>
                </ItemTemplate>
        </asp:Repeater>

                    
                </div>
            </div>
        </div>
    </section>
    <!-- end of collection -->

    <%--footer start--%>

        <footer>
   <div class="article">
     <div class="left box">
       <div class="upper">
         <div class="topic">About us</div>
         <p>"Gym Equipment_BSCSF18M016"</p>
       </div>
       <div class="lower">
         <div class="topic">Contact us</div>
         <div class="phone">
           <a href="#"><i class="fas fa-phone-volume"></i>+923009602838*</a>
         </div>
         <div class="email">
           <a href="#"><i class="fas fa-envelope"></i>m.waqas.pgr@gmail.com</a>
         </div>
       </div>
     </div>
     <div class="middle box">
       <div class="topic">Our Services</div>
       <div><a href="#">Software source aPI, Development</a></div>
       <div><a href="#">Software dev Source code, Reasearch</a></div>
       <div><a href="#">Software User Interface Source code</a></div>
       <div><a href="#">Laravel Development, Source code</a></div>
       <div><a href="#">Mobile Application Source code</a></div>
       <div><a href="#">Blogging & Earning</a></div>
     </div>
     <div class="right box">
       <div class="topic">Subscribe us</div>
       <form action="#">
         <input type="text" placeholder="Enter Your email address">
         <input type="submit" name="" value="Send">
         <%--<div class="media-icons">
           <a href="#"><i class="fab fa-facebook-f"></i></a>
           <a href="#"><i class="fab fa-instagram"></i></a>
           <a href="#"><i class="fab fa-twitter"></i></a>
           <a href="#"><i class="fab fa-youtube"></i></a>
           <a href="#"><i class="fab fa-linkedin-in"></i></a>
         </div>--%>

           <div class="bottom">
     <p>Copyright © 2022 <a href="#">Pakainfo</a> All rights reserved</p>
   </div>
       </form>
     </div>
   </div>
 </footer>

    <%--footer end--%>


    </form>

     <!-- jquery -->
    <script src = "js/jquery-3.6.0.js"></script>
    <!-- isotope js -->
    <script src="https://unpkg.com/isotope-layout@3/dist/isotope.pkgd.js"></script>
    <!-- bootstrap js -->
    <script src = "bootstrap-5.0.2-dist/js/bootstrap.min.js"></script>
    <!-- custom js -->
    <script src = "js/script.js"></script>
</body>
</html>
