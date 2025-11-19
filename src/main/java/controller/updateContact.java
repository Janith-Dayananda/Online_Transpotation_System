package controller;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Contactus;
import services.ContactusServices;

@WebServlet("/updateContact")
public class updateContact extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public updateContact() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Read form inputs
        String email = request.getParameter("email");
        String name = request.getParameter("name");
        String msg = request.getParameter("msg");
        String dateStr = request.getParameter("date");

        try {
            Date date = Date.valueOf(dateStr); // Converts from yyyy-MM-dd

            
            Contactus cs = new Contactus();
            cs.setEmail(email);
            cs.setName(name);
            cs.setMsg(msg);
            cs.setDate(date);

            // Update using service
            ContactusServices serv = ContactusServices.getInstance();
            serv.update(cs); 

            // Forward after successful update
            RequestDispatcher dis = request.getRequestDispatcher("ReadData");
            dis.forward(request, response);

        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Invalid date format. Please use YYYY-MM-DD.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}