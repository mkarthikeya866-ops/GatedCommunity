import com.model.Driver;

public class Travel{
	public boolean isCarDriver(Driver driver) {
		String category= driver.getCategory();
		boolean result= category.equalsIgnoreCase("Car");
		
		return result;
		
		
		 
		
	}
	
}