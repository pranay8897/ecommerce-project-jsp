<%@page import="com.example.dao.ProductDAO"%>
<%@page import="com.example.model.Product"%>
<%@page import="com.example.model.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<jsp:include page="Headers.jsp"></jsp:include>
<style>
@keyframes slideInOutRight {
  0% {
    opacity: 0;
    transform: translateX(100%);
  }
  10% {
    opacity: 1;
    transform: translateX(0);
  }
  80% {
    opacity: 1;
    transform: translateX(0);
  }
  100% {
    opacity: 0;
    transform: translateX(100%);
  }
}

.alert {
  animation: slideInOutRight 3s ease forwards;
}

</style>
</head>
<body>
		<jsp:include page="Menu.jsp"></jsp:include>

	<div class="wrapper">
		<div class="main-content">
			<button class="btn btn-primary d-md-none float-end"
				id="sidebarToggle">
				<i class="fas fa-bars"></i>
			</button>
			<div class='container mt-2 d-flex flex-column align-items-center'>

				<h2 class="text-danger">Products Data</h2>
				<%
				ProductDAO dao = new ProductDAO();
				ArrayList<Product> prodList = dao.getAllProducts();
				%>

				<table
					class='table table-bordered table-hover shadow mt-3'>
					<thead class="table-dark">
						<tr style="vertical-align: middle" class="text-center">
							<th>Actions</TH>
							<th>Product Code</th>
							<th>Category Name</th>
							<th>Product Name</th>
							<th>Description</th>
							<th>Discount</th>
							<th>Cost</th>
							<th>Product image 1</th>
							<th>Product image 2</th>
							<th>Product image 3</th>
						</tr>
					</thead>
					<tbody>
						<%
						for (Product prod : prodList) {
						%>
						<tr style="vertical-align: middle">
							<td><A
								href="/EcommerceWebsite/Admin/EditProduct?productCode=<%=prod.getProductCode()%>"
								class="btn btn-sm btn-info w-75 m-2">Edit</A> <A
								href="/EcommerceWebsite/Admin/DeleteProduct?productCode=<%=prod.getProductCode()%>"
								class="btn btn-sm btn-danger w-75 m-2">Delete</A></td>
							<td><%=prod.getProductCode()%></td>
							<td><%=prod.getCategoryName()%></td>
							<td><%=prod.getProductName()%></td>
							<td><%=prod.getDescription()%></td>
							<td><%=prod.getDiscount()%> %</td>
							<td><%=prod.getCost()%></td>
							<td><A
								href="/EcommerceWebsite/view/admin/UpdateProductImage.jsp?productCode=<%=prod.getProductCode()%>&productImageName=productImage1"><img
									src='/uploads/<%=prod.getProductImage1()%>' width='100px'
									height='100px' class='rounded-circle'></A></td>
							<td><A
								href="/EcommerceWebsite/view/admin/UpdateProductImage.jsp?productCode=<%=prod.getProductCode()%>&productImageName=productImage2"><img
									src='/uploads/<%=prod.getProductImage2()%>' width='100px'
									height='100px' class='rounded-circle'></A></td>
							<td><A
								href="/EcommerceWebsite/view/admin/UpdateProductImage.jsp?productCode=<%=prod.getProductCode()%>&productImageName=productImage3"><img
									src='/uploads/<%=prod.getProductImage3()%>' width='100px'
									height='100px' class='rounded-circle'></A></td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>
		</div>
	</div>



	<%
	if (request.getParameter("res") != null) {
		int res = Integer.parseInt(request.getParameter("res"));
		if (res == 1) {
	%>
	<div
		class="alert alert-success alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Success!</strong> Product was deleted.
	</div>
	<%
	} else if (res == 0) {
	%>
	<div
		class="alert alert-danger alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Failed!</strong> Product not deleted.
	</div>
	<%
	} else if (res == 2) {
	%>
	<div
		class="alert alert-danger alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Failed!</strong> Product not updated.
	</div>

	<%
	} else if (res == 3) {
	%>
	<div
		class="alert alert-success alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Success!</strong> Product was updated.
	</div>
	<%
	}
	}
	%>
	<script type="text/javascript">
		// Sidebar toggle (as before)
		document.getElementById('sidebarToggle').addEventListener(
				'click',
				function() {
					document.querySelector('.sidebar').classList
							.toggle('active');
					document.querySelector('.main-content').classList
							.toggle('active');
				});
	</script>
</body>
</html>