package com.tester;

import java.util.concurrent.AbstractExecutorService;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorCompletionService;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledThreadPoolExecutor;

import com.model.Driver;

public class Travel {
	
	public boolean isCarDriver(Driver driver) {
		String category= driver.getCategory();
		boolean result= category.equalsIgnoreCase("Car");
		
		return result;
	}
public String retrivebyDriverId(Driver[] drivers,int driverId) {
		for(Driver driver:drivers) {
			if(driver.getDriverId()==driverId) {
				return "Driver name is "+ driver.getDriverName()+" Belongs to the category"+driver.getCategory()+" Travelled :"+driver.getTotalDistance()+" Km so far";
			}
			
		}
	
		return "Not found";
		
	}
	public int retriveCountOfDriver(Driver[] drivers,String category) {
		int count=0;
		for(Driver driver:drivers) {
			if(driver.getCategory().equalsIgnoreCase(category)){
				count++;
			}
		}
		
		return count;
		
	}
	public Driver[] retriveDriver(Driver[] drivers,String category) {
		int count=0;
		for(Driver driver:drivers) {
			if(driver.getCategory().equalsIgnoreCase(category)){
				count++;
				
			}
		}
		Driver[] result= new Driver[count];
		int index=0;
		for(Driver driver:drivers) {
			if(driver.getCategory().equalsIgnoreCase(category)){
				result[index]=driver;
				index++;
				
				
			}
		}
		
		return result;
	}
   public Driver retrivemaxDistanceTravelledDriver(Driver[] drivers) {
	   Driver maxDriver= drivers[0];
	   for(Driver driver:drivers) {
		   if(driver.getTotalDistance()>maxDriver.getTotalDistance()) {
			   maxDriver=driver;
		   }
	   }
	   
	return maxDriver;
	   
   }
	
	
}
