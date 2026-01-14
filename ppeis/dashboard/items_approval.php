<html lang="en">
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Pending Items | PPEIS</title>
		<link rel="stylesheet" type="text/css" href="../style.css" />
		<link rel="icon" href="../images/logo.png">

		<script type="text/javascript" src="../js/jquery-2.1.3.js"></script>
		<script type="text/javascript" src="../js/jquery.cookie.js"></script>
	
		<script type="text/javascript" src="./js/tooltip/tooltip.js"></script>
			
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
	
include_once '/includes/page/navigation.php'; 

$type = $user->admin($id)['type'];
			
			echo '<section class="content">
			<div id="crumbs">
				<ul>
					<li><a href="../dashboard/reports.php"><img src="../images/report.png" width="16"> REPORTS</a></li>
					<li><a href="../dashboard/settings.php"><img src="../images/settings.png" width="16"> SETTINGS</a></li>
					<li><a href="../dashboard/logout.php")><img src="../images/logout.png" width="16"> LOGOUT</a></li>
				</ul>';

			echo '</div>
			
					<div class="mlinks">
						<a href="../dashboard/advancesearch.php"><img src="../images/search.png" width="16"> SEARCH</a>
						<a href="../dashboard/items.php?cat=221"><img src="../images/hide.png" width="16"> BACK</a>
					</div>
					
			<div id="clear"></div>';
			
		
showUnApprovedItems($sys, $type);

		echo '</div>';
		echo '</section>';
		
if(isset($_GET['approve'])){
	$items_id =  $_GET['approve'];
	$acts->approveItem($items_id);
	if($acts->query()){
		echo Messages::items('approved', 'successfully!');
		header('url=items_approval.php');
	}
}

if(isset($_GET['approveAll'])){
    $acts->approveAllItems();
    if($act->query()){
        echo Messages::items('approved', 'successfully!');
        header('refresh:1;url=items_approval.php');
    }
}


function showUnApprovedItems($sys, $type){
	$sys->getUnApprovedItems();
	$query = $sys->query();
	if($query->rowCount()){
	echo '<form action="" method="GET">';
  	echo '<table class="tablesorter"><thead><tr>';
        echo '<th>#</th>';
 	    echo '<th>Name</th>';
        echo '<th>Unit</th>';
 	    echo '<th>Place</th>';
        echo '<th>Unit Value</th>';
        echo '<th>Acquired</th>';
        echo '<th>Status</th>';
        echo '<th>Issued To</th>';
        echo '<th><input type="checkbox" name="all" id="all" onclick="return checkall(\'items[]\');" >Action';
				?>
					<span class="tooltipme" onclick="tooltip.pop(this, 'Click on headings title for easy sorting<br/>Resize columns by dragging between columns head')"> 
					[?]
					</span>
				<?php
		echo '</th></tr></thead>';

		$c = 0;
        while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
            $c++;
            echo '<tr id="id'.$c.'">';
            echo '<td>'.$c.'</td>';
			echo '<td>' . $rc['name'], ' (', $rc['serial_num'],') <small>', $rc['description'],'</small></td>';
            echo '<td>' . $rc['unit'] . '</td>';
			echo '<td>' . $rc['place']. '</td>';
            echo '<td>' . Functions::formatNumberMoney($rc['unit_val']) . '</td>';
            echo '<td> ' . Functions::dateToStr($rc['date_acquired']) . '</td>';
            echo '<td>' . $rc['status'] . '</td>';
            echo '<td>' . $rc['employee'] . '</td>';
            echo '<td>';
            echo '<input id="select_check" class="select_check" type="checkbox" name="items[]" value="' . $rc['id'] . '"/>';
            echo $type == '0' ? '<a href="edit.php?id=' . $rc['id'] . '"><img src="../images/edit.png"/>Edit</a>' : '&nbsp;';
            echo '';
            echo $type == '1' ? '<a href="items_approval.php?approve='.$rc['id'].'"><img src="../images/up.png"/>Approve</a>' : '&nbsp;';
            echo '</td>';
            echo '</tr>';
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
			'<div class="item-img"><img src="../dashboard/images/items/'. $rc['image'].'"/></div>'.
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
        echo '</form>';

	} else{
		echo 'No more items to approve. Redirecting you...';
		header('refresh:1;url=items.php?cat=221');
	}
}
function userNotification($id, $acts){
		$count = $acts->getUnApprovedItems();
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