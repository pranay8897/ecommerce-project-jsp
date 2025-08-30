package com.example.controller.category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.PrintWriter;

import com.example.model.Category;
import com.example.dao.CategoryDAO;
import com.example.dbutil.GlobalVariables;

@WebServlet("/AddCategory")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
maxFileSize = 1024 * 1024 * 10, // 10 MB
maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class AddCategory extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddCategory() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter pw = response.getWriter();

        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        String categoryName = request.getParameter("categoryName");
        Part filePart = request.getPart("categoryImage");

		// Generate a unique file name or use the original file name
		String fileName = java.util.UUID.randomUUID().toString() + "_" + filePart.getSubmittedFileName();

		//   String uploadPath = "C:\\uploads\\";
		String uploadPath = GlobalVariables.uploadpath;
	    filePart.write(uploadPath + fileName);


        // Create and populate category object
        Category category = new Category();
        category.setCategoryId(categoryId);
        category.setCategoryName(categoryName);
        category.setCategoryImage(fileName);

        // Save using DAO
        CategoryDAO dao = new CategoryDAO();
        int result = dao.addcategory(category); // method name should start with lowercase by convention

        // Redirect with result flag
        response.sendRedirect("/EcommerceWebsite/view/admin/AddCategory.jsp?res=" + result);
    }
}
