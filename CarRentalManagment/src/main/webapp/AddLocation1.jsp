<%@page import="car.rentals.dao.LocationDao"%>
<%@page import="car.rental.models.LocationModel"%>
<% 
	String LocationName = request.getParameter("LocationName"); 
	String Address = request.getParameter("Address");
	String Latitude = request.getParameter("Latitude"); 
	String Longitude = request.getParameter("Longitude"); 
	 
	
	LocationModel locationModel = new LocationModel();
	
	locationModel.setLocationName(LocationName);
	locationModel.setAddress(Address);
	locationModel.setLatitude(Latitude);
	locationModel.setLongitude(Longitude);
	
	
	LocationDao locationDao = new LocationDao();
	String Status= locationDao.addLocation(locationModel);
	if(Status.equalsIgnoreCase("Location Details Added Successfully")){
		response.sendRedirect("MmessageSuccess.jsp?Msg="+Status);		
	}else{
			response.sendRedirect("MmessageFailed.jsp?Msg="+Status);
	}
%>