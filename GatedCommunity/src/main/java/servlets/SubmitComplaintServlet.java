package servlets;

import java.io.IOException;
import java.time.LocalDateTime;

import com.google.protobuf.Timestamp;

import DAO.ComplaintDAO;
import DAO.ResidentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Complaint;
import models.Resident;

@WebServlet("/submitComplaintServlet")
public class SubmitComplaintServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null) {
		    resp.sendRedirect("index.jsp");
		    return;
		}

		String fullName = req.getParameter("fullName");
		String email = req.getParameter("email");
		String phone = req.getParameter("phone");
		String category = req.getParameter("category");
		String subject = req.getParameter("subject");
		String description = req.getParameter("description");
		ResidentDAO dao = new ResidentDAO();
		Resident resident = dao.getResident(email);
		if(resident != null) {
			int id = resident.getId();
			Complaint complaint = new Complaint();
			complaint.setUserId(id);
			complaint.setCategory(category);
			complaint.setSubject(subject);
			complaint.setDescription(description);
			complaint.setCreatedAt(LocalDateTime.now());
			ComplaintDAO Cdao = new ComplaintDAO();
			Cdao.saveComplaint(complaint);
			req.getRequestDispatcher("userdashboard.jsp").forward(req, resp);
		}
		else {
			req.getRequestDispatcher("submitComplaint.jsp").forward(req, resp);
		}
	}

}
