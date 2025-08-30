<%@page import="com.example.model.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.example.dao.CategoryDAO"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Categories</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
		<jsp:include page="Menu.jsp"></jsp:include>


<div class="container mt-5">
    <h2 class="mb-4">Category List</h2>
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>Actions</th>
                <th>CategoryId</th>
                <th>CategoryName</th>
                <th>CategoryImage</th>
            </tr>
        </thead>
        <tbody>
            <%
                // Assume you have a List<Category> in request scope
               CategoryDAO dao = new CategoryDAO();
				ArrayList<Category> catList = dao.getAllCategories();
				for (Category cat : catList) {
					%>
					<tr>
						<td><A
							href="/EcommerceWebsite/Admin/EditCategory?categoryId=<%=cat.getCategoryId()%>"
							class="btn btn-sm btn-info">Edit</A> <A
							href="/EcommerceWebsite/Admin/DeleteCategory?categoryId=<%=cat.getCategoryId()%>"
							class="btn btn-sm btn-danger">Delete</A></td>
						<td><%=cat.getCategoryId()%></td>
						<td><%=cat.getCategoryName()%></td>
						<td><A
								href="/EcommerceWebsite/view/admin/UpdateCategoryImage.jsp?categoryId=<%=cat.getCategoryId()%>&categoryImageName=categoryImage1"><img
									src='/uploads/<%=cat.getCategoryImage()%>' width='100px'
									height='100px' class='rounded-circle'></A></td>
					</tr>
					<%
					}
               
            %>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
