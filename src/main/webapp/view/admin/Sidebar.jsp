<%@page import="com.example.model.Customers"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
Customers customer = (Customers) session.getAttribute("customer");
if (customer == null) {
	response.sendRedirect("CustomerLogin.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Dashboard</title>
<style type="text/css">
body {
	margin: 0;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #f5f7fa;
}

.sidebar {
	width: 100%;
	max-width: 280px;
	background-color: #ffffff;
	padding: 30px 20px;
	border-radius: 12px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
	margin: 40px auto;
}

.profile-section {
	display: flex;
	align-items: center;
	gap: 15px;
	margin-bottom: 25px;
}

.profile-pic-main {
	width: 60px;
	height: 60px;
	border-radius: 50%;
	border: 2px solid #ccc;
	object-fit: cover;
}

.sidebar h2 {
	margin: 0;
	font-size: 1.3rem;
	color: #333;
}

.sidebar ul {
	list-style-type: none;
	padding: 0;
	margin: 0;
}

.sidebar ul li {
	margin-bottom: 14px;
}

.sidebar ul li a {
	display: block;
	text-decoration: none;
	font-size: 1rem;
	color: #444;
	padding: 12px 18px;
	border-radius: 8px;
	transition: all 0.3s ease-in-out;
	background-color: #f1f1f1;
}

.sidebar ul li a:hover {
	background-color: #4e73df;
	color: white;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}
</style>
</head>
<body>
	<!-- Sidebar -->
	<div class="col-md-3">
		<div class="sidebar">
			<div class="profile-section">
				<img src="/uploads/<%=customer.getProfilePic()%>" alt="Profile Picture"
					class="profile-pic-main">
				<h2><%=customer.getFirstName()%> <%=customer.getLastName()%></h2>
			</div>
			<ul>
				<li><a href="Dashboard.jsp"><i class="bi bi-person-fill"></i> Dashboard</a></li>
				<li><a href="MyProfile.jsp"><i class="bi bi-person-fill"></i> My Profile</a></li>
				<li><a href="#"><i class="bi bi-bag-fill"></i> My Orders</a></li>
				<li><a href="#"><i class="bi bi-heart-fill"></i> Wishlist</a></li>
				<li><a href="#"><i class="bi bi-lock-fill"></i> Change Password</a></li>
				<li><a href="/EcommerceWebsite/CustomerLogout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
			</ul>
		</div>
	</div>
</body>
</html>
