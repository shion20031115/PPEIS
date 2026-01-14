<html lang="en">
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Search | PPEIS</title>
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
			
		<script type="text/javascript" src="script/typeahead/typeahead.js"></script>
		<script type="text/javascript" src="script/typeahead/global.js"></script>
		<script type="text/javascript" src="script/checkbox.js"></script>
		<link rel="stylesheet" href="script/typeahead/global.css"/>
</head>
<body>
	<div id="cover"></div>
<?php

	require_once 'set.php';
	$sys = new System();
		
	include_once 'includes/page/header.php';
	
    echo' <div class="header">
            <section>
                <header class="logo reportslogo">
                <img src="../images/bg.png" width="50"> '.$title.' <span>NEDA R02</span>               
                </header>
                                
                <div class="prof">
                    <img src="../images/avatar.png" /><div><div>'.$name.'</div><br/>'.$type.'</div>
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

			<div class="btm">PPE Inventory System Version 2.0d</div>
							
			</section>
			
			
			<a href="javascript:void(0);" class="slider-arrow show"><img src="../images/show.png" width="12"></a>
			
			<section class="content">
			<div id="crumbs">
				<ul>
					<li><a href="../dashboard/reports.php"><img src="../images/report.png" width="16"> REPORTS</a></li>
					<li><a href="../dashboard/settings.php"><img src="../images/settings.png" width="16"> SETTINGS</a></li>
					<li><a href="../dashboard/logout.php")><img src="../images/logout.png" width="16"> LOGOUT</a></li>
				</ul>

				</div>

			<div class="mlinks">
				<a href="../dashboard/items.php?cat=221"><img src="../images/hide.png" width="16"> BACK</a>
			</div>

				';

			
		

require_once 'set.php';
//include_once 'includes/page/navigation.php';
include_once 'includes/functions/category.php';

$act   = new Actions();	
$query = $sys->query();

echo '<div class="filter"><form action="advancesearch.php" method="GET">';

echo '<input class="input_box" type="text" name="keyword" id="name" placeholder="Keywords for Advanced Search Mode"/><br>';
//echo '<div class="filter_view">ADV. SEARCH:</div>';
echo '<div class="filter_box">TYPE:<br/><div class="filter_place">';
category($sys, 'particulars', 'group1');
echo '</div></div><div class="filter_box">PLACE AT:<br/><div class="filter_place">';
category($sys, 'place', 'group2');
echo '</div></div><div class="filter_box">STATUS:<br/><div class="filter_place">';
category($sys, 'status', 'group3');
echo '</div></div><div class="filter_box">ISSUED TO:<br/><div class="filter_place">';
category($sys, 'employee', 'group4');

echo '</div></div><div class="filter_box"><div class="filter_sortcol">';

echo 'SORT BY:<br/><div class="filter_def">';
echo '<select name="sortCol" class="sort-select">';
echo '<option value="tbl_items.name">Item Name</option>';
echo '<option value="tbl_items.property_num">Property Number</option>';
echo '<option value="tbl_items.unit_val">Unit Value</option>';
echo '<option value="tbl_items.date_acquired">Date Acquired</option>';
echo '<option value="tbl_employee.employee">Issued To</option>';
echo '<option value="tbl_items_particulars.particulars">Particulars</option>';
echo '<option value="tbl_items_place.place">Place</option>';
echo '<option value="tbl_items_status.status">Status</option>';
echo '</select><br/><br/><br/>';

echo '<select name="sort" class="sort-select mt5">';
echo '<option value="ASC">Ascending</option>';
echo '<option value="DESC">Descending</option>';
echo '</select></div></div></div>';

echo '<div class="filter_box"><div class="filter_added">DATE:<br/>';
echo '<div class="filter_def"><select name="date_added" class="date-select">';
echo '<option value="any">Any date</option>';
echo '<option value="yesterday">Yesterday</option>';
echo '<option value="weekago">A week ago</option>';
echo '<option value="monthago">A month ago</option>';
echo '<option value="yearago">A year ago</option>';
echo '</select></div></div></div>';

