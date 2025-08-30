<%@page import="com.example.model.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>E-commerce Website</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(10px);}
            to {opacity: 1; transform: translateY(0);}
        }

        .hero {
            background: linear-gradient(to right, #0d6efd, #6610f2);
            color: white;
            padding: 60px 30px;
            border-radius: 15px;
            text-align: center;
            margin-top: 30px;
        }

        .hero h1 {
            font-weight: 600;
            font-size: 3rem;
        }

        .hero p {
            font-size: 1.2rem;
        }

        .modal-content {
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            animation: fadeInDown 0.4s ease;
        }

        @keyframes fadeInDown {
            from {opacity: 0; transform: translateY(-20px);}
            to {opacity: 1; transform: translateY(0);}
        }

        .modal-header {
            background-color: #0d6efd;
            color: white;
        }

        .form-control:focus {
            border-color: #6610f2;
            box-shadow: 0 0 0 0.2rem rgba(102, 16, 242, 0.25);
        }

        .btn-primary {
            background-color: #6610f2;
            border: none;
        }

        .btn-primary:hover {
            background-color: #520dc2;
        }

        .section-title {
            text-align: center;
            margin: 50px 0 30px;
            font-weight: 600;
            color: #333;
        }

        .card:hover {
            transform: translateY(-5px);
            transition: 0.3s ease;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        .card-title {
            color: #0d6efd;
            font-weight: 600;
        }

        .card-text {
            color: #555;
        }
    </style>

    <jsp:include page="Headers.jsp"></jsp:include>
</head>
<body>

<jsp:include page="Navbar.jsp"></jsp:include>

<!-- Carousel Section -->
<div class="container mt-5">
    <div id="productCarousel" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-inner rounded-4 shadow-lg overflow-hidden">
            <div class="carousel-item active">
                <img src="../Images/Ecommerces.jpeg" height="400px" class="d-block w-100" alt="Smartphones">
                <div class="carousel-caption d-none d-md-block bg-dark bg-opacity-50 rounded p-3">
                    <h5 class="text-white fw-bold">Latest Smartphones</h5>
                    <p class="text-light">Explore the most powerful smartphones at unbeatable prices.</p>
                </div>
            </div>
            <div class="carousel-item">
                <img src="../Images/Ecommerces-1.jpeg" height="400px" class="d-block w-100" alt="Fashion">
                <div class="carousel-caption d-none d-md-block bg-dark bg-opacity-50 rounded p-3">
                    <h5 class="text-white fw-bold">Trendy Fashion</h5>
                    <p class="text-light">Upgrade your wardrobe with the latest styles and deals.</p>
                </div>
            </div>
            <div class="carousel-item">
                <img src="../Images/Ecommerces-2.jpeg" height="400px" class="d-block w-100" alt="Home Essentials">
                <div class="carousel-caption d-none d-md-block bg-dark bg-opacity-50 rounded p-3">
                    <h5 class="text-white fw-bold">Home Essentials</h5>
                    <p class="text-light">Everything you need to furnish and decorate your home beautifully.</p>
                </div>
            </div>
        </div>

        <button class="carousel-control-prev" type="button" data-bs-target="#productCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>

        <button class="carousel-control-next" type="button" data-bs-target="#productCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
</div>

<!-- Hero Section -->
<div class="container">
    <div class="hero">
        <h1>Welcome to E-Shop</h1>
        <p>Your one-stop online store for everything you need.</p>
    </div>
</div>

<!-- Categories Section -->
<div class="container">
    <h1 class="section-title">Shop by Categories</h1>
    <div class="row g-4">
        <%
            CategoryDAO dao = new CategoryDAO();
            ArrayList<Category> catList = dao.getAllCategories();
            for (Category cat : catList) {
        %>
        <div class="col-md-4 d-flex align-items-stretch">
            <div class="card">
                <img src='/uploads/<%=cat.getCategoryImage() %>' class="card-img-top" alt="category" style="height: 200px; object-fit: cover;">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title"><%=cat.getCategoryName() %></h5>
                    <p class="card-text">Explore the best deals and products in this category.</p>
                    <a href="/EcommerceWebsite/view/admin/ProductsHome.jsp?categoryName=<%= cat.getCategoryName()%>" class="btn btn-primary mt-auto">Explore</a>
                </div>
            </div>
        </div>
        <%
            }
        %>
    </div>
</div>

</body>
</html>
