package com.example.controller.customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.example.dao.CustomerDAO;
import com.example.dao.ProductDAO;

/**
 * Servlet implementation class DeleteCustomer
 */
@WebServlet("/Admin/DeleteCustomer")
public class DeleteCustomer extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteCustomer() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
		
		int customerId = Integer.parseInt(request.getParameter("customerId"));

		CustomerDAO dao = new CustomerDAO();
		boolean flag = dao.deleteCustomerByCustomerId(customerId);
		if (flag == true) {
			response.sendRedirect("/EcommerceWebsite/view/admin/ViewCustomer.jsp?res=1");
		} else {
			response.sendRedirect("/EcommerceWebsite/view/admin/ViewCustomer.jsp?res=0");
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
