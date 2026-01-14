<html lang="en">
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Add Item | PPEIS</title>
		<link rel="stylesheet" type="text/css" href="../style.css" />
		<link rel="icon" href="../images/NEDA-logo.png">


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
				$( "#dt" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
				$( "#dt2" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
				$( "#dt3" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
			});
			
			$(document).ready(function() {
				$('#status').change(function(){
					if($('#status').val() == 'Serviceable')
					{
						$('#dt').hide();
						$('#dt2').hide(); 
						$('#dt3').hide(); 

					}
					if($('#status').val()=='Unserviceable')
					{
						$('#dt').show();
						$('#dt2').show(); 
						$('#dt3').hide(); 
					}
					if($('#status').val()=='Disposed')
					{
						$('#dt').hide();
						$('#dt2').hide(); 
						$('#dt3').show(); 
					}
				});
			});
		
		  
   
			</script>
</head>
<body>
<?php

require_once 'set.php';
	$cat = $_GET['cat'];

include_once 'includes/page/user.php';
include_once 'includes/functions/insert.php';
function userNotification($id, $act){
		$count = $act->getUnApprovedItems();
		$notification = ($count == 0 ) ? '<img src="../images/notif.png" /> No Pending Item' : '<a href="items_approval.php"><img src="../images/notif.png" /> '. $count . ' Pending Item'.(($count>1) ? 's' : '').'</a>';
		echo $notification;
	}
	
	$sys = new System();
		
	include_once 'includes/page/header.php';
	
	echo' <div class="header">
			<section>
				<header class="logo">
				<img src="../images/logo.png" width="50">'.$title.' <span>NEDA R02</span>				
				</header>
				<div class="notif">';
			
					userNotification($id, $sys);
			
			echo '</div>';


		echo '
			<header class="logo" style="font-size:20px;position:absolute;top:0px;left:45%;">
				<span>category</span> <hy>'.$cat.'				
			</hy></header>
		';
			echo '
				<div class="prof">
					<img src="../images/avatar.png" /><div><div>'.$name.'</div><br/>
					'.$type;
					
					echo '</div>
				</div>
			</section>
		  </div>';

		  echo '<div class="main">
			<section class="nav">
					
				<div class="date wbox">
					<span id="date_time"></span>
					<script type="text/javascript">window.onload = date_time("date_time");</script> 
				</div>	

				<div class="updates">
				<header><img src="../images/particulars.png" width="24"> PARTICULARS</header>
					<div class="link">';
						$stat = new Statistics();
						$sys->getCategory('tbl_items_particulars');
						$query = $sys->query();

						if ($query->rowCount()){
							while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
								echo '<a href="items.php?cat=' . $r['id'] . '">' . $r['particulars'] . '<div class="tags">' . $stat->particularCount($r['id']) . '</div></a>';
							}
						}
					
				echo '</div></div>
					<div class="updates">
					<header><img src="../images/statistics.png" width="24"> STATISTICS</header>
					<div class="link stat">';

					$stat = new Statistics();
					$stat->items();
					$stat->status();

				echo '</div></div>';
		echo '<div class="updates">
				<header><img src="../images/information.png" width="24"> SYSTEM INFORMATION</header>';
				echo '<div class="link stat">';
				echo '<content><img src="../images/avatar.png" width="16"> Accounts <div>',$stat->category('accounts'), '</div></content>';
				echo '<content><img src="../images/employee.png" width="16"> Employees <div>',$stat->category('employee'), '</div></content>';
				echo '<content><img src="../images/position.png" width="16"> Positions <div>',$stat->category('position'), '</div></content>';
				echo '<content><img src="../images/particulars.png" width="16"> Particulars <div>',$stat->category('particulars'), '</div></content>';
				echo '<content><img src="../images/places.png" width="16"> Places <div>',$stat->category('place'), '</div></content>';
				echo '<content><img src="../images/status.png" width="16"> Item Status <div>',$stat->category('status'), '</div></content>';
				echo '<content><img src="../images/fund.png" width="16"> Funding Agencies <div>',$stat->category('fund'), '</div></content>';
				echo '<content><img src="../images/unit.png" width="16"> Units <div>',$stat->category('unit'), '</div></content>';

			echo'</div></div>

			<div class="btm">PPE Inventory System</div>
							
			</section>
			
			
			<a href="javascript:void(0);" class="slider-arrow show"><img src="../images/show.png" width="12"></a>
			
			<section class="content">
			<div id="crumbs">
				<ul>
					<li><a href="../dashboard/reports.php"><img src="../images/report.png" width="16"> REPORTS</a></li>
					<li><a href="../dashboard/settings.php"><img src="../images/settings.png" width="16"> SETTINGS</a></li>
					<li><a href="../dashboard/logout.php")><img src="../images/logout.png" width="16"> LOGOUT</a></li>
				</ul>';

	$cat = $_GET['cat'];
    
    $act = new Actions();
    
    $query = $act->con()->prepare("SELECT * FROM `tbl_items_particulars` WHERE `id`=:id LIMIT 1");
    $query->bindParam(':id', $cat, PDO::PARAM_INT);
    $query->execute();
    				
	echo '</div>
	
			<div class="mlinks">
				<a href="../dashboard/advancesearch.php"><img src="../images/search.png" width="16"> SEARCH</a>
				<a href="../dashboard/items.php?cat=' . $cat . '"><img src="../images/hide.png" width="16"> BACK</a>
			</div>
			
	<div id="clear"></div>';
		
		
