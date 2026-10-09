package com.tester;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import com.model.Driver;

public class Test {
	public static void main(String[] args) {
		Driver driver1 = new Driver("Auto",1,"Hari",300.00);
		System.out.println(driver1);
		Travel t1 = new Travel();
		System.out.println(t1.isCarDriver(driver1));
		
		Driver[] drivers= new Driver[4];
		drivers[0]= new Driver("Auto",2,"Fayaz",250.00);
		drivers[1]= new Driver("Car",3,"Raju",200.00);
		drivers[2]= new Driver("Car",4,"Ramesh",150.00);
		drivers[3]= new Driver("Lorry",5,"Ramya",100.00);
		 
		String message=t1.retrivebyDriverId(drivers,2);
		System.out.println(message);
		
		int abc=t1.retriveCountOfDriver(drivers, "Auto");
		System.out.println(abc);
		
		
		Driver[] resultdrivers=t1.retriveDriver(drivers,"car");
		for(Driver driver:resultdrivers) {
			System.out.println(driver);
		}
		System.out.println();
			Driver driver =t1.retrivemaxDistanceTravelledDriver(drivers);
			System.out.println(driver);
			
		
		
	}

}
