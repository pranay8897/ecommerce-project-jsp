<%@page import="com.example.model.Customers"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
Customers customer = (Customers) session.getAttribute("customer");
if (customer == null) {
	response.sendRedirect("CustomerLogin.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Dashboard</title>
    <jsp:include page="../admin/Headers.jsp"></jsp:include>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <style>
        body {
            padding-top: 80px;
        }

        .dashboard-content {
            padding: 25px;
        }

        .dashboard-title {
            font-size: 2.3rem;
            font-weight: 600;
            margin-bottom: 2rem;
            color: #11e6ec;
            border-bottom: 3px solid #e74c3c;
            display: inline-block;
            padding-bottom: 0.5rem;
        }

        .card {
            border: none;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.7);
            box-shadow: 0 10px 30px rgba(0,0,0,0.07);
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 36px rgba(0,0,0,0.12);
        }

        .card-body {
            text-align: center;
        }

        .card-body i {
            font-size: 3rem;
            color: #11e6ec;
            margin-bottom: 12px;
        }

        .card-title {
            font-size: 1.3rem;
            font-weight: 700;
            color: #333;
        }

        .card-text {
            color: #444;
            font-size: 1rem;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            .sidebar {
                position: relative;
                top: auto;
                height: auto;
                width: 100%;
                margin-bottom: 1.5rem;
            }
        }
    </style>
</head>

<body>
<jsp:include page="../admin/Navbar.jsp"></jsp:include>

<div class="container">
    <div class="row">
        <!-- Sidebar -->
        <jsp:include page="Sidebar.jsp"></jsp:include>

        <!-- Dashboard Content -->
        <div class="col-md-9">
            <div class="dashboard-content">
                <h1 class="dashboard-title">Welcome, <%=customer.getFirstName() %> !</h1>
                <div class="row gy-4">
                    <div class="col-md-4">
                        <div class="card p-4">
                            <div class="card-body">
                                <i class="bi bi-bag-fill"></i>
                                <h5 class="card-title">Total Orders</h5>
                                <p class="card-text display-6">12</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card p-4">
                            <div class="card-body">
                                <i class="bi bi-hourglass-split"></i>
                                <h5 class="card-title">Pending Orders</h5>
                                <p class="card-text display-6">3</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card p-4">
                            <div class="card-body">
                                <i class="bi bi-heart-fill"></i>
                                <h5 class="card-title">Wishlist Items</h5>
                                <p class="card-text display-6">5</p>
                            </div>
                        </div>
                    </div>
                    <!-- Add more dashboard cards here if needed -->
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../admin/Footer.jsp"></jsp:include>
</body>
</html>