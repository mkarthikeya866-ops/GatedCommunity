
package DAO;

import org.hibernate.Session;
import org.hibernate.Transaction;

import models.Resident;
import util.HibernateUtil;

public class ResidentDAO {
	public void saveResident(Resident resident) {

	    Transaction ts = null;

	    try (Session session = HibernateUtil.getSessionFactory().openSession()) {

	        ts = session.beginTransaction();

	        System.out.println("Username: " + resident.getUsername());
	        System.out.println("Email: " + resident.getEmail());
	        System.out.println("Fullname: " + resident.getFullname());
	        System.out.println("Role: " + resident.getRole());
	        System.out.println("Phone: " + resident.getPhone());

	        session.persist(resident);

	        System.out.println("Persist executed!");

	        ts.commit();

	        System.out.println("COMMIT SUCCESSFUL!");

	    } catch (Exception e) {

	        System.out.println("REGISTRATION FAILED!");
	        e.printStackTrace();

	        if (ts != null && ts.isActive()) {
	            try {
	                ts.rollback();
	            } catch (Exception rollbackError) {
	                rollbackError.printStackTrace();
	            }
	        }
	    }
	}

    public Resident getResident(String email) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.createQuery(
                "FROM Resident WHERE email = :email",
                Resident.class
            )
            .setParameter("email", email)
            .uniqueResult();

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public Resident isValid(String username, String password) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.createQuery(
                "FROM Resident WHERE username = :username AND password = :password",
                Resident.class
            )
            .setParameter("username", username)
            .setParameter("password", password)
            .uniqueResult();

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
