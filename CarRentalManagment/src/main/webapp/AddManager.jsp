<%@ include file="Head1.jsp" %>
<div class="row">
	<div class="col s4"></div>
	<div class="col s4">
		<form action="AddManager1.jsp" method="post" class="mr100-top ">
		  <div class="card blue-grey darken-1">
	        <div class="card-content white-text">
	        	<div class="font30 text-center">Add Manager</div>
				
				<div class="input-field">
			          <input placeholder="Enter Manager Name" id="ManagerName" name="ManagerName" type="text" class="validate text-white" required>
			          <label for="ManagerName">Enter Manager Name</label>
		        </div>
	        	<div class="input-field">
			          <input placeholder="Enter Email" id="Email" name="Email" type="Email" class="validate text-white" required>
			          <label for="email">Enter Email</label>
		        </div>
	        	 <div class="input-field">
			          <input placeholder="Enter Phone" id="Phone" name="Phone" type="number" class="validate text-white" required>
			          <label for="Phone">Enter Phone Number</label>
		        </div>
				<div class="input-field">
			          <input placeholder="Enter Password" id="Password" name="Password" type="Password" class="validate text-white" required>
			          <label for="Password">Password</label>
		        </div>
	        </div>
	        <div class="card-action">
				<button type="submit" value="Add" class="waves-effect waves-light btn" style="width:100%">Add</button> 
	        </div>
	      </div>
      </form>
	</div>
</div>
</div>