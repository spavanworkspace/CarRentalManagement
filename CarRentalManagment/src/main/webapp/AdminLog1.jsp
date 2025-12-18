<%@ include file="Head1.jsp" %>
<%
	String email=request.getParameter("email");
	String password=request.getParameter("password");
	
	if(email.equalsIgnoreCase("Admin@gmail.com") && password.equalsIgnoreCase("Admin") ){
		
		session.setAttribute(email, email);
		session.setAttribute("Role", "admin");
		
		response.sendRedirect("Adminhome.jsp");
	
}else{
		response.sendRedirect("MmessageFailed.jsp?Msg=Invalid Login Details");
}
%>>