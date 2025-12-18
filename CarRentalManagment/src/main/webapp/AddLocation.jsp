<%@ include file="Head1.jsp" %>

<div class="row">
 <div class="col s4"></div>
	<div class="col s4">
		<div class="card m-5 p-3" style=padding:20px>
			<div class="text-center font30">Add Location</div>
			<form action="AddLocation1.jsp" method="post">
			    <div class="input-field">
			          <input placeholder="Enter Location Name" id="LocationName" name="LocationName" type="text" class="validate" required>
			          <label for="locationName">Enter Location Name</label>
		        </div>  
		      
				<div class="input-field">
					<input type="text" id="Latitude" name="Latitude" placeholder="Latitude" required class="validate ">
					<label for="Latitude">Latitude</label>
				</div>
				<div class="input-field">
					<input type="text" id="Longitude" name="Longitude" placeholder="Longitude" required class="validate">
					<label for="Longitude">Longitude</label>
				</div>
				 <div class="input-field">
			          <textarea placeholder="Address" id="Address" name="Address" class="validate " required></textarea>
		        </div> 
				<button type="Submit" value="Add" class="waves-effect waves-light btn" style="width:100%">Submit</button> 
			</form>
			</div>
		</div>
</div>