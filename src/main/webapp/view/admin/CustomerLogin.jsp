<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="Headers.jsp"></jsp:include>
  <style>
    body {
      background-color: #f8f9fa;
    }
    .login-container {
      max-width: 400px;
      margin: 80px auto;
      padding: 30px;
      background: #ffffff;
      border-radius: 16px;
      box-shadow: 0 0 15px rgba(0,0,0,0.1);
    }
    .login-header {
      background-color: #0d6efd;
      color: white;
      padding: 15px;
      border-radius: 12px 12px 0 0;
      text-align: center;
      margin: -30px -30px 20px -30px;
    }
  </style>
</head>
<body>
<jsp:include page="Navbar.jsp"></jsp:include>
<div class="login-container">
  <div class="login-header">
    <h4>Customer Login</h4>
  </div>
  <form action="/EcommerceWebsite/CustomerLoginValidate" method="post">
    <div class="mb-3">
      <label for="emailId" class="form-label">Email address</label>
      <input type="email" class="form-control" id="emailId" name="emailId" placeholder="Enter your email" required>
    </div>
    <div class="mb-3">
      <label for="password" class="form-label">Password</label>
      <input type="password" class="form-control" id="password" name="password" placeholder="Enter your password" required>
    </div>
    <div class="mb-3 text-end">
  <a href="#" data-bs-toggle="modal" data-bs-target="#customerRegisterModal">New User? Register Here.</a>
</div>

    <div class="d-grid gap-2">
      <button type="submit" class="btn btn-success">Login</button>
      <a href="index.jsp" class="btn btn-secondary">Cancel</a>
    </div>
  </form>
</div>

<!-- Customer Registration Modal -->
<div class="modal fade" id="customerRegisterModal" tabindex="-1" aria-labelledby="customerRegisterModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered modal-lg"> <!-- Large and centered -->
    <div class="modal-content rounded-4 shadow-lg">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title" id="customerRegisterModalLabel">Customer Registration</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <form action="/EcommerceWebsite/CustomerRegistration" method="post" enctype="multipart/form-data">
        <div class="modal-body p-4">
          <div class="row g-3">
          <div class="col-md-12">
  <label for="customerId" class="form-label">Customer ID</label>
  <input type="number" class="form-control" id="customerId" name="customerId" placeholder="Enter Customer Id" required>
</div>
            <div class="col-md-6">
              <label for="firstName" class="form-label">First Name</label>
              <input type="text" class="form-control" id="firstName" name="firstName" placeholder="Enter First Name" required>
            </div>
            <div class="col-md-6">
              <label for="lastName" class="form-label">Last Name</label>
              <input type="text" class="form-control" id="lastName" name="lastName" placeholder="Enter Last Name" required>
            </div>
            <div class="col-md-6">
              <label for="mobileNumber" class="form-label">Mobile Number</label>
              <input type="tel" class="form-control" id="mobileNumber" name="mobileNumber" placeholder="Enter Mobile Number" pattern="[6-9]{1}[0-9]{9}" required>
            </div>
            <div class="col-md-6">
              <label for="emailId" class="form-label">Email Address</label>
              <input type="email" class="form-control" id="emailId" name="emailId" placeholder="Enter Email" required>
            </div>
            <div class="col-md-6">
              <label for="password" class="form-label">Password</label>
              <input type="password" class="form-control" id="password" name="password" placeholder="Enter Password" required>
            </div>
            <div class="col-md-6">
              <label for="profilePic" class="form-label">Profile Picture</label>
              <input type="file" class="form-control" id="profilePic" name="profilePic" accept="image/*" required>
            </div>
          </div>
        </div>

        <div class="modal-footer p-3">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-success">Register</button>
        </div>
      </form>
    </div>
  </div>
</div>

</body>
</html>