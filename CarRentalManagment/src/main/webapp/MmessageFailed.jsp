<% 
	String role = (String)session.getAttribute("role");
	if(role!=null&& role.equalsIgnoreCase("admin")){%>
		<%@ include file="Head1.jsp"%>
	<% } else{%>
		<%@ include file="Head.jsp"%>
	<% }%>
 <% 
  String Msg=request.getParameter("Msg");
 %>
<div class="font30 text-center mr30 text-green">
	<%=Msg %>
</div>