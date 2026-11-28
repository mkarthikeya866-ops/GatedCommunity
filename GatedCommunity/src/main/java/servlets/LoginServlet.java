package servlets;

import java.io.IOException;

import DAO.ResidentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Resident;

@WebServlet("/login")
public class LoginServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		
		ResidentDAO dao = new ResidentDAO();
		Resident resident = dao.isValid(username, password);
		if(resident!=null) {
			HttpSession session = req.getSession(true);
		    session.setAttribute("username", username);
		    session.setAttribute("userId", resident.getId());
		    session.setAttribute("email", resident.getEmail());
		    session.setAttribute("fullName", resident.getFullname());
		    session.setAttribute("role", resident.getRole());
		    session.setAttribute("phone", resident.getPhone());
		    
		    if(resident.getRole().equals("owner")) {
		    	resp.sendRedirect("ownerdashboard.jsp");
		    }
		    else {
		    	resp.sendRedirect("userdashboard.jsp");
		    }
		}
		else {
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
	}

}
