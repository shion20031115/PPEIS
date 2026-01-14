<?php
	include 'db_conn.php';
	date_default_timezone_set('Asia/Manila');
	
	//the heart!!!!!!!!!!!!!!!!!!!
	$id=$_GET['id'];
	
	//queries for function getFK()
	$query_unit="select unit_id,tbl_items_unit.unit from tbl_items inner join tbl_items_unit 
				on tbl_items.unit_id=tbl_items_unit.id where tbl_items.id=:id;";
				
	$query_stat="select status_id,tbl_items_status.status from tbl_items inner join tbl_items_status 
				on tbl_items.status_id=tbl_items_status.id where tbl_items.id=:id;";
				
	$query_pl="select place_id,tbl_items_place.place from tbl_items inner join tbl_items_place 
				on tbl_items.place_id=tbl_items_place.id where tbl_items.id=:id;";
	
	$query_issued="select rem_issued_to_id,tbl_employee.employee from tbl_items inner join tbl_employee 
				on tbl_items.rem_issued_to_id=tbl_employee.id where tbl_items.id=:id;";
				
	$query_fund="select fund_id,tbl_items_funding.fund from tbl_items inner join tbl_items_funding 
				on tbl_items.fund_id=tbl_items_funding.id where tbl_items.id=:id;";
	
	
	//queries for updateFK()
	$sel_unit="select id from tbl_items_unit where unit=:unit;";
	$up_unit_id="update tbl_items set unit_id=:uid where id=:id;";
	
	$sel_status="select id from tbl_items_status where status=:status;";
	$up_status_id="update tbl_items set status_id=:sid where id=:id;";
	
	$sel_place="select id from tbl_items_place where place=:place;";
	$up_place_id="update tbl_items set place_id=:pid where id=:id;";
	
	$sel_issue="select id from tbl_employee where employee=:emp;";
	$up_issued_id="update tbl_items set rem_issued_to_id=:issued where id=:id;";
	
	$sel_fund="select id from tbl_items_funding where fund=:fund;";
	$up_fund_id="update tbl_items set fund_id=:fid where id=:id;";
	
	//fill unit combobox
	$q_unit="select unit from tbl_items_unit;";
	$qu=$str_conn->prepare($q_unit);
	$qu->execute();
	$qu->setFetchMode(PDO::FETCH_ASSOC);
	
	//fill status combobox
	$q_stat="select status from tbl_items_status;";
	$qs=$str_conn->prepare($q_stat);
	$qs->execute();
	$qs->setFetchMode(PDO::FETCH_ASSOC);
	
	//fill place combobox
	$q_pl="select place from tbl_items_place;";
	$ql=$str_conn->prepare($q_pl);
	$ql->execute();
	$ql->setFetchMode(PDO::FETCH_ASSOC);
	
	//fill place issued_to combobox
	$q_emp="select employee from tbl_employee;";
	$qe=$str_conn->prepare($q_emp);
	$qe->execute();
	$qe->setFetchMode(PDO::FETCH_ASSOC);
	
	//fill funding combobox
	$q_fund="select fund from tbl_items_funding;";
	$qf=$str_conn->prepare($q_fund);
	$qf->execute();
	$qf->setFetchMode(PDO::FETCH_ASSOC);
	
	//this will display the rows from our tbl_items where id = $id
	$query="select name,description,serial_num,property_num,date_acquired,unit_id,unit_val,
			date_declared_unserviceable,date_of_depreciation,rem_gen 
			from tbl_items where id=:id;";
	$q=$str_conn->prepare($query);
	$q->bindParam(':id',$id);
	$q->execute();
	$q->setFetchMode(PDO::FETCH_ASSOC);
	while($res=$q->fetch()){
		$itemname=$res['name'];
		$desc=$res['description'];
		$serial=$res['serial_num'];
		$prop_num=$res['property_num'];
		$unit_val=$res['unit_val'];
		$date_ac=$res['date_acquired'];
		$date_dec_unserv=$res['date_declared_unserviceable'];
		$date_of_dep=$res['date_of_depreciation'];
		$remarks=$res['rem_gen'];
	}
	if($date_of_dep==0000-00-00 && $date_dec_unserv==0000-00-00){
		$date_of_dep='';
		$date_dec_unserv='';
	}
	
	//-----FUNCTIONS-----//
	function getFK($query,$paramName,$paramValue,$fieldName){
		include 'db_conn.php';
		$id=$_GET['id'];
		$q=$str_conn->prepare($query);
		$q->bindParam($paramName,$paramValue);
		$q->execute();
		while($row=$q->fetch()){
			return $row[$fieldName];
		}
	}
	
	function dateReq(){
		$stat=$_POST['stat'];
		$date_dec_unserv=$_POST['date_dec_unserv'];
		$date_of_dep=$_POST['date_of_dep'];
		if($stat=='Unserviceable'){
			if(empty($date_dec_unserv) || empty($date_of_dep)){
				return true;
			}
			else{
				return false;
			}
		}
	}
	
	function updateFK($query1,$paramName1,$paramVal1,
						$query2,$paramName2,
						$paramName3,$itemID){
						
		include 'db_conn.php';
		$stmt=$str_conn->prepare($query1);
		$stmt->bindParam($paramName1,$paramVal1);
		$stmt->execute();
		$stmt->setFetchMode(PDO::FETCH_ASSOC);
		while($res=$stmt->fetch()){
			$fetch_data=$res['id'];
		}
		
		$stmt=$str_conn->prepare($query2);
		$stmt->bindParam($paramName2,$fetch_data);
		$stmt->bindParam($paramName3,$itemID);
		$stmt->execute();
		if($stmt){
			return $stmt;
		}
	}
	
	function invalidAcquiredDate(){
		date_default_timezone_set('Asia/Manila');
		$date_ac=$_POST['date_ac'];
		$dateNow=date('Y-m-d');
		$stat=$_POST['stat'];
			if(strtotime($date_ac) > strtotime($dateNow)){
				return true;
			}
			else{
				return false;
			}
	}
	
	function isUnserviceable(){
		$date_dec_unserv=$_POST['date_dec_unserv'];
		$date_of_dep=$_POST['date_of_dep'];
		$dateNow=date('Y-m-d');
		if(strtotime($date_dec_unserv)>strtotime($dateNow) || strtotime($date_of_dep)>strtotime($dateNow)){
			return true;
		}
		return false;
	}
	
	function depLesser(){
		$date_ac=$_POST['date_ac'];
		$date_dec_unserv=$_POST['date_dec_unserv'];
		$date_of_dep=$_POST['date_of_dep'];
		$stat=$_POST['stat'];
		if($stat=='Unserviceable'){
			if(strtotime($date_dec_unserv) < strtotime($date_ac) || strtotime($date_of_dep) < strtotime($date_ac)){
				return true;
			}
			else{
				return false;
			}
		}
	}
	//-----END FUNCTION-----//
	
	
	//-----UPDATE-------//
	if(isset($_POST['update'])){
		$itemname=$_POST['name'];
		$desc=$_POST['desc'];
		$unit=$_POST['unit'];
		$serial=$_POST['serial'];
		$prop_num=$_POST['prop_num'];
		$unit_val=$_POST['unit_val'];
		$date_ac=$_POST['date_ac'];
		$stat=$_POST['stat'];
		$date_dec_unserv=$_POST['date_dec_unserv'];
		$date_of_dep=$_POST['date_of_dep'];
		$remarks=$_POST['remarks'];
		$place=$_POST['place'];
		$stat=$_POST['stat'];
		$issued=$_POST['issued'];
		$funding=$_POST['funding'];
		
		if(dateReq()){
			echo "You have selected Unserviceable as status. Please Specify Date Declared Unserviceable and Date of Depreciation.";
		}
		elseif(invalidAcquiredDate()){
			echo "Invalid Acquired Date.";
		}
		elseif(isUnserviceable()){
			echo "Date of Depreciation or Date Declared Unserviceable is greater than the current Date.";
		}
		elseif(depLesser()){
			echo "Depreciation or Date Declared Unserviceable is ahead than the date acquired.";
		}
		elseif($stat=='Serviceable'){
				updateFK($sel_unit,':unit',$unit,$up_unit_id,':uid',':id',$id);
				updateFK($sel_status,':status',$stat,$up_status_id,':sid',':id',$id);
				updateFK($sel_place,':place',$place,$up_place_id,':pid',':id',$id);
				updateFK($sel_issue,':emp',$issued,$up_issued_id,':issued',':id',$id);
				updateFK($sel_fund,':fund',$funding,$up_fund_id,':fid',':id',$id);

				$date_dec_unserv='0000-00-00';
				$date_of_dep='0000-00-00';
				$qupdate="update tbl_items set name=:name,description=:desc,serial_num=:sn,property_num=:prop,
							unit_val=:unitval,date_acquired=:date_ac,date_declared_unserviceable=:date_dec_unserv,
							date_of_depreciation=:date_of_dep,rem_gen=:rem_gen where id=:id;";
				$qstmt=$str_conn->prepare($qupdate);
				$qstmt->bindParam(':name',$itemname);
				$qstmt->bindParam(':desc',$desc);
				$qstmt->bindParam(':sn',$serial);
				$qstmt->bindParam(':prop',$prop_num);
				$qstmt->bindParam(':unitval',$unit_val);
				$qstmt->bindParam(':date_ac',$date_ac);
				$qstmt->bindParam(':date_dec_unserv',$date_dec_unserv);
				$qstmt->bindParam(':date_of_dep',$date_of_dep);
				$qstmt->bindParam(':rem_gen',$remarks);
				$qstmt->bindParam(':id',$id);
				$qstmt->execute();
				if($qstmt){
					echo "Update successful. Please Wait.....";
					header('refresh:1;url=../dashboard/items.php?cat=211');
				}
		}
		elseif($stat=='Unserviceable'){
				updateFK($sel_unit,':unit',$unit,$up_unit_id,':uid',':id',$id);
				updateFK($sel_status,':status',$stat,$up_status_id,':sid',':id',$id);
				updateFK($sel_place,':place',$place,$up_place_id,':pid',':id',$id);
				updateFK($sel_issue,':emp',$issued,$up_issued_id,':issued',':id',$id);
				updateFK($sel_fund,':fund',$funding,$up_fund_id,':fid',':id',$id);
		
				$qupdate="update tbl_items set name=:name,description=:desc,serial_num=:sn,property_num=:prop,
							unit_val=:unitval,date_acquired=:date_ac,date_declared_unserviceable=:date_dec_unserv,
							date_of_depreciation=:date_of_dep,rem_gen=:rem_gen where id=:id;";
				$qstmt=$str_conn->prepare($qupdate);
				$qstmt->bindParam(':name',$itemname);
				$qstmt->bindParam(':desc',$desc);
				$qstmt->bindParam(':sn',$serial);
				$qstmt->bindParam(':prop',$prop_num);
				$qstmt->bindParam(':unitval',$unit_val);
				$qstmt->bindParam(':date_ac',$date_ac);
				$qstmt->bindParam(':date_dec_unserv',$date_dec_unserv);
				$qstmt->bindParam(':date_of_dep',$date_of_dep);
				$qstmt->bindParam(':rem_gen',$remarks);
				$qstmt->bindParam(':id',$id);
				$qstmt->execute();
				if($qstmt){
					echo "Update successful. Please Wait.....";
					header('refresh:1;url=../dashboard/items.php?cat=211');
				}
		}
	}
	elseif(isset($_POST['cancel'])){
		header('location:../items.php?cat=211');
		exit();
	}
