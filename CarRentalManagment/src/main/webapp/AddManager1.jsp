<%@page import="car.rentals.dao.ManagerDao"%>
<%@page import="car.rental.models.ManagerModel"%>

<% 
	String ManagerName = request.getParameter("ManagerName");
	String Email = request.getParameter("Email");
	String Phone = request.getParameter("Phone");
	String Password = request.getParameter("Password");
	
	ManagerModel managerModel = new ManagerModel();
	
	managerModel.setManagerName(ManagerName);
	managerModel.setEmail(Email);
	managerModel.setPhone(Phone);
	managerModel.setPassword(Password);
	
	ManagerDao managerDao = new ManagerDao();
	String Status = managerDao.addManager(managerModel);
	if(Status.equalsIgnoreCase("Manager Details Added Successfully")){
		response.sendRedirect("MmessageSuccess.jsp?Msg="+Status);		
	}else{
			response.sendRedirect("MmessageFailed.jsp?Msg="+Status);
    }
    %>