echo '<button class="adv_search" type="submit" name="search"><img src="../images/search.png" width="16"> Search</button>';
echo '</form></div>';
/*if (isset($_GET['search'])) {*/
    if (isset($_GET['particulars']) AND isset($_GET['place']) AND isset($_GET['status']) AND isset($_GET['employee'])) {
        
        $hint        = Filter::stripPOST($_GET['keyword']);
        $particulars = $_GET['particulars'];
        $place       = $_GET['place'];
        $status      = $_GET['status'];
        $employee    = $_GET['employee'];
        $date        = $_GET['date_added'];
        $sortbyCol   = $_GET['sortCol'];
        $sortby      = $_GET['sort'];
        
        $hints = array(
            'key' => $hint,
            'particulars' => $particulars,
            'place' => $place,
            'status' => $status,
            'employee' => $employee,
            'date' => $date,
            'sortCol' => $sortbyCol,
            'sort' => $sortby,
            'show' => 100000
        );

        $acc = 'tbl_items.particulars_id';

        if(isset($_GET['page'])){
            $currentPage = $_GET['page'];
        } else{
            $currentPage  = 1;
        }
        $act ->view($acc, $currentPage, $hints);
        $setpage = 'advancesearch';
        $queryMe  = 'keyword='.$hint;
        $queryMe .= '&particulars[]='.implode('&particulars[]=', $particulars);
        $queryMe .= '&place[]='.implode('&place[]=', $place);
        $queryMe .= '&status[]='.implode('&status[]=', $status);
        $queryMe .= '&employee[]='.implode('&employee[]=', $employee);
        $queryMe .= '&date_added='.$date;
        $queryMe .= '&sortCol='.$sortbyCol;
        $queryMe .= '&sort='.$sortby;
       
		echo '<div class="result-for"><div class="res-for">Search result for "<b>'. $hint. '</b>"...</div>';
        include_once 'includes/functions/searchItemsView.php';
        $paging = new Paging();
        
		echo '<div class="paging">';
		$numpage = $paging->searchPaging($hint);
		
//			showPage($setpage, $queryMe, $currentPage, $numpage);		
		
		echo '</div></div>';
    } else {
        echo '<div class="result-for"><div class="res-for">Please fill-in and check necessary information</div></div>';
    }
/*}*/
function showPage($setpage, $queryString, $currentPage, $numpage){
    echo '<a href="'.$setpage.'.php?'.$queryString.'&page=1">First</a>';
        if($currentPage > 5 && $currentPage < $numpage){
            echo '<a href="'.$setpage.'.php?'.$queryString.'&page='.($currentPage - 1).'"><<</a>';
            for($b = $currentPage; $b <= ($currentPage + 4) && $b <= $numpage; $b++){            
                echo '<a href="'.$setpage.'.php?'.$queryString.'&page='.$b.'">'.$b.'</a>';
            }

            if(($currentPage + 4) < $numpage){
                echo '<a href="'.$setpage.'.php?'.$queryString.'&page='.($currentPage + 4).'>>></a>';
                echo '...<a href="'.$setpage.'.php?'.$queryString.'&page='.$numpage.'">'.$numpage.'</a>';
            }
        }else{
            if(($currentPage) > 1){
                echo '<a href="'.$setpage.'.php?'.$queryString.'&page='.($currentPage - 1).'"><<</a>';
            }
            for($b = $currentPage; $b <= ($currentPage + 4) && $b <= $numpage; $b++){            
                echo '<a href="'.$setpage.'.php?'.$queryString.'&page='.$b.'">'.$b.'</a>';
            }   
            if(($currentPage + 4) < $numpage){
                echo '...<a href="'.$setpage.'.php?'.$queryString.'&page='.$numpage.'">'.$numpage.'</a>';
            }
        }
        echo '<a href="'.$setpage.'.php?'.$queryString.'&page='.$numpage.'">Last</a>';            
}


function userNotification($id, $sys){
		$count = $sys->getUnApprovedItems();
		$notification = ($count == 0 ) ? '<img src="../images/notif.png" /> No Pending Item' : '<a href="items_approval.php"><img src="../images/notif.png" /> '. $count . ' Pending Item'.(($count>1) ? 's' : '').'</a>';
		echo $notification;
	}
?>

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
					  
		$('.slider-filter-arrow').html('&dArr;');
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
		  
		  $(this).html('&uArr;').removeClass('hide').addClass('show');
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
				
								
		  $(this).html('&dArr;').removeClass('show').addClass('hide');    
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