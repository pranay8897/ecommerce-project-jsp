package com.example.controller.home;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.example.dao.AdminDAO;
import com.example.dao.CustomerDAO;
import com.example.model.Admin;
import com.example.model.Customers;

/**
 * Servlet implementation class CustomerLoginValidate
 */
@WebServlet("/CustomerLoginValidate")
public class CustomerLoginValidate extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CustomerLoginValidate() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String emailId = request.getParameter("emailId");
		String password = request.getParameter("password");
		
		Customers customer = new Customers();
		customer.setEmailId(emailId);
		customer.setPassword(password);
		
		CustomerDAO dao = new CustomerDAO();
		Customers customer_new = dao.loginValidate(customer);
		
		if(customer_new == null) {  //user not found
			response.sendRedirect("/EcommerceWebsite/view/admin/CustomerLogin.jsp?res=0");
		}else { //found
			HttpSession session = request.getSession();
			session.setAttribute("customer", customer_new);
			response.sendRedirect("/EcommerceWebsite/view/admin/Dashboard.jsp");
		}
		
	}

}