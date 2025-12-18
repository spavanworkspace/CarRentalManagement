package car.rentals.databaseconnection;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBCon {
	public static Connection con;
	public static Connection  getConnection() {
		if(con==null) {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				con= DriverManager.getConnection("jdbc:mysql://localhost:3306/carrentals", "root", "Qwert!2345");
			}catch(Exception e) {
				System.out.println(e);
				return null;
			}
	}
		return con;
   }
}
