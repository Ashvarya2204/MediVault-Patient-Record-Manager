/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class Registeras extends HttpServlet 
{
   public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
         response.sendRedirect("Login.jsp");
    }
   public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
   {
            String registeras = request.getParameter("registeras");
            if(registeras.equals("patient"))
             response.sendRedirect("Patent_Registration.jsp");
            else
             response.sendRedirect("Doctor_Registration.jsp");
   }
   
}
