<html lang="en">
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>See All Result/s</title>
		<link rel="stylesheet" type="text/css" href="/style.css" />
		<script type="text/javascript" src="/js/jquery-2.1.3.js"></script>
		<script type="text/javascript" src="/js/jquery.cookie.js"></script>
	
		<script type="text/javascript" src="/js/tooltip/tooltip.js"></script>

		<link rel="stylesheet" href="../css/theme.default.css">
		<link rel="stylesheet" href="../css/jquery.dialog.css">
		<link rel="stylesheet" href="../js/tooltip/tooltip.css">
		
		<!-- tablesorter plugin -->
		<script type="text/javascript" src="../js/jquery.tablesorter.js"></script>
		<script type="text/javascript" src="../js/jquery.tablesorter.widgets.js"></script>
		<script type="text/javascript" src="/js/jquery.dialog.js"></script>
		<script type="text/javascript" src="/js/date_time.js"></script>	
	
		<!-- Additional -->
		<script type="text/javascript" src="script/checkbox.js"></script>
		
		<link rel="stylesheet" type="text/css" href="../files/jquery-ui-1.11.2.custom/jquery-ui.css"/>
		<script type="text/javascript" src="../files/jquery-ui-1.11.2.custom/jquery-ui.js"></script>
</head>
<body>
	<div id="cover"></div>
<?php

require_once 'set.php';
$act = new Actions();

function userNotification($id, $sys){
		$count = $sys->getUnApprovedItems();
		$notification = ($count == 0 ) ? '<img src="/images/notif.png" /> No Pending Item' : '<a href="items_approval.php"><img src="/images/notif.png" /> '. $count . ' Pending Item'.(($count>1) ? 's' : '').'</a>';
		echo $notification;
	}
			
			
if (isset($_GET['search'])) {
    $hint = Filter::stripPOST($_GET['search']);
    searchItems($act, $hint);
} else {

		include_once 'includes/page/navigation.php';

			echo '<section class="content">
				<div id="crumbs">
				
				<ul>
					<li><a href="/dashboard/dashboard.php">HOME</a></li>
					<li><a href="/dashboard/reports.php">REPORTS</a></li>
					<li><a href="/dashboard/settings.php">SETTINGS</a></li>
					<li><a href="/dashboard/logout.php")>LOGOUT</a></li>
				</ul>';

			echo '</div>
			
					<div class="mlinks">
						<a href="/dashboard/advancesearch.php">ADVANCED SEARCH</a>
					</div>
					
			<div id="clear"></div>';
			
			include_once 'includes/page/user.php';
			include_once 'includes/functions/insert.php';
			
            $particulars[0]  = 'tbl_items.particulars_id';           
            $place[0]  = 'tbl_items.place_id';
            $status[0] = 'tbl_items.status_id';
            $issued_to[0] = 'tbl_items.rem_issued_to_id';
            $date      = 'tbl_items.date_added';
            $column    = 'tbl_items.description';
            $order     = 'ASC';
            $hint      = $_GET['hint'];

           $currentPage = (isset($_GET['page'])) ? $page = $_GET['page'] : $page = '1';
            
            $filters = array(
                'particulars' => $particulars,
                'place' => $place,
                'status' => $status,
                'employee'=> $issued_to,
                'date' => $date,
                'sortCol' => $column,
                'sort' => $order,
                'key' => $hint,
                'page' => $page,
                'show'=>10
            );
        $acc = 'tbl_items.particulars_id';
        
     $act->view($acc, $currentPage, $filters);
     $setpage = 'search';
    echo '<div class="result-for"><div class="res-for">Search result for "'. $hint. '"</div></div>';
    
	include_once 'includes/functions/searchItemsView.php';
	
    $paging = new Paging();
    $numpage = $paging->searchPaging($hint);
	
	echo '<div class="paging">';
		showPage($setpage, $queryMe = '', $currentPage, $numpage);
	echo '</div>';
	
}

function searchItems($act, $hint) {
    $act->basicSearch($hint);
    $query = $act->query();
    if ($query->rowCount()) {
		$count  = $query->rowCount();
			$result = '<div class="res-res">'.$count.' result'.(($count > 1) ? 's':'').' for "<strong>'.$hint.'</strong>"</div>';
			echo $result;
			for($i  = 0;$i<3 && $i < $count;$i++){
				$rc = $query->fetch(PDO::FETCH_ASSOC);
				echo '<a id="res-link" href="view.php?id=' . $rc['id'] . '"><div class="res-item"><div class="res-image"><img src="../dashboard/images/items/'.$rc['image'].'"/></div><div class="res-details"><div class="res-desc">' . $rc['name'] . '</div><div class="res-info">' . Functions::dateToStr($rc['date_acquired']) . ' &middot; ' . $rc['particulars'] . ' &middot; ' . $rc['place'] . ' &middot; ₱'.Functions::formatNumberMoney($rc['unit_val']).'</div></div></div></a>'; 
				echo '<div style="clear:both"></div>';
			}
			$showAll =  ($count > 1) ? '<div class="res-view"><a href="search.php?hint='.$hint.'">Show all</a></div>' : '';
			echo $showAll;
		
    } else {
        echo '<div class="res-none">No result for "<strong>'.$hint.'</strong>"</div>';
    }
}

function showPage($setpage, $queryString, $currentPage, $numpage){
    global $hint;
    echo '<a href="'.$setpage.'.php?hint='.$hint.'&page=1">First</a>';
    if($currentPage > 5 && $currentPage < $numpage){
        echo '<a href="'.$setpage.'.php?page='.($currentPage - 1).'&hint='.$hint.'"><<</a>';
        for($b = $currentPage; $b <= ($currentPage + 4) && $b <= $numpage; $b++){            
            echo '<a href="'.$setpage.'.php?page='.$b.'&hint='.$hint.'">'.$b.'</a>';
        }

        if(($currentPage + 4) < $numpage){
            echo '<a href="'.$setpage.'.php?page='.($currentPage + 4).'&hint='.$hint.'">>></a>';
            echo '...<a href="'.$setpage.'.php?page='.$numpage.'&hint='.$hint.'">'.$numpage.'</a>';
        }

    }else{
        if(($currentPage) > 1){
            echo '<a href="'.$setpage.'.php?hint='.$hint.'&page='.($currentPage - 1).'"><<</a>';
        }
        for($b = $currentPage; $b <= ($currentPage + 4) && $b <= $numpage; $b++){            
            echo '<a href="'.$setpage.'.php?hint='.$hint.'&page='.$b.'">'.$b.'</a>';
        }   
        if(($currentPage + 4) < $numpage){
            echo '...<a href="'.$setpage.'.php?hint='.$hint.'&page='.$numpage.'">'.$numpage.'</a>';
        }
    }
    echo '<a href="'.$setpage.'.php?hint='.$hint.'&page='.$numpage.'">Last</a>';
}

?>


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
</body>
</html>