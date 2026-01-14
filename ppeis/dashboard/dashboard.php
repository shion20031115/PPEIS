<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Home | PPEIS</title>
		<link rel="stylesheet" type="text/css" href="../style.css" />
		<link href='https://fonts.googleapis.com/css?family=Raleway' rel='stylesheet' type='text/css'>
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
			
</head>
<body>
	<div id="cover"></div>
<?php
	require_once 'set.php';
	$sys = new System();
	
	include_once 'includes/page/header.php';
	
	userNotification($id, $sys);
	
	echo' <div class="header">
			<section>
				<header class="logo">
					'.$title.' <span>NEDA R02</span>				
				</header>
				
				<div class="search">
					<form id="basic-search" action="#search" method="GET" autocomplete="off">
						<input type="text" placeholder="Search keywords (Computer, Table, Chair, etc...)" class="search" id="searchid"/>
					<div class="results"></div>
					</form>
				</div>
				
				<div class="prof">
					<img src="/images/avatar.jpg" /><div><div>'.$name.'</div><br/>'.$type.'</div>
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
					<header>PARTICULARS</header>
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
					<header>STATISTICS</header>
					<div class="link stat">';

					$stat = new Statistics();
					$stat->items();
					$stat->status();
					echo '<content>Accounts <div>',$stat->category('accounts'), '</div></content>';
					echo '<content>Employee <div>',$stat->category('employee'), '</div></content>';
					echo '<content>Position <div>',$stat->category('position'), '</div></content>';
					echo '<content>Particulars <div>',$stat->category('particulars'), '</div></content>';
					echo '<content>Place <div>',$stat->category('place'), '</div></content>';
					echo '<content>Status <div>',$stat->category('status'), '</div></content>';
					echo '<content>Fund <div>',$stat->category('fund'), '</div></content>';
					echo '<content>Unit <div>',$stat->category('unit'), '</div></content>';
					$stat->system();
		

			echo'</div></div>

			<div class="btm">PPEI System Version 1.0</div>
							
			</section>
			
			<a href="javascript:void(0);" class="slider-arrow show">&raquo;</a>

			<section class="content">
			<div id="crumbs">
				<ul>
					<li><a href="../dashboard/dashboard.php">HOME</a></li>
					<li><a href="../dashboard/reports.php">REPORTS</a></li>
					<li><a href="../dashboard/settings.php">SETTINGS</a></li>
					<li><a href="../dashboard/logout.php")>LOGOUT</a></li>
				</ul>
			</div>
					<div class="mlinks">
						<button href="/advancesearch.php">ADVANCED SEARCH</button>
						<button href="#">ADD ITEM</button>
					</div>
					
					
					<table class="tablesorter">
						<thead>
							<tr>
								<th>#</th>
								<th>First Name</th>
								<th>Last Name</th>
								<th>Age</th>
								<th>Total</th>
								<th>Discount</th>
								<th>Date</th>
								<th><input type="checkbox" />Action';
					?>			
								<span class="tooltipme" onclick="tooltip.pop(this, 'Click on headings title for easy sorting<br/>Resize columns by dragging between columns head')"> 
								[?]
								</span>
					<?php	
					echo '</th>
							</tr>
						</thead>
						<tbody>
							<tr id="id">
								<td>1</td>
								<td>Peter</td>
								<td>Parker</td>
								<td>28</td>
								<td>$9.99</td>
								<td>20%</td>
								<td>Jul 6, 2006 8:14 AM</td>
								<td><input type="checkbox" /><a href="#"><img src="/images/edit.png"/>Edit</a> <a href="#"><img src="/images/delete.png"/>Delete</a></td>
							</tr>
							<tr id="id2">
								<td>2</td>
								<td>John</td>
								<td>Hood</td>
								<td>33</td>
								<td>$19.99</td>
								<td>25%</td>
								<td>Dec 10, 2002 5:14 AM</td>
								<td><input type="checkbox" /><a href="#"><img src="/images/edit.png"/>Edit</a> <a href="#"><img src="/images/delete.png"/>Delete</a></td>
							</tr>
							<tr>
								<td>3</td>
								<td>Clark</td>
								<td>Kent</td>
								<td>18</td>
								<td>$15.89</td>
								<td>44%</td>
								<td>Jan 12, 2003 11:14 AM</td>
								<td><input type="checkbox" /><a href="#"><img src="/images/edit.png"/>Edit</a> <a href="#"><img src="/images/delete.png"/>Delete</a></td>
							</tr>
							<tr>
								<td>4</td>
								<td>Bruce</td>
								<td>Almighty</td>
								<td>45</td>
								<td>$153.19</td>
								<td>44%</td>
								<td>Jan 18, 2001 9:12 AM</td>
								<td><input type="checkbox" /><a href="#"><img src="/images/edit.png"/>Edit</a> <a href="#"><img src="/images/delete.png"/>Delete</a></td>
							</tr>
							<tr>
								<td>5</td>
								<td>Bruce</td>
								<td>Evans</td>
								<td>22</td>
								<td>$13.19</td>
								<td>11%</td>
								<td>Jan 18, 2007 9:12 AM</td>
								<td><input type="checkbox" /><a href="#"><img src="/images/edit.png"/>Edit</a> <a href="#"><img src="/images/delete.png"/>Delete</a></td>
							</tr>
						</tbody>
	
					</table>
			
			
			<div class="perpage">
				<select name="timepass" class="custom-select">
					<option>1</option>
					<option>2</option>
					<option>3</option>
					<option>4</option>
					<option>5</option>                
				</select>
				
				<button>Item(s) Per Page</button>
			</div>
			
			<div class="paging"><button href="#">Last<img class="last" src="/images/last.png"></button><button href="">3</button><button href="">2</button><button href="">1</button><button href=""><img class="first" src="/images/first.png"> First</button></div>
			
			</section>
			
			
		</div>';

	
	//showLatestItems($sys);

	function showLatestItems($sys){
		echo '<p><strong>LATEST ITEM</strong></p>';
		$sys->latestItems();
		$query = $sys->query();
		if($query->rowCount()){
			$row = $query->fetch(PDO::FETCH_ASSOC);
				echo '<a href="view.php?id='.$row["id"].'">'.$row['name']. ' | '.substr($row['description'], 0, 25).'...</a></br>';
		} else{
			echo 'No latest item yet.';
		}
	}
	
	function userNotification($id, $sys){
		$count = $sys->getUnApprovedItems();
		$notification = ($count == 0 ) ? 'No notification.' : '<a href="items_approval.php">'. $count . ' items waiting for approval.</a>';
		echo $notification;
	}

