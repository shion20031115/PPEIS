<html lang="en">
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Update Item</title>
		<link rel="stylesheet" type="text/css" href="../style.css" />
		<script type="text/javascript" src="../js/jquery-2.1.3.js"></script>
		<script type="text/javascript" src="../js/jquery.cookie.js"></script>
	
		<script type="text/javascript" src="../js/tooltip/tooltip.js"></script>
			
		<link rel="stylesheet" href="../css/theme.default.css">
		<link rel="stylesheet" href="../css/jquery.dialog.css">
		<link rel="stylesheet" href="../js/tooltip/tooltip.css">
		
		<!-- tablesorter plugin -->
		<script type="text/javascript" src="../js/jquery.tablesorter.js"></script>
		<script type="text/javascript" src="../js/jquery.tablesorter.widgets.js"></script>
		<script type="text/javascript" src="../js/jquery.dialog.js"></script>
		<script type="text/javascript" src="../js/date_time.js"></script>	
	
		<!-- Additional -->
		<script type="text/javascript" src="script/checkbox.js"></script>
		
		<link rel="stylesheet" type="text/css" href="../files/jquery-ui-1.11.2.custom/jquery-ui.css"/>
		<script type="text/javascript" src="../files/jquery-ui-1.11.2.custom/jquery-ui.js"></script>
			<script>
			 $(function() {
				$( "#datepicker" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
			});
			
			$(document).ready(function() {
				$('#status').change(function(){
					if($('#status').val() == 'Serviceable')
					{
						$('#dt').hide();
						$('#dt2').hide(); 
					}
					if($('#status').val()=='Unserviceable')
					{
						$('#dt').show();
						$('#dt2').show(); 
					}
					if($('#status').val()=='Others')
					{
						$('#dt').hide();
						$('#dt2').hide(); 
					}
				});
			});
			</script>
</head>
<body>
<?php

require_once 'set.php';

include_once 'includes/page/user.php';
//include_once 'includes/page/navigation.php';
include_once 'includes/functions/insert.php';

function userNotification($id, $act){
		$count = $act->getUnApprovedItems();
		$notification = ($count == 0 ) ? '<img src="/images/notif.png" /> No Pending Item' : '<a href="items_approval.php"><img src="/images/notif.png" /> '. $count . ' Pending Item'.(($count>1) ? 's' : '').'</a>';
		echo $notification;
	}

	require_once 'set.php';
	$sys = new System();
		
	include_once 'includes/page/navigation.php';
				
			echo '<section class="content">
			<div id="crumbs">
				<ul>
					<li><a href="../dashboard/reports.php">REPORTS</a></li>
					<li><a href="../dashboard/settings.php">SETTINGS</a></li>
					<li><a href="../dashboard/logout.php")>LOGOUT</a></li>
				</ul>';

			echo '</div>
			
					<div class="mlinks">
						<a href="/advancesearch.php">ADVANCED SEARCH</a>
					</div>
					
			<div id="clear"></div>';
			
$item_id = $_GET['id'];

$act = new Actions();
$query = $act->query();
$query = $act->con()->prepare("SELECT * FROM `tbl_items` WHERE `id`=:id");
$query->bindParam(':id', $item_id, PDO::PARAM_INT);
$query->execute();
$rc = $query->fetch(PDO::FETCH_ASSOC);



echo '<div class="add_title">UPDATING "<strong>'.$rc['name'].'</strong>" ITEM</div>';

include_once 'includes/functions/validateAddUpdate.php';


$funct = new System;
echo '<div class="update">';
echo '<form action="" method="POST" enctype="multipart/form-data">';
echo '<input type="hidden" name="item_id" value="' . $rc['id'] . '"/>';
echo '<input type="hidden" name="img" value="' . $rc['image'] . '"/>';
echo '<input type="hidden" name="user" value="' . $rc['account_id'] . '"/>';
echo '<input type="hidden" name="particulars_id" value="' . $rc['particulars_id'] . '"/>';
echo '<div class="item_update"><div class="left">Item Image: </div><div class="right"><input class="select" type="file" name="img"/></div></div>';
echo '<div class="item_update"><div class="left">Item Name:  </div><div class="right"><input type="text"	name="name" value="' . $rc['name'] . '"></div></div>	';
echo '<div class="item_update"><div class="left">Item Description: </div><div class="right"><input type="text" name="description" value="' . $rc['description'] . '"></div></div>';
echo '<div class="item_update"><div class="left">Unit:</div><div class="right">';
$unit = $rc['unit_id'];
show($funct, $unit, 'unit');
echo '</div></div>';
echo '<div class="item_update"><div class="left">Serial Number:</div><div class="right"><input type="text"	name="serial_number" value="' . $rc['serial_num'] . '"></div></div>	';
echo '<div class="item_update"><div class="left">Property Number:</div><div class="right"><input type="text" name="property_number" value="' . $rc['property_num'] . '"></div></div>	';
echo '<div class="item_update"><div class="left">Unit Value:</div><div class="right"><input type="text" name="value" value="' . $rc['unit_val'] . '"></div></div>';
echo '<div class="item_update"><div class="left">Acquired On:</div><div class="right"><input type="text" name="date" id="datepicker" class="form-control" value="' . $rc['date_acquired'] . '"/>';
echo '</div></div>';

