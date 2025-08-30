<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <jsp:include page="Headers.jsp"/>
</head>
<body>
		<jsp:include page="Menu.jsp"></jsp:include>

  <div class="container mt-5 card">
    <!-- <A href="ViewEmployees.jsp" class="btn btn-sm btn-primary" style="width:200px">View Employees</A>-->
     <%
     
      	if(request.getParameter("res")!=null){
      		int res=Integer.parseInt(request.getParameter("res"));
      		if(res==1){
      			%>
      			<div class="alert alert-success">
				  <strong>Success!</strong> Product Added.
				</div>
      			
      			<%
      		}else if(res==0){
      			%>
      			<div class="alert alert-danger">
				  <strong>Failed!</strong> Product Not Added.
				</div>
      			<%
      		}
      	}
      
      
      %>
    <center><h2 class="mb-4 text-danger">Category</h2></center>
    <form action="/EcommerceWebsite/AddCategory" method="POST" enctype="multipart/form-data">
      <div class="mb-3">
        <label for="categoryId" class="form-label">CategoryId</label>
        <input type="number" class="form-control" id="categoryId" name="categoryId" required>
      </div>

      <div class="mb-3">
        <label for="categoryName" class="form-label">CategoryName</label>
        <input type="text" class="form-control" id="categoryName" name="categoryName" required>
      </div>

      <div class="mb-3">
        <label for="categoryImage" class="form-label">CategoryImage</label>
        <input type="file" class="form-control" id="categoryImage" name="categoryImage" required>
      </div>

      <button type="submit" class="btn btn-primary">Submit</button>
     
    </form>
  </div>

  
</body>
</html>