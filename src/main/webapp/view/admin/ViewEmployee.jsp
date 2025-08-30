<%@page import="com.example.model.Employees"%>
<%@page import="com.example.dao.EmployeeDAO"%>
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

				<h2 class="text-danger">Employees Data</h2>
				<%
				EmployeeDAO dao = new EmployeeDAO();
				ArrayList<Employees> empList = dao.getAllEmployees();
				%>

				<table
					class='table table-bordered table-hover shadow mt-3'>
					<thead class="table-dark">
						<tr style="vertical-align: middle" class="text-center">
							<th>Actions</th>
							<th>Employee id</th>
							<th>First name</th>
							<th>Last name</th>
							<th>Gender</th>
							<th>Mobile</th>
							<th>Email</th>
							<th>Designation</th>
							<th>Salary</th>
							<th>Password</th>
							<th>Employee pic</th>

						</tr>
					</thead>
					<tbody>
						<%
						for (Employees emp : empList) {
						%>
						<tr style="vertical-align: middle">
							<td><A
								href="/EcommerceWebsite/Admin/EditEmployee?employeeId=<%=emp.getEmployeeId()%>"
								class="btn btn-sm btn-info w-75 m-2">Edit</A> <A
								href="/EcommerceWebsite/Admin/DeleteEmployee?employeeId=<%=emp.getEmployeeId()%>"
								class="btn btn-sm btn-danger w-75 m-2">Delete</A></td>
							<td><%=emp.getEmployeeId()%></td>
							<td><%=emp.getFirstName()%></td>
							<td><%=emp.getLastName()%></td>
							<td><%=emp.getGender()%></td>
							<td><%=emp.getMobile()%></td>
							<td><%=emp.getEmail()%></td>
							<td><%=emp.getDesignation()%></td>
							<td><%=emp.getSalary()%></td>
							<td><%=emp.getPassword()%></td>
							<td><A
								href="/EcommerceWebsite/view/admin/UpdateEmployeePic.jsp?employeeId=<%=emp.getEmployeeId()%>"><img
									src='/uploads/<%=emp.getEmployeePic()%>' width='100px'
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
		<strong>Success!</strong> Employee was deleted.
	</div>
	<%
	} else if (res == 0) {
	%>
	<div
		class="alert alert-danger alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Failed!</strong> Employee not deleted.
	</div>
	<%
	} else if (res == 2) {
	%>
	<div
		class="alert alert-danger alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Failed!</strong> Employee not updated.
	</div>

	<%
	} else if (res == 3) {
	%>
	<div
		class="alert alert-success alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Success!</strong> Employee was updated.
	</div>
	<%
	} else if (res == 4){
	%>
	<div
		class="alert alert-success alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Success!</strong> Employee Pic was updated.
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