echo '<div class="item_update"><div class="left">Item Status:</div><div class="right">';
// $status = $rc['status_id'];
//show($funct, $status, 'status');
	
	//$var_stat="Others";
	$conn=new PDO('mysql:host=127.0.0.1;dbname=db_ppeis;','root','');
	$conn->setAttribute(PDO::ATTR_ERRMODE,PDO::ERRMODE_EXCEPTION);
	$qry="select status from tbl_items_status order by id asc;";
	$q=$conn->prepare($qry);
	//$q->bindParam(':stat',$var_stat);
	$q->execute();
	$q->setFetchMode(PDO::FETCH_ASSOC);
	echo "<select id='status' name='status'>";
	while($row=$q->fetch()){	
		echo "<option value='$row[status]'>".$row['status']."</option>";
	}
	echo "</select>";

$var_status="Unserviceable";
include 'new_conn.php';
$qry="select date_declared_unserviceable,date_of_depreciation from tbl_items where date_declared_unserviceable not in ('0000-00-00') and date_of_depreciation not in ('0000-00-00') and status_id=:status and id=:sid;";
$q=$conn->prepare($qry);
$q->bindParam(':sid',$item_id);
$q->bindParam(':status',$var_status);
$q->execute();
$q->setFetchMode(PDO::FETCH_ASSOC);
echo '</div></div>';
echo '<div class="item_update"><div class="left"></div><div class="right" id="stat">';
while($row=$q->fetch()){
	$r1=$row['date_declared_unserviceable'];
	$r2=$row['date_of_depreciation'];


echo "<input id='dt' type='text' name='date_unserviceable' class='form-control' placeholder='Date Declared Unserviceable' style='margin-bottom: 20px;margin-top: 5px;' value=\"$r1\"/><br>";

echo "<input  id='dt2' type='text' name='date_depreciate' class='form-control' placeholder='Date of Depreciation' style='margin-bottom: 20px;margin-top: 5px;' value='$r2'/>";

}
echo '</div></div>';
echo '<div class="item_update"><div class="left"></div><div class="right" id="stat">';
echo '</div></div>';
//echo '</div></div>';
echo '<div class="item_update"><div class="left">General Remarks:</div><div class="right"><input type="text"	name="remarks" value="' . $rc['rem_gen'] . '"></div></div>';
echo '<div class="item_update"><div class="left">Place at:</div><div class="right">';
$place = $rc['place_id'];
show($funct, $place, 'place');
echo '</div></div>';
echo '<div class="item_update"><div class="left">Issued to:</div><div class="right">';
$employee = $rc['rem_issued_to_id'];
show($funct, $employee, 'employee');
echo '</div></div>';
echo '<div class="item_update"><div class="left">Funding:</div><div class="right">';
$fund = $rc['fund_id'];
show($funct, $fund, 'fund');
echo '</div></div>';
echo '<div class="item_update"><div class="left"></div><div class="right"><button type="submit" name="update">Update Item</button></div></div>';
echo '</form>';
echo '</div>';
?>

	<script type="text/javascript"> 
	
	// Slide Navigation
	
	$(function(){
	
	if($.cookie('navigation') == "hide") {
		 $( ".slider-arrow, .nav" ).animate({
		 left: "+=285"
		  }, 0, function() {
			  $( ".content" ).animate({
			  width: "1015",
			  right: "0"
			  }, 0);
          });

		  $(".slider-arrow").html('&lArr;');
	} 
	
	$('.slider-arrow').click(function(){

        if($.cookie('navigation') == "hide"){

		// Show Navigation before it slide
	    $( ".slider-arrow, .nav" ).animate({
          left: "-=285"
		  }, 'normal', function() {
				//On success
          });
		  		  
  		  $( ".content" ).animate({
          width: "1300",
		  right: "0"
		  }, 'normal');

		  $(this).html('&rArr;').removeClass('hide').addClass('show');    
		  $.cookie('navigation', 'show', { expires: 30 });
        }
        else {   	

			$( ".slider-arrow, .nav" ).animate({
			left: "+=285"
			}, 'normal', function() {									
			});

			$( ".content" ).animate({
			width: "1015",
			right: "0"
			}, 'normal');
			
		  $(this).html('&lArr;').removeClass('show').addClass('hide');
		  $.cookie('navigation', 'hide', { expires: 30 });
		}
    });
	});
	
	</script>
	
	
	<script type="text/javascript">

			
	$(document).ready(function(){
	
		$("div.results").hide();
		
		//Code for searching event
		$(".search").keyup(function() 
		{ 
		
		var searchid = $(this).val();
		var dataString = 'search='+ searchid;
		if(searchid!=0)
		{
			//hide results when click outside search
			var timeKeeper;
			$('#searchid').click(function()
			{
				$('.results').slideDown('fast');
			});
				
			$('.results').click(function()
			{
				clearTimeout(timeKeeper);                  
			});	

			$('#searchid').focusout(function()
			{
				timeKeeper = setTimeout(function() {$('.results').slideUp('fast')}, 150);
			});
			
			$.ajax({
			type: "GET",
			url: "search.php",
			data : dataString,
			cache: false,
			success: function(html)
			{
				$("div.results").html(html).slideDown('fast');
		
			}
			});
			
		} else {
		
			$("div.results").slideUp('fast');
			
		}
		return false;    
		
		});		
	});
	
	// Javascript for Item Per Page
	$(document).ready(function() {
		$(".custom-edit-select").each(function(){
			$(this).wrap("<span class='select-edit-wrapper'></span>");
			$(this).after("<span class='holder'></span>");
		});
		$(".custom-edit-select").change(function(){
			var selectedOption = $(this).find(":selected").text();
			$(this).next(".holder").text(selectedOption);
		}).trigger('change');
	});

</script>

</body>
</html>