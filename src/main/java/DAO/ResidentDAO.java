package DAO;
import org.apache.jasper.tagplugins.jstl.core.Catch;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import models.Resident;

import util.HibernateUtil;

public class ResidentDAO {
	
	public void saveResident(Resident resident) {
		Transaction ts = null;
		try(Session session = HibernateUtil.getSessionFactory().openSession()){
			ts = session.beginTransaction();
			session.persist(resident);
			ts.commit();
		}
		catch(Exception e) {
			if(ts!=null&&ts.isActive()) {
				ts.rollback();
			}
			e.printStackTrace();
		}
		
	}
	
	public Resident getResident(String email) {
		try(Session session = HibernateUtil.getSessionFactory().openSession()){
			Resident resident = session.createQuery("from  Resident where email=:email",Resident.class)
			.setParameter("email", email).uniqueResult();
			return resident;
			
		}
		catch(Exception e){
			e.printStackTrace();
			return null;
			
		}
	}
}