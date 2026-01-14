<html lang="en">
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Particulars | PPEIS</title>
		<link rel="stylesheet" type="text/css" href="../style.css" />
		<link rel="icon" href="../images/NEDA-logo.png"/>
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
	
		<!-- Additional -->
		<script type="text/javascript" src="script/checkbox.js"></script>
			
</head>
<body>
	<div id="cover"></div>
<?php

	require_once 'set.php';
	$user = new User();
	$id = $_SESSION['id'];
	$sys = new System();	
	$acts = new Actions();
	$sys = new System();
	$type = $user->admin($id)['type'];
	$cat = $_GET['cat'];

	include_once 'includes/functions/category.php';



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
				<span>Category</span> <hy>'.$cat.'				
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
';



	include_once 'includes/functions/itemsAction.php';
	
	if (!isset($_GET['page'])) {
		$page = 1;
	} else {
		$page = $_GET['page'];
	}

	$act = new Actions();

	showItems($act, $cat, $page,$type);


function showItems($act, $cat, $page,$type) {
    
    $stat = new Statistics();
    
    $query = $act->con()->prepare("SELECT * FROM `tbl_items_particulars` WHERE `id`=:id LIMIT 1");
    $query->bindParam(':id', $cat, PDO::PARAM_INT);
    $query->execute();
    
    if ($query->rowCount()) {
        while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
            //echo '<strong>' . strtoupper($rc['particulars']) . ' | ' . $cat . ' | <br>';
            //echo 'TOTAL ITEMS | ' . $stat->particularCount($cat) . ' |</strong></br>';
            //echo '<a href="add.php?cat=' . $cat . '">Add</a>&nbsp;&nbsp;';
            //echo ' <a href="dashboard.php">Back</a>';
            
            include_once 'includes/functions/itemsAction.php';
            
            echo '<form action="" method="POST">';
            
            $particulars[0] = $cat;
            $place[0]  = 'tbl_items.place_id';
            $status[0] = 'tbl_items.status_id';
            $issued_to[0] = 'tbl_items.rem_issued_to_id';
            $date      = 'tbl_items.date_added';
            $column    = 'tbl_items.description';
            $order     = 'ASC';
            $key       = '';
            
            $filters = array(
                'particulars' => $particulars,
                'place' => $place,
                'status' => $status,
                'employee'=> $issued_to,
                'date' => $date,
                'sortCol' => $column,
                'sort' => $order,
                'key'  => $key
            );
        }
    }
	
    if (!isset($_POST['filter'])) {
        itemsView($act, $page, $cat, $filters,$type);
    } else {
        if (isset($_POST['place']) AND isset($_POST['status']) AND isset($_POST['employee'])) {
            
            $particulars[0] = $cat;
            $place     = $_POST['place'];
            $status    = $_POST['status'];
            $employee  = $_POST['employee'];
            $date      = $_POST['date_added'];
            $sortbyCol = $_POST['sortCol'];
            $sortby    = $_POST['sort'];
            $itemsPage = $_POST['page'];
            $key       = '';
            
            $filters = array(
                'particulars' => $particulars,
                'place' => $place,
                'status' => $status,
                'employee'=> $employee,
                'date' => $date,
                'sortCol' => $sortbyCol,
                'sort' => $sortby,
                'key'  => $key
            );
            
            itemsView($act, $itemsPage, $cat, $filters,$type);
        } else {
            echo '<section class="valid">Please check necessary boxes...</section>';
            header('refresh:1;url= items.php?cat=' . $cat);
        }
    }
}
function pageView($cat) {
    
	$page = new Paging();
	
    if (isset($_POST['update_num_per_page'])) {
        if (Input::exists()) {
            $validate   = new Validate();
            $validation = $validate->check($_POST, NULL, array(
                'num_per_page' => array(
                    'required' => true,
                    'numeric' => true
                )
            ));
            if ($validation->passed()) {
                $num = Input::get('num_per_page');
                $acc = Input::get('particular');
                $page->updateView($num, $acc);
                header('Location: items.php?cat=' . $acc);
            } else {
                foreach ($validation->errors() as $error) {
                    echo $error;
                }
            }
        }
    }
    
    echo '<div class="perpage"><form action="" method="POST">';
    echo '<select name="num_per_page" class="custom-select">';
    
	$y = 10;
	for ($x = 1; $x <= 5; $x++) {
        echo '<option value="' . ($x * $y) . '">' . $x * $y . '</option>';
    }
    echo '</select>';
    echo '<input type="hidden" name="particular" value="' . $cat . '">';
    //echo ' | Current is ' . $page->getItemsPerPage($cat) . ' items per page.';
    echo '
	<button type="submit" name="update_num_per_page">Item Per Page</button>';
    echo '</form></div><br/><br/>';
    

}

