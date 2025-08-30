<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
      <jsp:include page="Menu.jsp"/>
  
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container hero-content">
            <div class="row">
                <div class="col-lg-6">
                    <h1 class="display-4 fw-bold mb-4">Summer Sale Up To 50% Off</h1>
                    <p class="lead mb-4">Discover amazing products at unbeatable prices. Limited time offer!</p>
                    <a href="#" class="btn btn-primary btn-lg px-4 me-2">Shop Now</a>
                    <a href="#" class="btn btn-outline-light btn-lg px-4">Learn More</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Featured Categories -->
    <section class="py-5">
        <div class="container">
            <h2 class="text-center mb-5">Shop by Category</h2>
            <div class="row">
                <div class="col-md-3">
                    <div class="category-card">
                        <i class="fas fa-laptop fa-3x mb-3 text-primary"></i>
                        <h5>Electronics</h5>
                        <p>Smartphones, Laptops & more</p>
                        <a href="#" class="btn btn-sm btn-outline-primary">View All</a>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="category-card">
                        <i class="fas fa-tshirt fa-3x mb-3 text-success"></i>
                        <h5>Fashion</h5>
                        <p>Clothing, Shoes & Accessories</p>
                        <a href="#" class="btn btn-sm btn-outline-success">View All</a>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="category-card">
                        <i class="fas fa-home fa-3x mb-3 text-warning"></i>
                        <h5>Home & Garden</h5>
                        <p>Furniture, Decor & more</p>
                        <a href="#" class="btn btn-sm btn-outline-warning">View All</a>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="category-card">
                        <i class="fas fa-gamepad fa-3x mb-3 text-danger"></i>
                        <h5>Toys & Games</h5>
                        <p>For kids and adults</p>
                        <a href="#" class="btn btn-sm btn-outline-danger">View All</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Featured Products -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-5">
                <h2>Featured Products</h2>
                <a href="#" class="btn btn-outline-dark">View All</a>
            </div>
            <div class="row">
                <!-- Product 1 -->
                <div class="col-lg-3 col-md-6">
                    <div class="card product-card h-100">
                        <img src="https://via.placeholder.com/300x300" class="card-img-top" alt="Product 1">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="badge bg-danger">Sale</span>
                                <span class="text-muted">$499.99</span>
                            </div>
                            <h5 class="card-title">Smartphone X Pro</h5>
                            <p class="card-text">Latest model with advanced camera features.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="ratings">
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star-half-alt text-warning"></i>
                                    <span class="ms-1">(24)</span>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer bg-transparent">
                            <a href="#" class="btn btn-primary w-100">Add to Cart</a>
                        </div>
                    </div>
                </div>
                
                <!-- Product 2 -->
                <div class="col-lg-3 col-md-6">
                    <div class="card product-card h-100">
                        <img src="https://via.placeholder.com/300x300" class="card-img-top" alt="Product 2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="badge bg-success">New</span>
                                <span class="text-muted">$129.99</span>
                            </div>
                            <h5 class="card-title">Wireless Headphones</h5>
                            <p class="card-text">Noise cancelling with 30hr battery life.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="ratings">
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="far fa-star text-warning"></i>
                                    <span class="ms-1">(18)</span>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer bg-transparent">
                            <button class="btn btn-primary w-100">Add to Cart</button>
                        </div>
                    </div>
                </div>
                
                <!-- Product 3 -->
                <div class="col-lg-3 col-md-6">
                    <div class="card product-card h-100">
                        <img src="https://via.placeholder.com/300x300" class="card-img-top" alt="Product 3">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="badge bg-info">Popular</span>
                                <span class="text-muted">$89.99</span>
                            </div>
                            <h5 class="card-title">Smart Watch 4</h5>
                            <p class="card-text">Track your fitness and receive notifications.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="ratings">
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <span class="ms-1">(42)</span>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer bg-transparent">
                            <button class="btn btn-primary w-100">Add to Cart</button>
                        </div>
                    </div>
                </div>
                
                <!-- Product 4 -->
                <div class="col-lg-3 col-md-6">
                    <div class="card product-card h-100">
                        <img src="https://via.placeholder.com/300x300" class="card-img-top" alt="Product 4">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="badge bg-warning">Limited</span>
                                <span class="text-muted">$249.99</span>
                            </div>
                            <h5 class="card-title">Bluetooth Speaker</h5>
                            <p class="card-text">Portable with 20hr playtime and waterproof.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <div class="ratings">
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star text-warning"></i>
                                    <i class="fas fa-star-half-alt text-warning"></i>
                                    <span class="ms-1">(31)</span>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer bg-transparent">
                            <button class="btn btn-primary w-100">Add to Cart</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Special Offer Banner -->
    <section class="py-5">
        <div class="container">
            <div class="row align-items-center bg-primary text-white p-5 rounded-3">
                <div class="col-md-8">
                    <h2 class="fw-bold">Get 20% Off Your First Order</h2>
                    <p class="mb-0">Subscribe to our newsletter and get exclusive discounts and updates.</p>
                </div>
                <div class="col-md-4">
                    <div class="input-group">
                        <input type="email" class="form-control" placeholder="Your email">
                        <button class="btn btn-dark" type="button">Subscribe</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section class="py-5 bg-light">
        <div class="container">
            <h2 class="text-center mb-5">What Our Customers Say</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <img src="https://via.placeholder.com/100" class="rounded-circle mb-3" alt="Customer 1">
                            <h5 class="card-title">Sarah Johnson</h5>
                            <div class="ratings mb-3">
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                            </div>
                            <p class="card-text">"The products are amazing and the delivery was super fast. Will definitely shop here again!"</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <img src="https://via.placeholder.com/100" class="rounded-circle mb-3" alt="Customer 2">
                            <h5 class="card-title">Michael Smith</h5>
                            <div class="ratings mb-3">
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star-half-alt text-warning"></i>
                            </div>
                            <p class="card-text">"Great customer service and high quality products. Very satisfied with my purchase."</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card h-100">
                        <div class="card-body text-center">
                            <img src="https://via.placeholder.com/100" class="rounded-circle mb-3" alt="Customer 3">
                            <h5 class="card-title">Emily Davis</h5>
                            <div class="ratings mb-3">
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="fas fa-star text-warning"></i>
                                <i class="far fa-star text-warning"></i>
                            </div>
                            <p class="card-text">"The checkout process was so easy and I received my order earlier than expected. Highly recommend!"</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="row">
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>ShopEase</h5>
                    <p>Your one-stop destination for all your shopping needs. Quality products at affordable prices.</p>
                    <div class="social-icons">
                        <a href="#" class="text-white me-2"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-white me-2"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-white me-2"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="text-white"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="#" class="text-white">Home</a></li>
                        <li><a href="#" class="text-white">Products</a></li>
                        <li><a href="#" class="text-white">About Us</a></li>
                        <li><a href="#" class="text-white">Contact</a></li>
                        <li><a href="#" class="text-white">FAQ</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>Customer Service</h5>
                    <ul class="list-unstyled">
                        <li><a href="#" class="text-white">My Account</a></li>
                        <li><a href="#" class="text-white">Order Tracking</a></li>
                        <li><a href="#" class="text-white">Wishlist</a></li>
                        <li><a href="#" class="text-white">Returns & Exchanges</a></li>
                        <li><a href="#" class="text-white">Shipping Info</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>Contact Us</h5>
                    <address>
                        <p><i class="fas fa-map-marker-alt me-2"></i> 123 Main St, City, Country</p>
                        <p><i class="fas fa-phone me-2"></i> +1 234 567 890</p>
                        <p><i class="fas fa-envelope me-2"></i> info@shopease.com</p>
                    </address>
                </div>
            </div>
            <hr class="bg-light">
            <div class="row">
                <div class="col-md-6 text-center text-md-start">
                    <p class="mb-0">&copy; 2023 ShopEase. All rights reserved.</p>
                </div>
                <div class="col-md-6 text-center text-md-end">
                    <p class="mb-0">
                        <a href="#" class="text-white me-2">Privacy Policy</a>
                        <a href="#" class="text-white me-2">Terms of Service</a>
                        <a href="#" class="text-white">Sitemap</a>
                    </p>
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>