package com.stud.controllers;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.stud.conn.Connection_Pool;
import com.stud.controllers.models.Student;

@WebServlet("/ListStudents")
public class ListStudents extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    	
    	 ArrayList<Student> studentList = new ArrayList<>();
         Connection con = null;
         
        
         try {
        	 con = Connection_Pool.giveConnection();
        	 String sql = "SELECT name, phone FROM students ORDER BY name";
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			 while (rs.next()) {
	                String name = rs.getString("name");
	                String phone = rs.getString("phone");
	                studentList.add(new Student(name, phone));
	            }
			 req.setAttribute("students", studentList);
	            req.getRequestDispatcher("viewStds.jsp").forward(req, resp);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			resp.getWriter().println("Error fetching students");
		}finally {
            if (con != null) {
                Connection_Pool.submitConnection(con);
            }
        }
         
         
    }

}
