package com.example.controller.product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.PrintWriter;

import com.example.dao.ProductDAO;
import com.example.dbutil.GlobalVariables;
import com.example.model.Product;



/**
 * Servlet implementation class AddEmployee
 */
@WebServlet("/AddProduct")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
maxFileSize = 1024 * 1024 * 10, // 10 MB
maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class AddProduct extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddProduct() {
        super();
        // TODO Auto-generated constructor stub
    }
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		response.setContentType("text/html");
		PrintWriter pw = response.getWriter();
		
		int productCode = Integer.parseInt(request.getParameter("productCode"));
		String categoryName = request.getParameter("categoryName");
		String productName = request.getParameter("productName");
		String description = request.getParameter("description");
		int discount = Integer.parseInt(request.getParameter("discount"));
		int cost = Integer.parseInt(request.getParameter("cost"));
		
		// image upload
				/* Receive file uploaded to the Servlet from the HTML5 form */
				Part filePart1 = request.getPart("productImage1");
				Part filePart2 = request.getPart("productImage2");
				Part filePart3 = request.getPart("productImage3");

				// Generate a unique file name or use the original file name
				String fileName1 = java.util.UUID.randomUUID().toString() + "_" + filePart1.getSubmittedFileName();
				String fileName2 = java.util.UUID.randomUUID().toString() + "_" + filePart2.getSubmittedFileName();
				String fileName3 = java.util.UUID.randomUUID().toString() + "_" + filePart3.getSubmittedFileName();

			//	String uploadPath = "C:\\uploads\\";
				String uploadPath = GlobalVariables.uploadpath;

			    filePart1.write(uploadPath + fileName1);
			    filePart2.write(uploadPath + fileName2);
			    filePart3.write(uploadPath + fileName3);
		
		// insert into product table
		Product product = new Product();
		product.setProductCode(productCode);
		product.setCategoryName(categoryName);
		product.setProductName(productName);
		product.setDescription(description);
		product.setDiscount(discount);
		product.setCost(cost);
		product.setProductImage1(fileName1);
		product.setProductImage2(fileName2);
		product.setProductImage3(fileName3);

		
		ProductDAO dao = new ProductDAO();
		int n = dao.addProduct(product);
		
		response.sendRedirect("/EcommerceWebsite/view/admin/AddProduct.jsp?res=" + n);
		
	
	}

}