?>

	<script type="text/javascript">

	$(document).ready(function(){
		$(".custom-select").each(function(){
			$(this).wrap("<span class='select-wrapper'></span>");
			$(this).after("<span class='holder'></span>");
		});
		$(".custom-select").change(function(){
			var selectedOption = $(this).find(":selected").text();
			$(this).next(".holder").text(selectedOption);
		}).trigger('change');
	})
	</script>
		
	<script type="text/javascript">

		$("#id td:not(:last-child)").dialog({
			mask:false,
			height:'auto',
			title:'ITEM INFORMATION',
			html:'<?php echo 'Helo'; ?>',
			callback:function(){
			console.log('CALLBACKS')}
		});
		$("#id2 td:not(:last-child)").dialog({
			mask:false,
			height:'auto',
			title:'ITEM INFORMATION',
			html:'<?php echo 'Helo'; ?>',
			callback:function(){
			console.log('CALLBACKS')}
		});
	</script>	
		
	<script type="text/javascript">
		$(function() {
		// Disable sorting in last column 
		$("table thead th:eq(7)").data("sorter", false);
		  $("table:first").tablesorter({
			theme : 'default',
			// initialize zebra striping and resizable widgets on the table
			widgets: [ "zebra", "resizable" ],
			widgetOptions: {
			  resizable_addLastColumn : false
			}
		  });

		  $("table:last").tablesorter({
			theme : 'default',
			// initialize zebra striping and resizable widgets on the table
			widgets: [ "zebra", "resizable" ],
			widgetOptions: {
			  resizable: false
			}
		  });

		});
	</script>
	
	<script type="text/javascript">
			
		var $table = $('table'),
		checkboxColumn = 7;         // only accept checkboxes in the 7th column

		// checkboxes updates
		$table.find('tbody').on('change', 'input', function () {
		var $cell = $(this).closest('td');
		if ($cell[0].cellIndex === checkboxColumn) {
			$cell.closest('tr').toggleClass('checked', this.checked);
			// update cache with checkbox state
			$table.trigger('updateCell', [ $cell[0] ]);
		}
		});

		$table.find('thead input').on('change', function(){
		var chk = this.checked;
		$table.find('tbody tr').each(function(){
			$(this).find('td:eq(' + checkboxColumn + ') input')
				.prop('checked', chk)
				.trigger('change');
		});
		});

		var headers = {};
		headers[checkboxColumn] = { sorter: false };

	</script>

	<script type="text/javascript">
	
	$(function(){
	
	if($.cookie('navigation') == "hide") {
		 $( ".slider-arrow, .nav" ).animate({
		 left: "+=285"
		  }, 0, function() {
            // Animation complete.
          });
		  
		  $( ".content" ).animate({
          width: "1015",
		  right: "0"
		  }, 0);
		  $(".slider-arrow").html('&laquo;');
	}
	
	$('.slider-arrow').click(function(){

        if($.cookie('navigation') == "show"){

				// Show Navigation before it slide
				$(".nav").animate({
					  opacity: "1"
					  }, 0, function() {
				});
		  $( ".slider-arrow, .nav" ).animate({
          left: "+=285"
		  }, 300, function() {
			
          });
		  
		  $( ".content" ).animate({
          width: "1015",
		  right: "0"
		  }, 300);
		  $(this).html('&laquo;').removeClass('show').addClass('hide');
		  $.cookie('navigation', 'hide', { expires: 30 });
        }
        else {   	

	    $( ".slider-arrow, .nav" ).animate({
          left: "-=285"
		  }, 300, function() {
				//On success
          });
		  
		  	// Hide Navigation after slide
			$(".nav").animate({
				  opacity: "0"
				  }, 0, function() {
			});

		  		  
  		  $( ".content" ).animate({
          width: "1300",
		  right: "0"
		  }, 300);
		  $(this).html('&raquo;').removeClass('hide').addClass('show');    
		  $.cookie('navigation', 'show', { expires: 30 });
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

</script>
	
	</body>

</html>