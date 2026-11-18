<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="/bootstrap/css/bootstrap.css">
    <link rel="stylesheet" type="text/css" href="/fontawesome/css/all.min.css">
    <link rel="stylesheet" href="{{ asset('css/style.css') }}">
    <title>MaturedfashionStores</title>
</head>
<body>
    <div class="container-fluid">
        <nav>      
            <div class="row">
                <div class="col-md-12">
                    <nav class="navbar navbar-expand-lg" id="navbar">
                        <div class="container-fluid ">
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarSupportedContent" >
                            <ul class="navbar-nav  pe-2 fs-7  me-auto m-2 ">
                                <li class="nav-item">
                                    <a class="nav-link active" aria-current="page" href="{{route("about")}}">ABOUT</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link active" aria-current="page" href="#arrivals">NEW ARRIVALS</a>
                                </li>
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="true">MEN</a>
                                    <ul class="dropdown-menu" >
                                        <li><a class="dropdown-item text-dark" href="#all">All</a></li>
                                        <li><a class="dropdown-item text-dark" href="#">T-Shirts</a></li>
                                        <li><a class="dropdown-item text-dark" href="#">Jacket & Suits</a></li>
                                        <li><a class="dropdown-item text-dark" href="#">Short & Jean</a></li>
                                        <li><a class="dropdown-item text-dark" href="#">Hoodies</a></li>
                                    </ul>
                                </li>
                            </ul>

                            @yield('brand_name')

                            <div class="nav_sec">
                                @yield('nav_sec')
                            </div>
                        </div>
                    </nav>
                </div>
            </div>
        </nav>
        
        <main>
            <div class="wrapper">
                @yield('content')
            </div>
        </main>

        <footer>
            <div class="row mt-5 ms-5 me-5 footer_container" >
                <div class="col-md-2 mt-4">
                    <h6>Customer services</h6>
                    <ul>
                        <li><a href="{{route('contact')}}">Customer Care</a></li>
                        <li><a href="{{route('product')}}">Product</a></li>
                        <li><a href="{{route('product')}}">Returns</a></li>
                        <li><a href="{{route('product')}}">FAQ</a></li>
                        <li><a href="{{route('login')}}">My Account</a></li>
                    </ul>  
                </div>
                <div class="col-md-2 mt-4">
                    <h6>Company</h6>
                    <ul>
                        <li><a href="{{route("about")}}">About Us</a></li>
                        <li><a href="{{route("contact")}}">Contact Us</a></li>
                    </ul>
                </div>
                <div class="col-md-2 mt-4">
                    <h6>Categories</h6>
                    <ul>
                        <li><a href="">New Arrivals</a></li>
                        <li><a href="">Suits</a></li>
                        <li><a href="">Jackets</a></li>
                        <li><a href="">T-shirts</a></li>
                        <li><a href="">Pants</a></li>
                    </ul>
                </div>
                <div class="col-md-2 mt-4">
                    <h6>Policies</h6>
                    <ul>
                        <li><a href="">Exchange Policy</a></li>
                        <li><a href="">Return Policy</a></li>
                        <li><a href="">Refund Policy</a></li>
                    </ul>
                </div>
                <div class="col-md-3 mt-4">
                    <h5>Join our list</h5>
                    <p class="ms-4">Receive updates on our latest products, releases and exclusive partnerships</p>
                    <input type="checkbox" name="men" value="men"class="ms-4 "> Men
                    <input type="checkbox" name="women" value="women" class="ms-4"> Woman
                    <input type="email" name="email" placeholder="Enter Email"class="form-control mt-3 ms-4"> 
                    <a href="../login.php"><i class="fa-brands fa-facebook ms-4 mt-5 "></i></a>
                    <a href="../login.php"><i class="fa-brands fa-instagram ps-2"></i></a>
                    <a href="../login.php"><i class="fa-brands fa-x-twitter ps-2"></i></a>
                    <a href="../login.php"><i class="fa-brands fa-tiktok ps-2" ></i></i></a>
                </div>
            </div>
            <hr>
            <div class="row">
                <div class="col-12">
                    <p class="ms-5 mt-5">&copy 2026, Maturefashion, All rights reserved.</p>
                </div>
            </div>
        </footer>
    </div>

    <script type="text/javascript" src="bootstrap/js/bootstrap.bundle.min.js" ></script>
    <script src="js/jquery.js"></script>
</body>
</html>
    
  