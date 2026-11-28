package DAO;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import models.Complaint;
import util.HibernateUtil;

public class ComplaintDAO {
	public void saveComplaint(Complaint complaint) {
	    Transaction ts = null;
	    Session session = null;
	    try {
	        session = HibernateUtil.getSessionFactory().openSession();
	        ts = session.beginTransaction();
	        session.persist(complaint);
	        ts.commit();
	    } catch (Exception e) {
	        if (ts != null && ts.isActive()) {  // safer check
	            try {
	                ts.rollback();
	            } catch (Exception rollbackEx) {
	                rollbackEx.printStackTrace();
	            }
	        }
	        e.printStackTrace();
	    } finally {
	        if (session != null && session.isOpen()) {
	            session.close();
	        }
	    }
	}
	public List<Complaint> getComplaints(int userId, String status){
	    try(Session session = HibernateUtil.getSessionFactory().openSession()){
	        List<Complaint> list = session.createQuery("From Complaint Where userId=:userId And status=:status", Complaint.class)
	            .setParameter("userId", userId)
	            .setParameter("status", status)
	            .list();
	        return list;
	    } catch(Exception e) {
	        e.printStackTrace();
	        return new ArrayList<>();  // return empty list instead of null
	    }
	}

	public List<Complaint> getComplaintAllUsers(){
	    try(Session session = HibernateUtil.getSessionFactory().openSession()){
	        List<Complaint> list = session.createQuery("From Complaint", Complaint.class).list();
	        System.out.println("DAO: Number of complaints fetched = " + list.size());
	        return list;
	    } catch(Exception e) {
	        e.printStackTrace();
	        return new ArrayList<>();
	    }
	}


	public void updateStatus(int complaintId, String status) {
		Transaction ts = null;
		try(Session session = HibernateUtil.getSessionFactory().openSession()){
			ts = session.beginTransaction();
			Complaint complaint = session.find(Complaint.class, complaintId);
	        if (complaint != null) {
	            complaint.setStatus(status);
	            session.merge(complaint);
	        }
			ts.commit();
		}
		catch (Exception e) {
	        if (ts != null) {
	            ts.rollback();
	        }
	        e.printStackTrace();
	    }
	}

	// Delete a complaint by ID — only the owning user should be allowed to call this
	public void deleteComplaint(int complaintId) {
		Transaction ts = null;
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			ts = session.beginTransaction();
			Complaint complaint = session.find(Complaint.class, complaintId);
			if (complaint != null) {
				session.remove(complaint);
			}
			ts.commit();
		} catch (Exception e) {
			if (ts != null) ts.rollback();
			e.printStackTrace();
		}
	}

	// Fetch a single complaint by ID (used to verify ownership before deleting)
	public Complaint getComplaintById(int complaintId) {
		try (Session session = HibernateUtil.getSessionFactory().openSession()) {
			return session.find(Complaint.class, complaintId);
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
	}
}
