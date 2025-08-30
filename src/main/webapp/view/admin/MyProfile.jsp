<%@page import="com.example.model.Customers"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
Customers customer = (Customers) session.getAttribute("customer");
if (customer == null) {
    response.sendRedirect("CustomerLogin.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #74ebd5, #acb6e5);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .profile-form {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 600px;
            animation: slide-in 0.6s ease-in-out;
        }

        @keyframes slide-in {
            from {
                transform: translateY(40px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .form-control:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 0 0.2rem rgba(106, 17, 203, 0.25);
        }

        .form-title {
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }

        .profile-img-preview {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid #6a11cb;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<div class="profile-form">
    <h3 class="form-title">Edit My Profile</h3>

    <div class="text-center">
        <img src="/uploads/<%=customer.getProfilePic() %>" class="profile-img-preview" alt="Profile Picture">
    </div>

    <form action="UpdateProfile.jsp" method="post" enctype="multipart/form-data">
        <div class="mb-3">
            <label for="customerId" class="form-label">Customer ID</label>
            <input type="text" readonly class="form-control" id="customerId" name="customerId" value="<%= customer.getCustomerId() %>">
        </div>
        <div class="mb-3">
            <label for="firstName" class="form-label">First Name</label>
            <input type="text" class="form-control" id="firstName" name="firstName" value="<%= customer.getFirstName() %>" required>
        </div>
        <div class="mb-3">
            <label for="lastName" class="form-label">Last Name</label>
            <input type="text" class="form-control" id="lastName" name="lastName" value="<%= customer.getLastName() %>" required>
        </div>
        <div class="mb-3">
            <label for="mobileNumber" class="form-label">Mobile Number</label>
            <input type="text" class="form-control" id="mobileNumber" name="mobileNumber" value="<%= customer.getMobileNumber() %>" required>
        </div>
        <div class="mb-3">
            <label for="emailId" class="form-label">Email ID</label>
            <input type="email" class="form-control" id="emailId" name="emailId" value="<%= customer.getEmailId() %>" required>
        </div>
        <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" class="form-control" id="password" name="password" value="<%= customer.getPassword() %>" required>
        </div>
        <div class="mb-3">
            <label for="profilePic" class="form-label">Profile Picture</label>
            <input type="file" class="form-control" id="profilePic" name="profilePic">
        </div>
        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-primary btn-lg">Update Profile</button>
        </div>
    </form>
</div>

</body>
</html>
