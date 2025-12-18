<%@page import="java.util.Iterator"%>
<%@page import="car.rental.models.LocationModel"%>
<%@page import="java.util.List"%>
<%@page import="car.rentals.dao.LocationDao"%>
<%@ include file="Head1.jsp" %>
<% 
	LocationDao locationDao = new LocationDao();
	List<LocationModel> locationmodelList = locationDao.viewLocations();
	Iterator<LocationModel> locationIterator =locationmodelList.iterator();

%>
<div class="container">
<div class="text-center h3">
	<div class="text-center font20"><b>View Locations</b></div>
	<table class="text-center font20" border="1" style="width:100%;">
		<tr>
			<th>Location Name</th>
			<th>Latitude</th>
			<th>Longitude</th>
			<th>Address</th>	
		</tr>
		<%
		while (locationIterator.hasNext()) {
			LocationModel locationModel =locationIterator.next();
		%>
		<tr>
			<td><%=locationModel.getLocationName()%></td>
			<td><%=locationModel.getLatitude()%></td>
			<td><%=locationModel.getLongitude()%></td>	
			<td><%=locationModel.getAddress()%></td>
		</tr>
		<%
		}
		%>
	</table>
</div>
</div>