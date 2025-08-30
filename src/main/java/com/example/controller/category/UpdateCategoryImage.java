package com.example.controller.category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;

import com.example.dao.CategoryDAO;
import com.example.dao.EmployeeDAO;
import com.example.dbutil.GlobalVariables;

/**
 * Servlet implementation class UpdateCategoryImage
 */
@WebServlet("/Admin/UpdateCategoryImage")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
maxFileSize = 1024 * 1024 * 10, // 10 MB
maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class UpdateCategoryImage extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateCategoryImage() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		int categoryId = Integer.parseInt(request.getParameter("categoryId"));

		// image upload
		/* Receive file uploaded to the Servlet from the HTML5 form */
		Part filePart = request.getPart("categoryImage");

		// Generate a unique file name or use the original file name
		String fileName = java.util.UUID.randomUUID().toString() + "_" + filePart.getSubmittedFileName();
		//String uploadPath = "C:\\uploads\\";
		String uploadPath = GlobalVariables.uploadpath;

		filePart.write(uploadPath + fileName);

		// update picname in db
		CategoryDAO dao = new CategoryDAO();
		dao.updatecategoryImageByCategoryId(categoryId, fileName);
		response.sendRedirect("/EcommerceWebsite/view/admin/ViewCategories.jsp?res=4");
	}

}