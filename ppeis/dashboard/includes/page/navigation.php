<?php 
$sys = new System();
include_once 'includes/page/header.php';

echo' <div class="header">
		<section>
			<header class="logo">
				<img src="../images/bg.png" width="50"> '.$title.'<span>NEDA R02</span>				
			</header>
			<div class="notif">';

				userNotification($id, $sys);

			
			echo '</div>';


		echo '
		';
			echo '
			<div class="prof">
				<img src="../images/avatar.png" /><div><div>'.$name.'</div><br/>'.$type;
				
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

				echo '</div>';

	

		echo'</div>

		<div class="btm">PPE Inventory System</div>
						
		</section>
		
		
		<a href="javascript:void(0);" class="slider-arrow show"><img src="../images/show.png" width="12"></a>
	
		';
?>
