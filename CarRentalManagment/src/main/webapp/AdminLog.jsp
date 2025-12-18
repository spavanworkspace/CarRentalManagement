<%@ include file="Head.jsp" %>
<div class="row">
	<div class="col s4"></div>
	<div class="col s4">
		<form action="AdminLog1.jsp" method="post" class="mr150-top ">
	        <div class="card-content white-text">
	        	<div class="font30 text-center">Admin Login</div>
				 <div class="input-field">
			          <input placeholder="Enter Email" id="email" name="email" type="text" class="validate text-white" required >
			          <label for="email">Email</label>
		        </div>
		        <div class="input-field">
			          <input placeholder="Enter Password" id="password" name="password" type="password" class="validate text-white" required>
			          <label for="password">Password</label>
		        </div>
	        </div>
	        <div class="card-action">
				<button type="submit" value="Login" class="waves-effect waves-light btn">Login</button> 
	        </div>
      </form>
	</div>
</div>