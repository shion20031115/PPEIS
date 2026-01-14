<html>
<form  action="emz.php"  method="POST">  
    <select id="test" onchange="document.getElementById('text_content').value=this.options[this.selectedIndex].text">
     <option value="1">Service</option>
     <option value="2">None Service</option>
    </select>

<input type="text" name="test_text" id="text_content" value="" />
<?php
     $emz = $_Get['id'];  
	 echo $emz;
	 if($emz==2){ 
		// input for date & ..
	}
	else(){

	}	
?>
    
</form>
</html>