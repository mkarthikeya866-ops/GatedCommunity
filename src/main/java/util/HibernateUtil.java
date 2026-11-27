
package util;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import models.Complaint;
import models.Resident;

public class HibernateUtil {

    private static SessionFactory sessionFactory;

    public static SessionFactory getSessionFactory() {

        if (sessionFactory == null) {

            Configuration cfg = new Configuration();

            // Load hibernate.cfg.xml
            cfg.configure("hibernate.cfg.xml");

            // Register entity classes
            cfg.addAnnotatedClass(Resident.class);
            cfg.addAnnotatedClass(Complaint.class);

            // Create SessionFactory
            sessionFactory = cfg.buildSessionFactory();

            System.out.println("Hibernate SessionFactory created successfully!");
        }

        return sessionFactory;
    }
}

