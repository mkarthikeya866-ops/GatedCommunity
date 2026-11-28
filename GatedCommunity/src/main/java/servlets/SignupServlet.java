package servlets;

import java.io.IOException;

import DAO.ResidentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import models.Resident;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {
	
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	// TODO Auto-generated method stub
	String username = req.getParameter("username");
	String password = req.getParameter("password");
	String email = req.getParameter("email");
	String fullName = req.getParameter("fullname");
	String phone = req.getParameter("phone");
	Resident resident = new Resident();
	resident.setUsername(username);
	resident.setPassword(password);
	resident.setEmail(email);
	resident.setFullname(fullName);
	resident.setRole("user");
	resident.setPhone(phone);
	ResidentDAO dao = new ResidentDAO();
	dao.saveResident(resident);
	req.getRequestDispatcher("index.jsp").forward(req, resp);
}

}
