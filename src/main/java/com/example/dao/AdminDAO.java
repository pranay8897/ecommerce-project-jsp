package com.example.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.example.dbutil.DBConnection;
import com.example.model.Admin;

public class AdminDAO {
	public Admin loginValidate(Admin admin) {
		
		try {
			// step1
			Connection conn = DBConnection.getConnection();
				if(conn == null){
					System.out.println("DBError: ");
					return null;
				}

			// Step3
			String selectQuery = "select * from admin where username=? and password=? and role=?";
			PreparedStatement pst = conn.prepareStatement(selectQuery);
			pst.setString(1, admin.getUsername());
			pst.setString(2, admin.getPassword());
			pst.setString(3, admin.getrole());
			
			ResultSet rs = pst.executeQuery();
			
			if(rs.next()) {  //user found
				
				return admin;
				
			}			
			
			pst.close();
			conn.close();
			
			
		}catch(Exception ee) {
			System.out.println("Error: " + ee);
		}
		
		return null;
	}
}
