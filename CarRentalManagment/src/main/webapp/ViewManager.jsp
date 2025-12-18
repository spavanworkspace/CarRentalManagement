<%@page import="java.util.Iterator"%>
<%@page import="car.rental.models.ManagerModel"%>
<%@page import="java.util.List"%>
<%@page import="car.rentals.dao.ManagerDao"%>
<%@ include file="Head1.jsp" %>
<% 
	ManagerDao managerDao = new ManagerDao();
	List<ManagerModel> managersList= managerDao.viewManagers();
	Iterator<ManagerModel> managerIterator= managersList.iterator();
%>
<div class="container">
<div class="text-center h3">
	<div class="text-center font20"><b>View Managers</b></div>
	<table class="text-center font20" border="1" style="width:100%;">
		<tr>
			<th>Manager Name</th>
			<th>Email</th>
			<th>Phone</th>	
		</tr>
		<%
		while (managerIterator.hasNext()) {
			ManagerModel managerModel =managerIterator.next();
		%>
		<tr>
			<td><%=managerModel.getManagerName()%></td>
			<td><%=managerModel.getEmail()%></td>
			<td><%=managerModel.getPhone()%></td>	

		</tr>
		<%
		}
		%>
	</table>
</div>
</div>