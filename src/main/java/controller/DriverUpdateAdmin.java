package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Driver;
import services.adminServices;

@WebServlet("/DriverUpdateAdmin")
public class DriverUpdateAdmin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		Driver dr = new Driver();
		
		dr.setEmail(request.getParameter("email"));
		dr.setName(request.getParameter("name"));
		dr.setAge(request.getParameter("age"));
		dr.setNo(request.getParameter("no"));
		
		adminServices serv = adminServices.getInstance();
		serv.updatDriver(dr);
		
		RequestDispatcher dis = request.getRequestDispatcher("DriverUpdateAdmin.jsp");
		dis.forward(request, response);
		
	}

}
