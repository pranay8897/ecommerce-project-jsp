<%@page import="com.example.model.Feedback"%>
<%@page import="com.example.dao.FeedbackDAO"%>
<%@page import="com.example.dao.CustomerDAO"%>
<%@page import="com.example.model.Customers"%>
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
	<div class="wrapper">
		<jsp:include page="Menu.jsp"></jsp:include>
		<div class="main-content">
			<button class="btn btn-primary d-md-none float-end"
				id="sidebarToggle">
				<i class="fas fa-bars"></i>
			</button>
			<div class='container mt-2 d-flex flex-column align-items-center'>

				<h2 class="text-danger">Feedbacks Data</h2>
				<%
				FeedbackDAO dao = new FeedbackDAO();
				ArrayList<Feedback> feedList = dao.getAllFeedbacks();
				%>

				<table
					class='table table-bordered table-hover shadow mt-3'>
					<thead class="table-dark">
						<tr style="vertical-align: middle" class="text-center">
							<th>Actions</th>
							<th>Feedback Id</th>
							<th>Date</th>
							<th>Customer Id</th>
							<th>Customer Queries</th>
							<th>Feedback</th>
						</tr>
					</thead>
					<tbody>
						<%
						for (Feedback feed : feedList) {
						%>
						<tr style="vertical-align: middle">
							<td><A
								href="/EcommerceWebsite/Admin/EditFeedback?feedbackId=<%=feed.getFeedbackId()%>"
								class="btn btn-sm btn-info w-75 m-2">Edit</A> <!-- <A
								href="/EcommerceWebsite/Admin/DeleteFeedback?feedbackId=<%=feed.getFeedbackId()%>"
								class="btn btn-sm btn-danger w-75 m-2">Delete</A></td> -->
							<td><%=feed.getFeedbackId()%></td>
							<td><%=feed.getDate()%></td>
							<td><%=feed.getCustomerId()%></td>
							<td><%=feed.getCustomerQueries()%></td>
							<td><%=feed.getFeedback()%></td>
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
		<strong>Success!</strong> Customer was deleted.
	</div>
	<%
	} else if (res == 0) {
	%>
	<div
		class="alert alert-danger alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Failed!</strong> Customer not deleted.
	</div>
	<%
	} else if (res == 2) {
	%>
	<div
		class="alert alert-danger alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Failed!</strong> Customer not updated.
	</div>

	<%
	} else if (res == 3) {
	%>
	<div
		class="alert alert-success alert-dismissible position-fixed top-0 end-0 m-3"
		style="width: 400px; z-index: 9999;">
		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		<strong>Success!</strong> Customer was updated.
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