function pageFilter($act, $page, $cat) {
    echo '<div class="filter_view">FILTER ITEMS:</div>';
    echo '<form action="" method="POST">';
    $sys = new System();
    echo '<div class="filter_box">PLACE:<br/><div class="filter_place">';
    category($sys, 'place', 'group2');
    echo '</div></div><div class="filter_box">STATUS:<br/><div class="filter_status">';
    category($sys, 'status', 'group3');
    echo '</div></div><div class="filter_box">ISSUED TO:<br/><div class="filter_issued">';
    category($sys, 'employee', 'group4');
    
    echo '</div></div><div class="filter_box"><div class="filter_added">DATE:<br/>';
    
    echo '<div class="filter_def"><select name="date_added" class="date-select">';
    echo '<option value="any">Any date</option>';
    echo '<option value="yesterday">Yesterday</option>';
    echo '<option value="weekago">A week ago</option>';
    echo '<option value="monthago">A month ago</option>';
    echo '<option value="yearago">A year ago</option>';
    echo '</select>';
    
    echo '</div></div></div><div class="filter_box"><div class="filter_sortcol">';
    
    echo 'SORT BY:<br/><div class="filter_def">';
    
    echo '<select name="sortCol" class="sort-select">';
	echo '<option value="tbl_items.name">Item Name</option>';
    echo '<option value="tbl_items.property_num">Property Number</option>';
    echo '<option value="tbl_items.unit_val">Unit Value</option>';
    echo '<option value="tbl_items.date_acquired">Date Acquired</option>';
    echo '<option value="tbl_employee.employee">Issued To</option>';
    echo '<option value="tbl_items_place.place">Place</option>';
    echo '<option value="tbl_items_status.status">Status</option>';
    echo '</select><br/>';
    
    echo '<select name="sort"  class="sort-select mt5">';
    echo '<option value="ASC">Ascending</option>';
    echo '<option value="DESC">Descending</option>';
    echo '</select>';

    echo '<input type="hidden" name="page" value="'.$page.'">';
    
    echo '</div></div></div>';
    echo '<button type="submit" name="filter">FILTER</button>';
    echo '</form>';
}

