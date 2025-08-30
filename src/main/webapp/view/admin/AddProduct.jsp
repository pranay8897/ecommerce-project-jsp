<%@page import="com.example.model.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<jsp:include page="Headers.jsp" />
</head>
<body>
		<jsp:include page="Menu.jsp"></jsp:include>

	<div class="container mt-5 card">
		<A href="ViewProducts.jsp" class="btn btn-sm btn-primary"
			style="width: 200px">ViewProducts</A>

		<%
		if (request.getParameter("res") != null) {
			int res = Integer.parseInt(request.getParameter("res"));
			if (res == 1) {
		%>
		<div class="alert alert-success">
			<strong>Success!</strong> Product Added.
		</div>

		<%
		} else if (res == 0) {
		%>
		<div class="alert alert-danger">
			<strong>Failed!</strong> Product Not Added.
		</div>
		<%
		}
		}
		%>
		<center>
			<h2 class="mb-4 text-danger">product Details</h2>
		</center>
		<form action="/EcommerceWebsite/AddProduct" method="POST" enctype="multipart/form-data">
			<div class="mb-3">
				<label for="productCode" class="form-label">ProductCode</label> <input
					type="number" class="form-control" id="productCode" name="productCode" required>
			</div>

			<div class="col-md-6 mb-3">
				<label for="categoryName" class="form-label">CategoryName</label> <select
					class="form-select" id="categoryName" name="categoryName" required>
					<option value="" selected disabled>Select Category</option>
					<%
					CategoryDAO dao = new CategoryDAO();
					ArrayList<Category> catList = dao.getAllCategories();
					for (Category category : catList) {
					%>
					<option value="<%=category.getCategoryName()%>"><%=category.getCategoryName()%></option>
					<%
					}
					%>
				</select>
			</div>

			<div class="mb-3">
				<label for="productName" class="form-label">ProductName</label> <input
					type="text" class="form-control" id="productName"
					name="productName" required>
			</div>

			<div class="mb-3">
				<label for="description" class="form-label">Description</label> <input
					type="text" class="form-control" id="description"
					name="description" required>
			</div>

			<div class="mb-3">
				<label for="discount" class="form-label">Discount</label> <input
					type="number" class="form-control" id="discount"
					name="discount" required>
			</div>

			<div class="mb-3">
				<label for="cost" class="form-label">Cost</label> <input
					type="number" class="form-control" id="cost"
					name="cost" required>
			</div>

			<div class="mb-3">
				<label for="productImage1" class="form-label">ProductImage1</label> <input
					type="file" class="form-control" id="productImage1"
					name="productImage1" required>
			</div>

			<div class="mb-3">
				<label for="productImage2" class="form-label">ProductImage2</label> <input
					type="file" class="form-control" id="productImage2"
					name="productImage2" required>
			</div>

			<div class="mb-3">
				<label for="productImage3" class="form-label">ProductImage3</label> <input
					type="file" class="form-control" id="productImage3"
					name="productImage3" required>
			</div>

			<button type="submit" class="btn btn-primary">Submit</button>

		</form>
	</div>


</body>
</html>