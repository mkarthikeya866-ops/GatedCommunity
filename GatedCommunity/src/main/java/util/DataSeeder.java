package util;

import org.apache.catalina.startup.Tomcat.ExistingStandardWrapper;

import DAO.ResidentDAO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import models.Resident;
@WebListener  //permanent fixing of the admin
public class DataSeeder implements ServletContextListener {
	
	public void contextInitialized(ServletContextEvent sce) {
		
		ResidentDAO dao = new ResidentDAO();
		//only insert the owner if no account with this email exists yet
		Resident existing = dao.getResident("admin@kapstone.com");
		
		if(existing == null) {
			Resident owner = new Resident(
			"admin", //username
			"admin123",//pass
			"admin@kapstone.com",//email
			"Admin Owner",//full-name
			"owner",//role
			"7794941601"//mob
			);
			dao.saveResident(owner);
			System.out.println("[DataSeeder] Default owner account created: username=admin@kapstone.com,password=admin123");
		}
		else {
			System.out.println("[DataSeeder] Owner account already exists, skipping seed.");
        }
		}
	@Override
	public void contextDestroyed(ServletContextEvent sce) {
		//nothing to clean up
	}

	}