function itemsView($act, $page, $cat, $filters,$type) {
    
    $act->view($cat, $page, $filters);
    $query = $act->query();
   
	echo '<section class="content">
			<div id="crumbs">
				<ul>
					<li><a href="../dashboard/reports.php"><img src="../images/report.png" width="16"> REPORTS</a></li>
					<li><a href="../dashboard/settings.php"><img src="../images/settings.png" width="16"> SETTINGS</a></li>
					<li><a href="../dashboard/logout.php")><img src="../images/logout.png" width="16"> LOGOUT</a></li>
				</ul>';

			echo '</div>
			
					<div class="mlinks">
						<a href="../dashboard/advancesearch.php"><img src="../images/search.png" width="16"> SEARCH</a>';

						if($type=="Supply Officer"){
							echo '<a href="../dashboard/add.php?cat='.$cat.'"><img src="../images/add.png" width="16"> ADD ITEM</a>';

						}
			echo'						
					</div>';
			
					
				
    if ($query->rowCount()) {

		echo '<a href="javascript:void(0);" class="slider-filter-arrow show"><img src="../images/upp.png" width="12"></a>';
	
		echo '<div class="filter">';
			
			pageFilter($act, $page, $cat);
			
		echo '<div id="clear"></div></div>';

	
		echo '<div class="item_body">';
       	echo '<table class="tablesorter"><thead><tr>';
        echo '<th>#</th>';
        echo '<th>Name</th>';
        echo '<th>Unit</th>';
        echo '<th>Place</th>';
        echo '<th>Unit Value</th>';
        echo '<th>Acquired</th>';
        echo '<th>Status</th>';
        echo '<th>Issued To</th>';

        echo '<th>';
        echo $type == '0' ? '<input type="checkbox" name="all" id="all" onclick="return checkall(\'items[]\');" >' : '';

				?>
					<span class="tooltipme" onclick="tooltip.pop(this, 'Click on headings title for easy sorting<br/>Resize columns by dragging between columns head<br/>To delete an Item: Check on the item first then click delete button')"> 
					[?]
					</span>
				<?php
		echo '</th></tr></thead>';
			$c = 0;
        while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
			$c++;
            echo '<tr id="id'.$c.'">';
            echo '<td>'.$c.'</td>';
            echo '<td>' . $rc['name'].', <font color="#808080">'.$rc['serial_num'].'</font></td>';
            echo '<td>' . $rc['unit'] . '</td>';
            echo '<td>' . $rc['place'] . '</td>';
            echo '<td>' . Functions::formatNumberMoney($rc['unit_val']) . '</td>';
            echo '<td> ' . Functions::dateToStr($rc['date_acquired']) . '</td>';
            echo '<td>' . $rc['status'] . '</td>';
            echo '<td>' . $rc['employee'] . '</td>';
            echo '<td>';
            echo '';
            $type == 'Supply Officer' ? $edit = '<input id="select_check" class="select_check" type="checkbox" name="items[]" value="' . $rc['id'] . '"/><a href="edit.php?id=' . $rc['id'] . '"><img src="../images/edit.png"/></a>' : $edit = '&nbsp;';
            echo $edit;
            echo '</td>';
            echo '</td></tr>';
			
	?>
	<script type="text/javascript">

		$("#id<?= $c; ?> td:not(:last-child)").dialog({
			dialogClass: 'fixed-dialog',
			mask: false,
			height: 'auto',
			title: 'ITEM INFORMATION',
			html: '<?php 
			echo 
			'<div class="item_pop">'.
			'<div class="item-img"><img alt="Images" src="../dashboard/images/items/'. $rc['image'].'"/></div>'.
			'<div class="item_cont"><div class="left">Name:</div><div class="right">'.$rc['name'].'</div></div>'. 
			'<div class="item_cont"><div class="left">Description:</div><div class="right">'. $rc['description'].'</div></div>'.
			'<div class="item_cont"><div class="left">Serial Number:</div><div class="right">'. $rc['serial_num'].'</div></div>'.
			'<div class="item_cont"><div class="left">Property Number:</div><div class="right">'. $rc['property_num'].'</div></div>'.
			'<div class="item_cont"><div class="left">Unit:</div><div class="right">'. $rc['unit'].'</div></div>'.
			'<div class="item_cont"><div class="left">Place:</div><div class="right">'. $rc['place'].'</div></div>'.
			'<div class="item_cont"><div class="left">Remarks:</div><div class="right">'. $rc['rem_gen'].'</div></div>'.
			'<div class="item_cont"><div class="left">Value:</div><div class="right">'. Functions::formatNumberMoney($rc['unit_val']).'</div></div>'.
			'<div class="item_cont"><div class="left">Acquired:</div><div class="right">'. Functions::dateToStr($rc['date_acquired']).'</div></div>'.
			'<div class="item_cont"><div class="left">Date Added:</div><div class="right">'. $rc['date_added'].'</div></div>'.
			'<div class="item_cont"><div class="left">Status:</div><div class="right">'. $rc['status'].'</div></div>'.
			'<div class="item_cont"><div class="left">Issued to:</div><div class="right">'. $rc['employee'].'</div></div>'.
			'<div class="item_cont"><div class="left">Added by:</div><div class="right">'. $rc['username'].'</div><div id="clear"></div></div></div>'.
			'<div class="item-botm-pop"></div>';
			?>',
			callback:function(){
			console.log('CALLBACKS')}
		});
			</script>
	 
	<?php  
	  }
        echo '</table>';
            echo $type == 'Supply Officer' ? '<div class="perpage"><button name="delete" onClick="return confirm(\'Are you sure?\')">Delete</button></div>' : '&nbsp;';
        echo '<div class="paging">';
	
		$page = new Paging();
		$page->paging($cat);
			
		echo '</div>';
        echo '</form>';
		
		        pageView($cat);        
        
    } else {
        echo '<div class="null">No Item Yet</div>';
    }
}

function userNotification($id, $act){
		$count = $act->getUnApprovedItems();
		$notification = ($count == 0 ) ? '<img src="../images/notif.png" /> No Pending Item' : '<a href="items_approval.php"><img src="../images/notif.png" /> '. $count . ' Pending Item'.(($count>1) ? 's' : '').'</a>';
		echo $notification;
	}
