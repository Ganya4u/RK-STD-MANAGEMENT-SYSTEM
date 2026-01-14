package com.stud.controllers;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.stud.conn.Connection_Pool;


@WebServlet("/AddStudent")
public class AddStudent extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		// read the data
		String username = req.getParameter("name");
		String email = req.getParameter("email");
		String course = req.getParameter("course");
		String phone = req.getParameter("phone");
		
		
		Connection con = null;
		
		
		
		
		
		try {
			// get conn
			 con = Connection_Pool.giveConnection();
		
			String insert = "INSERT INTO students (name, email,course,phone) VALUES (?, ?, ?, ?)";
			PreparedStatement stm = con.prepareStatement(insert);
			stm.setString(1, username);
			stm.setString(2, email.trim());  // trim to remove accidental spaces
			stm.setString(3, course);    // store course as string
			stm.setString(4, phone);
			
			System.out.println("ok");
			
			int res = stm.executeUpdate();
			
			System.out.print(res);
			
			resp.sendRedirect(
		            req.getContextPath() + "/index.jsp?succ=Student+Added+Successfully+!"
		        );
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			
			 resp.sendRedirect(
			            req.getContextPath() + "/index.jsp?err=Failed+To+Add+Student+.+Already+Exist+!"
			        );
		}finally {
		    if (con != null) {
		        Connection_Pool.submitConnection(con);
		    }
		
		
		
	}

	

	}
}