?>


<!DOCTYPE html>
<html>
	<head>
    <title>Edit Item | PPEIS</title>
		<link rel="stylesheet" type="text/css" href="../style.css" />
		<link rel="icon" href="../images/logo.png">
		<link rel="stylesheet" href="../css/theme.default.css">
		<link rel="stylesheet" href="../css/jquery.dialog.css">
		<link rel="stylesheet" href="../js/tooltip/tooltip.css">
		<link rel="stylesheet" type="text/css" href="style.css">

		<script type="text/javascript" src="jquery-2.1.3.js"></script>
		<script type="text/javascript" src="jquery-ui.js"></script>
		<script>
			$("date_dec_unserv").keyup(function(){
				if($(this).val()) {
					$("#hid").hide();
				} else {
					$("#hid").show();
				}
        
			});
			
			$(function() {
				$( "#date_dec_unserv" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
				$( "#date_of_dep" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
				$( "#date_ac" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
			});		

			function func() {
				var elem = document.getElementById("stat");

					if(elem.value == "Serviceable") {
						document.getElementById("hid").style.visibility = "hidden"; 
						document.getElementById("hid1").style.visibility = "hidden"; 
					} else {
						document.getElementById("hid").style.visibility = "visible"; 
						document.getElementById("hid1").style.visibility = "visible"; 
					}
			}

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
				
				echo '</div>

				<div class="prof">
					<img src="../images/avatar.png" /><div><div>'.$name.'</div><br/>';
					/* '.$type.' */
					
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

			<div class="btm">PPEI System Version 2.0a</div>
							
			</section>
			
			
			<a href="javascript:void(0);" class="slider-arrow show">&rArr;</a>
			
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

?>
	<div id="cover"></div>
	<div align="center">
		<form method="post" action="<?php $_PHP_SELF ?>">
			<table BORDER="1">
				<tr>
					<td>Item Name</td>
					<td><input type="text" name="name" value="<?php echo $itemname; ?>" required></td>
				</tr>
				<tr>
					<td>Item Description</td>
					<td><input type="text" name="desc" value="<?php echo $desc; ?>" required></td>
				</tr>
				<tr>
					<td>Unit</td>
					<td>
						<select name="unit">
							<option>
								<?php 
									echo getFK($query_unit,':id',$id,'unit');
								?>
							</option>
						<?php while($row=$qu->fetch()): ?>
							<option><?php echo $row['unit']; ?></option>
						<?php endwhile; ?>
							
						</select>
					</td>
				</tr>
				<tr>
					<td>Serial Number</td>
					<td><input type="text" name="serial" value="<?php echo $serial; ?>" required></td>
				</tr>
				<tr>
					<td>Property Number</td>
					<td><input type="text" name="prop_num" value="<?php echo $prop_num; ?>" required></td>
				</tr>
				<tr>
					<td>Unit Vaule</td>
					<td><input type="text" name="unit_val" value="<?php echo $unit_val; ?>" required></td>
				</tr>
				<tr>
					<td>Acquired On</td>
					<td><input id="date_ac" type="text" name="date_ac" value="<?php echo $date_ac; ?>" required></td>
				</tr>
				<tr>
					<td>Item Status</td>
					<td>
						<select name="stat" id="stat" onchange="func()">
							<option>
								<?php 
									echo getFK($query_stat,':id',$id,'status');
								?>
							</option>
						<?php while($row=$qs->fetch()): ?>
							<option><?php echo $row['status']; ?></option>
						<?php endwhile; ?>
							
						</select>
					</td>
				</tr>
				<tr id="hid">
					<td>Date Declared Unserviceable</td>
					<td><div id="hid"><input id="date_dec_unserv" type="text" name="date_dec_unserv" value="<?php echo $date_dec_unserv; ?>"></div></td>
				</tr>
				<tr id="hid1">
					<td>Date of Depreciation</td>
					<td><input id="date_of_dep" type="text" name="date_of_dep" value="<?php echo $date_of_dep; ?>"></td>
				</tr>
				<tr>
					<td>General Remarks</td>
					<td><input type="text" name="remarks" value="<?php echo $remarks; ?>"></td>
				</tr>
				<tr>
					<td>Place at</td>
					<td>
						<select name="place">
							<option>
								<?php 
									echo getFK($query_pl,':id',$id,'place');
								?>
							</option>
						<?php while($row=$ql->fetch()): ?>
							<option><?php echo $row['place']; ?></option>
						<?php endwhile; ?>
							
						</select>
					</td>
				</tr>
				<tr>
					<td>Issued to</td>
					<td>
						<select name="issued">
							<option>
								<?php 
									echo getFK($query_issued,':id',$id,'employee');
								?>
							</option>
						<?php while($row=$qe->fetch()): ?>
							<option><?php echo $row['employee']; ?></option>
						<?php endwhile; ?>
							
						</select>
					</td>
				</tr>
				<tr>
					<td>Funding</td>
					<td>
						<select name="funding">
							<option>
								<?php 
									echo getFK($query_fund,':id',$id,'fund');
								?>
							</option>
						<?php while($row=$qf->fetch()): ?>
							<option><?php echo $row['fund']; ?></option>
						<?php endwhile; ?>
							
						</select>
					</td>
				</tr>
				<tr>
					<td><input type="submit" name="update" value="Update"></td>
					<td><input type="submit" name="cancel" value="Cancel"></td>
				</tr>
			</table>
		</form>
	</div>
	</body>
</html>