if ($query->rowCount()) {
	while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
		$towhat = 'ADD ITEM FOR ' . strtoupper($rc['particulars']) . '</br>';
		$add = '<a href="items.php?cat=' . $cat . '">Back</a>';
	}
}
	
if (isset($_SESSION['id']) && !empty($_SESSION['id'])) {
    
    $user_id = $_SESSION['id'];
    
    include_once 'includes/page/user.php';
    include_once 'includes/functions/insert.php';
        
    echo '<div class="add_title">'.$towhat.'</div>';

	include_once 'includes/functions/validateAddUpdate.php';
    
    $funct = new System();
    echo '<div class="update"><form action="" method="post" enctype="multipart/form-data" id="form_add">';
    echo '<input type="hidden" name="user" value="' . $user_id . '">';
    echo '<input type="hidden" name="category" value="' . $cat . '">';
    echo '<div class="item_update"><div class="left">Item Image: </div><div class="right"><input class="select" type="file" name="img"/></div></div>';
    echo '<div class="item_update"><div class="left">Item Name: </div><div class="right"><input type="text" name="name" class="form-control" ></div></div>';
    echo '<div class="item_update"><div class="left">Item Description: </div><div class="right"><input type="text" name="description" class="form-control" ></div></div>';
    echo '<div class="item_update"><div class="left">Unit: </div><div class="right">';
    show($funct, NULL, 'unit');
    echo '</div></div>';
    echo '<div class="item_update"><div class="left">Serial Number: </div><div class="right"><input type="text" name="serial_number" class="form-control" /></div></div>';
    echo '<div class="item_update"><div class="left">Property Number: </div><div class="right"><input type="text" name="property_number" class="form-control" /></div></div>';
    echo '<div class="item_update"><div class="left">Unit Value: </div><div class="right"><input type="text" name="value" class="form-control" ></div></div>';
    echo '<div class="item_update"><div class="left">Acquired On: </div><div class="right"><input type="text" name="date" id="datepicker" class="form-control" /></div></div>';
    echo '<div class="item_update"><div class="left">Item Status: </div><div class="right">';
	
	$conn=new PDO('mysql:host=127.0.0.1;dbname=db_ppeis;','root','');
	$conn->setAttribute(PDO::ATTR_ERRMODE,PDO::ERRMODE_EXCEPTION);
	$qry="select status from tbl_items_status order by id asc;";
	$q=$conn->prepare($qry);
	$q->execute();
	$q->setFetchMode(PDO::FETCH_ASSOC);
	echo "<select id='status' name='status'>";
	while($row=$q->fetch()){	
		echo "<option value='$row[status]'>".$row['status']."</option>";
	}
	echo "</select>";
	
    echo '</div></div>';
	echo '<div class="item_update"><div class="left" display="none"></div><div class="right" id="stat">
		<input style="display:none" id="dt3" type="text" name="disposal" class="form-control" placeholder="Date of Disposal" style="margin-bottom: 20px;margin-top: 5px;" />
    </div></div>';
	echo '<div class="item_update"><div class="left" display="none"></div><div class="right" id="stat">
    	<input style="display:none" id="dt" type="text" name="date_unserviceable" class="form-control" placeholder="Date Declared Unserviceable" style="margin-bottom: 20px;margin-top: 5px;" /><br>
    </div></div>';
	echo '<div class="item_update"><div class="left" display="none"></div><div class="right" id="stat">
		<input style="display:none" id="dt2" type="text" name="date_depreciate" class="form-control" placeholder="Date of Depreciation" style="margin-bottom: 20px;margin-top: 5px;" />
    </div></div><br/>';


    echo '<div class="item_update"><div class="left">General Remarks: </div><div class="right"><input type="text"	name="remarks" class="form-control" ></div></div>';
    echo '<div class="item_update"><div class="left">Place at: </div><div class="right">';
    show($funct, NULL, 'place');
    echo '</div></div>';
    echo '<div class="item_update"><div class="left">Issued to: </div><div class="right">';
    show($funct, NULL, 'employee');
    echo '</div></div>';
    echo '<div class="item_update"><div class="left">Funding: </div><div class="right">';
    show($funct, NULL, 'fund');
    echo '</div></div>';
    echo '<div class="item_update"><div class="left"></div><div class="right"><button type="submit" name="add">Add Item</button></div></div>';
    echo '</form>';
	echo '</div>';
} else {
    echo 'Please log-in.';
    header('refresh:2;url= ../index.php');
}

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

		  $(".slider-arrow").html('<img src="../images/hide.png" width="12">;');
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

		  $(this).html('<img src="../images/show.png" width="12">').removeClass('hide').addClass('show');    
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
			
		  $(this).html('<img src="../images/hide.png" width="12">').removeClass('show').addClass('hide');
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
			data: dataString,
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
</div>
</body>
</html>
