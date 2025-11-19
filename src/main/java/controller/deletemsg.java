package controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Contactus;
import services.ContactusServices;

@WebServlet("/deletemsg")
public class deletemsg extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public deletemsg() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String email = request.getParameter("email");

        if (email != null && !email.isEmpty()) {
            Contactus cs = new Contactus();
            cs.setEmail(email);

            ContactusServices serv = ContactusServices.getInstance();
            serv.delete(cs); 
        }

        // Forward to another servlet or JSP after deletion
        RequestDispatcher disp = request.getRequestDispatcher("ReadData"); 
        disp.forward(request, response);
    }
}