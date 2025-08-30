<%@page import="com.example.model.Category"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.model.Product"%>
<%@page import="com.example.dao.ProductDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="../admin/Headers.jsp"></jsp:include>
<style>
body {
  padding-top: 80px;
}

.sidebar {
  position: sticky;
  top: 100px;
  height: calc(100vh - 120px);
  overflow-y: auto;
  width: 250px;
  background: var(--light);
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

.sidebar h2 {
  font-size: 1.5rem;
  margin-bottom: 1rem;
  color: #34495e;
}

.sidebar ul {
  list-style: none;
  padding: 0;
}

.sidebar ul li {
  margin: 10px 0;
}

.sidebar ul li a {
  display: block;
  text-decoration: none;
  color: #2c3e50;
  font-size: 1.1rem;
  padding: 8px 12px;
  border-radius: 6px;
  transition: all 0.2s ease;
}

.sidebar ul li a:hover {
  color: var(--accent) !important;
  background-color: rgba(231,76,60,0.1);
}

.product-card {
  display: flex;
  flex-direction: column;
  background-color: lightgrey;
  border-radius: 5px;
  overflow: hidden;
  transition: all 0.3s ease;
  font-weight: 600;
}

.product-card:hover {
  box-shadow: 0 6px 20px rgba(0,0,0,0.12);
}

.product-image-container {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 10px;
}

.product-image-container img {
  max-height: 280px;
  width: 100%;
  border-radius: 5px;
  object-fit: cover;
}

.card-title {
  font-size: 1.3rem;
  color: #2c3e50;
  font-weight: 600;
}

.rating {
  display: flex;
  align-items: center;
  gap: 4px;
  margin-bottom: 0.5rem;
}

.rating-stars {
  color: #ffc107;
  font-size: 1.1rem;
}

.rating-value {
  font-size: 0.9rem;
  color: #555;
}

.card-text {
  color: #555;
  font-size: 0.95rem;
}

.price-info big {
  font-size: 1.4rem;
  color: #e74c3c;
  margin-right: 10px;
}

.price-info small {
  font-size: 0.9rem;
  color: #888;
}

.discount {
  font-size: 0.95rem;
  font-weight: 500;
  color: #27ae60;
}

.card-footer {
  border-top: 1px solid #eaeaea;
  padding: 0.75rem 0 0 0;
  text-align: right;
}

.container-title {
  font-size: 2rem;
  font-weight: 700;
  margin: 2rem 0 1.5rem;
  color: #11e6ec;
  text-align: center;
  border-bottom: 3px solid #e74c3c;
  display: inline-block;
  padding-bottom: 0.3rem;
}

@media (max-width: 768px) {
  .sidebar {
    position: relative;
    top: auto;
    height: auto;
    width: 100%;
    margin-bottom: 1rem;
  }

  .product-card {
    flex-direction: column;
  }
}
</style>
</head>

<body>
<jsp:include page="Navbar.jsp"></jsp:include>

<div class="container">
  <div class="row">
    <!-- Sidebar -->
    <div class="col-md-3">
      <div class="sidebar">
        <h2>Categories</h2>
        <ul>
          <%
          CategoryDAO catDAO = new CategoryDAO();
          ArrayList<Category> catList = catDAO.getAllCategories();
          for (Category cat : catList) {
          %>
          <li><a href="/EcommerceWebsite/view/admin/ProductsHome.jsp?categoryName=<%= cat.getCategoryName()%>"><%=cat.getCategoryName()%></a></li>
          <%
          }
          %>
        </ul>
      </div>
    </div>

    <!-- Product Grid -->
    <div class="col-md-9">
      <h1 class="container-title">Products</h1>
      <div class="row gy-4">
        <%
        String categoryName = request.getParameter("categoryName");
        ProductDAO dao = new ProductDAO();
        ArrayList<Product> prodList = dao.getAllProducts();
        for (Product prod : prodList) {
          if (prod.getCategoryName().equals(categoryName)) {
        %>
        <div class="product-card mb-4 p-0 d-flex flex-column flex-md-row">
          <div class="product-image-container flex-shrink-0" style="flex: 0 0 280px; max-width: 100%;">
            <img src='/uploads/<%=prod.getProductImage1()%>' class="img-fluid" alt="Product">
          </div>
          <div class="d-flex flex-column justify-content-between p-3 flex-grow-1">
            <div>
              <h5 class="card-title"><%=prod.getProductName()%></h5>
              <p class="card-text"><%=prod.getDescription()%></p>
              <p class="price-info">
                <big>₹<%=prod.getCost() - (prod.getCost() * prod.getDiscount() / 100)%></big>
                <small>MRP: <del>₹<%=prod.getCost()%></del></small>
              </p>
              <p class="discount">Save <%=prod.getDiscount()%>%</p>
              <div class="rating">
                <div class="rating-stars">&#9733;&#9733;&#9733;&#9733;&#9734;</div>
                <div class="rating-value">(4.0)</div>
              </div>
            </div>
            <div class="card-footer bg-transparent p-0 mt-3">
              <a href="/EcommerceWebsite/AddtoCart?productCode=<%=prod.getProductCode() %>" class="btn btn-warning w-25">Add to Cart</a>
            </div>
          </div>
        </div>
        <%
          }
        }
        %>
      </div>
    </div>
  </div>
</div>

<jsp:include page="Footer.jsp"></jsp:include>
</body>
</html>