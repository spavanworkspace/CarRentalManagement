package car.rentals.dao;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import car.rental.models.LocationModel;
import car.rentals.databaseconnection.DBCon;

public class LocationDao {

	public String addLocation(LocationModel locationModel) {
		try {
			Connection con = DBCon.getConnection();
			Statement st = con.createStatement();

			int a = st.executeUpdate("insert into Location(LocationName,Address,Latitude,Longitude) values('"
					+ locationModel.getLocationName() + "','" + locationModel.getAddress() + "','"
					+ locationModel.getLatitude() + "','"+locationModel.getLongitude()+"')");
			return "Location Details Added Successfully";
		} catch (Exception e) {
			System.out.println();
			return "Fails To Added Location";
		}
	}
	public List<LocationModel> viewLocations(){
		List<LocationModel> locationList = new ArrayList<LocationModel>();
		try {
			Connection con = DBCon.getConnection();
			Statement st = con.createStatement();
			
			ResultSet rs=st.executeQuery("select * from Location");
			
			while(rs.next()) {
				LocationModel locationModel = new LocationModel();
							
				locationModel.setLocationName(rs.getString("LocationName"));
				locationModel.setLatitude(rs.getString("Latitude"));
				locationModel.setLongitude(rs.getString("Longitude"));
				locationModel.setAddress(rs.getString("Address"));
				
				locationList.add(locationModel);
			}
			
		}catch(Exception e) {
			System.out.println(e);
		}
		return locationList;
	}

}
