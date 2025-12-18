package car.rentals.dao;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import car.rental.models.LocationModel;
import car.rental.models.ManagerModel;
import car.rentals.databaseconnection.DBCon;

public class ManagerDao {
	public String addManager(ManagerModel managerModel) {
		try {
			Connection con = DBCon.getConnection();
			Statement st = con.createStatement();

			int a = st.executeUpdate("insert into Manager(ManagerName,Email,Phone,Password) values('"
					+ managerModel.getManagerName() + "','" + managerModel.getEmail() + "','" + managerModel.getPhone()
					+ "','" + managerModel.getPassword() + "')");
			return "Manager Details Added Successfully";
		} catch (Exception e) {
			System.out.println();
			return "Fails To Add Manager";
		}
	}
	public List<ManagerModel> viewManagers(){
		List<ManagerModel> managerlist= new ArrayList<ManagerModel>();
		try {
			Connection con = DBCon.getConnection();
			Statement st = con.createStatement();
			
			ResultSet rs=st.executeQuery("select * from Manager");
			while(rs.next()) {
				ManagerModel managerModel = new ManagerModel();
				
				managerModel.setManagerName(rs.getString("ManagerName"));
				managerModel.setEmail(rs.getString("Email"));
				managerModel.setPhone(rs.getString("Phone"));
				managerModel.setPassword(rs.getString("password"));
				
				managerlist.add(managerModel); 
				
			}
			
		}catch(Exception e) {
			System.out.println(e);
		}
		return managerlist;
	}
}