?>

	<script type="text/javascript">
	
	//Automatically fade out div error box
	jQuery(".error_pop_msg").delay(3000).fadeOut("normal");
	
	
	</script>


	<script type="text/javascript">
	

	// Javascript for Item Per Page
	$(document).ready(function() {
		$(".custom-select").each(function(){
			$(this).wrap("<span class='select-wrapper'></span>");
			$(this).after("<span class='holder'></span>");
		});
		$(".custom-select").change(function(){
			var selectedOption = $(this).find(":selected").text();
			$(this).next(".holder").text(selectedOption);
		}).trigger('change');
	});
	
	// Javascript for Filter Date	
	$(document).ready(function(){
		$(".date-select").each(function(){
			$(this).wrap("<span class='select-date-wrapper'></span>");
			$(this).after("<span class='holder'></span>");
		});
		$(".date-select").change(function(){
			var selectedOption = $(this).find(":selected").text();
			$(this).next(".holder").text(selectedOption);
		}).trigger('change');
	});

	// Javascript for Sort Item
	$(document).ready(function(){
		$(".sort-select").each(function(){
			$(this).wrap("<span class='select-sort-wrapper'></span>");
			$(this).after("<span class='holder'></span>");
		});
		$(".sort-select").change(function(){
			var selectedOption = $(this).find(":selected").text();
			$(this).next(".holder").text(selectedOption);
		}).trigger('change');
	});
	</script>	
		
	<script type="text/javascript">
		$(function() {
		// No sorting @ last table column
		$("table thead th:eq(8)").data("sorter", false);
		  $("table:first").tablesorter({
			theme : 'default',
			// Initialize zebra striping and resizable widgets on the table
			widgets: [ "zebra", "resizable" ],
			widgetOptions: {
			  resizable_addLastColumn : false
			}
		  });

		  $("table:last").tablesorter({
			theme : 'default',
			// Initialize zebra striping and resizable widgets on the table
			widgets: [ "zebra", "resizable" ],
			widgetOptions: {
			  resizable: false
			}
		  });

		});
	</script>
	
	<script type="text/javascript">
			
		var $table = $('table'),
		checkboxColumn = 8;         // only accept checkboxes on the 7th column

		//checkboxes updates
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

		  $(".slider-arrow").html('<img src="../images/hide.png" width="12">');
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

		  $(this).html('<img src="../images/show.png" width="12"/>').removeClass('hide').addClass('show');    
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
			
		  $(this).html('<img src="../images/hide.png" width="12"/>').removeClass('show').addClass('hide');
		  $.cookie('navigation', 'hide', { expires: 30 });
		}
    });
	});
	
	</script>
	
	
	<script type="text/javascript"> 
	
	// Slide Filter Navigation
	
	$(function(){
	
	if($.cookie('filter_nav') == "show") {

		$('.item_body').animate({
			top: "-160px"
		}, 0, function() {
			$(".filter").animate({
				  opacity: "0"
			}, 0);								
		});
					  
		$('.slider-filter-arrow').html('<img src="../images/down.png" width="12"/>;');
	}		
	
	$('.slider-filter-arrow').click(function(){
		if($.cookie('filter_nav') == "show"){

				// Show Navigation before it slide
					
					$('.item_body').animate({
						top: "0px"
					}, 'normal', function() {
						$(".filter").animate({
							  opacity: "1"
						}, 'normal');								
					});
		  
		  $(this).html('<img src="../images/upp.png" width="12"/>;').removeClass('hide').addClass('show');
		  $.cookie('filter_nav', 'hide', { expires: 30 });
        }
        else {   	
				// Show Navigation before it slide
				$(".filter").animate({
					  opacity: "0"
					  }, 'normal', function() {
							$('.item_body').animate({
								top: "-160px"
							}, 'normal');
					  });	
				
								
		  $(this).html('<img src="../images/down.png" width="12">').removeClass('show').addClass('hide');    
		  $.cookie('filter_nav', 'show', { expires: 30 });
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

		<a href="#homecont" class="cd-top"></a>

		<script type="text/javascript">
			jQuery(document).ready(function($){
				// browser window scroll (in pixels) after which the "back to top" link is shown
				var offset = 300,
					//browser window scroll (in pixels) after which the "back to top" link opacity is reduced
					offset_opacity = 1200,
					//duration of the top scrolling animation (in ms)
					scroll_top_duration = 700,
					//grab the "back to top" link
					$back_to_top = $('.cd-top');

				//hide or show the "back to top" link
				$(window).scroll(function(){
					( $(this).scrollTop() > offset ) ? $back_to_top.addClass('cd-is-visible') : $back_to_top.removeClass('cd-is-visible cd-fade-out');
					if( $(this).scrollTop() > offset_opacity ) { 
						$back_to_top.addClass('cd-fade-out');
					}
				});

				//smooth scroll to top
				$back_to_top.on('click', function(event){
					event.preventDefault();
					$('body,html').animate({
						scrollTop: 0 ,
					 	}, scroll_top_duration
					);
				});

			});
		</script>	
	
	</body>

</html>