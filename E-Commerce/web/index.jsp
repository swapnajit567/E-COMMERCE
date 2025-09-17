<%-- 
    Document   : index.jsp
    Created on : 10 Sept 2025, 10:03:57 am
    Author     : manas
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="author" content="templatemo">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@100;300;400;500;700;900&display=swap" rel="stylesheet">
    <title>E-COMMERCE</title>
    <!-- Bootstrap core CSS -->
    <link href="index/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="index/assets/css/fontawesome.css">
    <link rel="stylesheet" href="index/assets/css/templatemo-liberty-market.css">
    <link rel="stylesheet" href="index/assets/css/owl.css">
    <link rel="stylesheet" href="index/assets/css/animate.css">
    <link rel="stylesheet" href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>
  </head>
<body>
  <!-- ***** Preloader Start ***** -->
  <div id="js-preloader" class="js-preloader">
    <div class="preloader-inner">
      <span class="dot"></span>
      <div class="dots">
        <span></span>
        <span></span>
        <span></span>
      </div>
    </div>
  </div>
  <!-- ***** Preloader End ***** -->
  <!-- ***** Header Area Start ***** -->
  <header class="header-area header-sticky">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <nav class="main-nav">
                    <!-- ***** Logo Start ***** -->
                    <a href="index.jsp" class="logo">
                        <img src="assets/images/logo.png" alt="">
                    </a>
                    <!-- ***** Logo End ***** -->
                    <!-- ***** Menu Start ***** -->
                    <ul class="nav">
                        <li><a href="index.jsp" class="active">Home</a></li>
                        <li><a href="products.jsp">Products</a></li>
                        <li><a href="products/cart.jsp">Cart</a></li>
                        <li><a href="register.jsp">Register</a></li>
                        <li><a href="login.jsp">Login</a></li>
                    </ul>   
                    <a class='menu-trigger'>
                        <span>Menu</span>
                    </a>
                    <!-- ***** Menu End ***** -->
                </nav>
            </div>
        </div>
    </div>
  </header>
  <!-- ***** Header Area End ***** -->
  <!-- ***** Main Banner Area Start ***** -->
  <div class="main-banner">
    <div class="container">
      <div class="row">
        <div class="col-lg-6 align-self-center">
          <div class="header-text">
            <h6>Ultimate E-Commerce Store</h6>
            <h2>Shop, Explore &amp; Discover Amazing Products.</h2>
            <p>Your premier destination for quality products at unbeatable prices. Browse through thousands of items across multiple categories. Experience seamless shopping with secure payments, fast delivery, and exceptional customer service.</p>
            <div class="buttons">
              <div class="border-button">
                <a href="products.jsp">Browse All Products</a>
              </div>
              <div class="main-button">
                <a href="categories.jsp">Shop Categories</a>
              </div>
            </div>
          </div>
        </div>
        <div class="col-lg-5 offset-lg-1">
          <div class="owl-banner owl-carousel">
            <div class="item">
              <img src="index/assets/images/banner-01.png" alt="">
            </div>
            <div class="item">
              <img src="index/assets/images/banner-02.png" alt="">
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
  <!-- ***** Main Banner Area End ***** -->
  <div class="categories-collections">
    <div class="container">
      <div class="row">
        <div class="col-lg-12">
          <div class="categories">
            <div class="row">
              <div class="col-lg-12">
                <div class="section-heading">
                  <div class="line-dec"></div>
                  <h2>Browse Through Our <em>Categories</em> Here.</h2>
                </div>
              </div>
              <div class="col-lg-2 col-sm-6">
                <div class="item">
                  <div class="icon">
                    <img src="index/assets/images/icon-01.png" alt="">
                  </div>
                  <h4>Electronics</h4>
                  <div class="icon-button">
                    <a href="products/Electronics.jsp"><i class="fa fa-angle-right"></i></a>
                  </div>
                </div>
              </div>
              <div class="col-lg-2 col-sm-6">
                <div class="item">
                  <div class="icon">
                    <img src="index/assets/images/icon-02.png" alt="">
                  </div>
                  <h4>Fashion</h4>
                  <div class="icon-button">
                    <a href="products/Fashion.jsp"><i class="fa fa-angle-right"></i></a>
                  </div>
                </div>
              </div>
              <div class="col-lg-2 col-sm-6">
                <div class="item">
                  <div class="icon">
                    <img src="index/assets/images/icon-03.png" alt="">
                  </div>
                  <h4>Home & Garden</h4>
                  <div class="icon-button">
                    <a href="products/HomeGarden.jsp"><i class="fa fa-angle-right"></i></a>
                  </div>
                </div>
              </div>
              <div class="col-lg-2 col-sm-6">
                <div class="item">
                  <div class="icon">
                    <img src="index/assets/images/icon-04.png" alt="">
                  </div>
                  <h4>Sports & Fitness</h4>
                  <div class="icon-button">
                    <a href="products/SportsFitness.jsp"><i class="fa fa-angle-right"></i></a>
                  </div>
                </div>
              </div>
              <div class="col-lg-2 col-sm-6">
                <div class="item">
                  <div class="icon">
                    <img src="index/assets/images/icon-05.png" alt="">
                  </div>
                  <h4>Books</h4>
                  <div class="icon-button">
                    <a href="products/Books.jsp"><i class="fa fa-angle-right"></i></a>
                  </div>
                </div>
              </div>
              <div class="col-lg-2 col-sm-6">
                <div class="item">
                  <div class="icon">
                    <img src="index/assets/images/icon-06.png" alt="">
                  </div>
                  <h4>Toys & Games</h4>
                  <div class="icon-button">
                    <a href="products/ToysGame.jsp"><i class="fa fa-angle-right"></i></a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="col-lg-12">
          <div class="collections">
            <div class="row">
              <div class="col-lg-12">
                <div class="section-heading">
                  <div class="line-dec"></div>
                  <h2>Explore Our <em>Featured Products</em> Collection.</h2>
                </div>
              </div>
              <div class="col-lg-12">
                <div class="owl-collection owl-carousel">
                  <div class="item">
                    <img src="index/assets/images/collection-01.jpg" alt="">
                    <div class="down-content">
                      <h4>Premium Electronics Collection</h4>
                      <span class="collection">Items Available:<br><strong>150+ Products</strong></span>
                      <span class="category">Category:<br><strong>Electronics</strong></span>
                      <div class="main-button">
                        <a href="products.jsp">Shop Electronics</a>
                      </div>
                    </div>
                  </div>
                  <div class="item">
                    <img src="index/assets/images/collection-01.jpg" alt="">
                    <div class="down-content">
                      <h4>Fashion & Clothing Store</h4>
                      <span class="collection">Items Available:<br><strong>200+ Products</strong></span>
                      <span class="category">Category:<br><strong>Fashion</strong></span>
                      <div class="main-button">
                        <a href="products.jsp">Shop Fashion</a>
                      </div>
                    </div>
                  </div>
                  <div class="item">
                    <img src="index/assets/images/collection-01.jpg" alt="">
                    <div class="down-content">
                      <h4>Home & Living Essentials</h4>
                      <span class="collection">Items Available:<br><strong>120+ Products</strong></span>
                      <span class="category">Category:<br><strong>Home & Garden</strong></span>
                      <div class="main-button">
                        <a href="products.jsp">Shop Home</a>
                      </div>
                    </div>
                  </div>
                  <div class="item">
                    <img src="index/assets/images/collection-01.jpg" alt="">
                    <div class="down-content">
                      <h4>Sports & Fitness Gear</h4>
                      <span class="collection">Items Available:<br><strong>80+ Products</strong></span>
                      <span class="category">Category:<br><strong>Sports</strong></span>
                      <div class="main-button">
                        <a href="products.jsp">Shop Sports</a>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div> 
          </div>
        </div>
      </div>
    </div>
  </div>
  <div class="create-nft">
    <div class="container">
      <div class="row">
        <div class="col-lg-8">
          <div class="section-heading">
            <div class="line-dec"></div>
            <h2>Start Shopping & Experience Our Amazing Service.</h2>
          </div>
        </div>
        <div class="col-lg-4">
          <div class="main-button">
            <a href="register.jsp">Create Account Now</a>
          </div>
        </div>
        <div class="col-lg-4">
          <div class="item first-item">
            <div class="number">
              <h6>1</h6>
            </div>
            <div class="icon">
              <img src="index/assets/images/icon-02.png" alt="">
            </div>
            <h4>Create Your Account</h4>
            <p>Join thousands of satisfied customers by creating your free account. Get access to exclusive deals, track your orders, and enjoy personalized shopping experience.</p>
          </div>
        </div>
        <div class="col-lg-4">
          <div class="item second-item">
            <div class="number">
              <h6>2</h6>
            </div>
            <div class="icon">
              <img src="index/assets/images/icon-04.png" alt="">
            </div>
            <h4>Browse & Add to Cart</h4>
            <p>Explore our vast collection of products across multiple categories. Use our advanced search and filtering options to find exactly what you're looking for.</p>
          </div>
        </div>
        <div class="col-lg-4">
          <div class="item">
            <div class="icon">
              <img src="index/assets/images/icon-06.png" alt="">
            </div>
            <h4>Secure Checkout & Delivery</h4>
            <p>Complete your purchase with our secure payment system. Enjoy fast shipping, easy returns, and excellent customer support for all your orders.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
  <div class="currently-market">
    <div class="container">
      <div class="row">
        <div class="col-lg-6">
          <div class="section-heading">
            <div class="line-dec"></div>
            <h2><em>Products</em> Currently On Sale.</h2>
          </div>
        </div>
        <div class="col-lg-6">
          <div class="filters">
            <ul>
              <li data-filter="*"  class="active">All Products</li>
              <li data-filter=".msc">Electronics</li>
              <li data-filter=".dig">Fashion</li>
              <li data-filter=".blc">Home & Garden</li>
              <li data-filter=".vtr">Sports</li>
            </ul>
          </div>
        </div>
        <div class="col-lg-12">
          <div class="row grid">
            <div class="col-lg-6 currently-market-item all msc">
              <div class="item">
                <div class="left-image">
                  <img src="index/assets/images/market-01.jpg" alt="" style="border-radius: 20px; min-width: 195px;">
                </div>
                <div class="right-content">
                  <h4>Premium Smartphone</h4>
                  <span class="author">
                    <img src="index/assets/images/author.jpg" alt="" style="max-width: 50px; border-radius: 50%;">
                    E-Commerce Store<br><a href="#">@ecommerce</a>
                  </span>
                  <div class="line-dec"></div>
                  <span class="bid">
                    Current Price<br><strong>$699.99</strong><br><em>(20% OFF)</em>
                  </span>
                  <span class="ends">
                    Stock<br><strong>15 Available</strong><br><em>Limited Offer</em>
                  </span>
                  <div class="text-button">
                    <a href="product-details.jsp">View Product Details</a>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-6 currently-market-item all dig">
              <div class="item">
                <div class="left-image">
                  <img src="index/assets/images/market-01.jpg" alt="" style="border-radius: 20px; min-width: 195px;">
                </div>
                <div class="right-content">
                  <h4>Designer T-Shirt</h4>
                  <span class="author">
                    <img src="index/assets/images/author.jpg" alt="" style="max-width: 50px; border-radius: 50%;">
                    E-Commerce Store<br><a href="#">@ecommerce</a>
                  </span>
                  <div class="line-dec"></div>
                  <span class="bid">
                    Current Price<br><strong>$29.99</strong><br><em>(Special Deal)</em>
                  </span>
                  <span class="ends">
                    Stock<br><strong>25 Available</strong><br><em>Best Seller</em>
                  </span>
                  <div class="text-button">
                    <a href="product-details.jsp">View Product Details</a>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-6 currently-market-item all blc">
              <div class="item">
                <div class="left-image">
                  <img src="index/assets/images/market-01.jpg" alt="" style="border-radius: 20px; min-width: 195px;">
                </div>
                <div class="right-content">
                  <h4>Home Decor Set</h4>
                  <span class="author">
                    <img src="index/assets/images/author.jpg" alt="" style="max-width: 50px; border-radius: 50%;">
                    E-Commerce Store<br><a href="#">@ecommerce</a>
                  </span>
                  <div class="line-dec"></div>
                  <span class="bid">
                    Current Price<br><strong>$149.99</strong><br><em>(New Arrival)</em>
                  </span>
                  <span class="ends">
                    Stock<br><strong>8 Available</strong><br><em>Premium Quality</em>
                  </span>
                  <div class="text-button">
                    <a href="product-details.jsp">View Product Details</a>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-6 currently-market-item all vtr">
              <div class="item">
                <div class="left-image">
                  <img src="index/assets/images/market-01.jpg" alt="" style="border-radius: 20px; min-width: 195px;">
                </div>
                <div class="right-content">
                  <h4>Fitness Equipment</h4>
                  <span class="author">
                    <img src="index/assets/images/author.jpg" alt="" style="max-width: 50px; border-radius: 50%;">
                    E-Commerce Store<br><a href="#">@ecommerce</a>
                  </span>
                  <div class="line-dec"></div>
                  <span class="bid">
                    Current Price<br><strong>$199.99</strong><br><em>(Flash Sale)</em>
                  </span>
                  <span class="ends">
                    Stock<br><strong>12 Available</strong><br><em>Top Rated</em>
                  </span>
                  <div class="text-button">
                    <a href="product-details.jsp">View Product Details</a>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-6 currently-market-item all vrt dig">
              <div class="item">
                <div class="left-image">
                  <img src="index/assets/images/market-01.jpg" alt="" style="border-radius: 20px; min-width: 195px;">
                </div>
                <div class="right-content">
                  <h4>Laptop Computer</h4>
                  <span class="author">
                    <img src="index/assets/images/author.jpg" alt="" style="max-width: 50px; border-radius: 50%;">
                    E-Commerce Store<br><a href="#">@ecommerce</a>
                  </span>
                  <div class="line-dec"></div>
                  <span class="bid">
                    Current Price<br><strong>$999.99</strong><br><em>(Best Price)</em>
                  </span>
                  <span class="ends">
                    Stock<br><strong>5 Available</strong><br><em>Almost Sold Out</em>
                  </span>
                  <div class="text-button">
                    <a href="product-details.jsp">View Product Details</a>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-6 currently-market-item all msc blc">
              <div class="item">
                <div class="left-image">
                  <img src="index/assets/images/market-01.jpg" alt="" style="border-radius: 20px; min-width: 195px;">
                </div>
                <div class="right-content">
                  <h4>Smart Watch</h4>
                  <span class="author">
                    <img src="index/assets/images/author.jpg" alt="" style="max-width: 50px; border-radius: 50%;">
                    E-Commerce Store<br><a href="#">@ecommerce</a>
                  </span>
                  <div class="line-dec"></div>
                  <span class="bid">
                    Current Price<br><strong>$249.99</strong><br><em>(Hot Deal)</em>
                  </span>
                  <span class="ends">
                    Stock<br><strong>20 Available</strong><br><em>Fast Shipping</em>
                  </span>
                  <div class="text-button">
                    <a href="product-details.jsp">View Product Details</a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
  <footer>
    <div class="container">
      <div class="row">
        <div class="col-lg-12">
          <p>Copyright © 2025 <a href="#">E-Commerce Store</a> All rights reserved.
          &nbsp;&nbsp;
          Your trusted shopping destination for quality products and exceptional service.</p>
        </div>
      </div>
    </div>
  </footer>
  <!-- Scripts -->
  <!-- Bootstrap core JavaScript -->
  <script src="index/vendor/jquery/jquery.min.js"></script>
  <script src="index/vendor/bootstrap/js/bootstrap.min.js"></script>
  <script src="index/assets/js/isotope.min.js"></script>
  <script src="index/assets/js/owl-carousel.js"></script>
  <script src="index/assets/js/tabs.js"></script>
  <script src="index/assets/js/popup.js"></script>
  <script src="index/assets/js/custom.js"></script>
  </body>
</html>
