<!DOCTYPE html>
<html>
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Reports | PPEIS</title>
        <link rel="stylesheet" type="text/css" href="../style.css" />
        <link rel="icon" href="../images/logo.png">
        <link href='https://fonts.googleapis.com/css?family=Raleway' rel='stylesheet' type='text/css'>

        <script type="text/javascript" src="../js/jquery-2.1.3.js"></script>
        <script type="text/javascript" src="../js/jquery.cookie.js"></script>
    
        <script type="text/javascript" src="../js/tooltip/tooltip.js"></script>
		<script type="text/javascript" src="../files/jquery-ui-1.11.2.custom/jquery-ui.js"></script>
		<link rel="stylesheet" type="text/css" href="../files/jquery-ui-1.11.2.custom/jquery-ui.css"/>
            
        <link rel="stylesheet" href="../css/theme.default.css">
        <link rel="stylesheet" href="../css/jquery.dialog.css">
        <link rel="stylesheet" href="../js/tooltip/tooltip.css">
        
        <!-- tablesorter plugin -->
        <script type="text/javascript" src="../js/jquery.tablesorter.js"></script>
        <script type="text/javascript" src="../js/jquery.tablesorter.widgets.js"></script>
        <script type="text/javascript" src="../js/jquery.dialog.js"></script>
        <script type="text/javascript" src="../js/date_time.js"></script>   
    
        <script type="text/javascript" src="script/checkbox.js"></script>
            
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
				$( "#disposal" ).datepicker({
					dateFormat:'yy-mm-dd'
					});
			});		

			function func() {
				var elem = document.getElementById("stat");

					if(elem.value == "Serviceable") {
						document.getElementById("hi").style.visibility = "hidden"; 
						document.getElementById("hid").style.visibility = "hidden"; 
						document.getElementById("hid1").style.visibility = "hidden"; 
					} else if(elem.value == "Unserviceable") {
						document.getElementById("hi").style.visibility = "hidden"; 
						document.getElementById("hid").style.visibility = "visible"; 
						document.getElementById("hid1").style.visibility = "visible"; 
					}
					else{
						document.getElementById("hi").style.visibility = "visible"; 
						document.getElementById("hid").style.visibility = "hidden"; 
						document.getElementById("hid1").style.visibility = "hidden";						
					}
			}
		</script>
	</head>
	
	<body>
    <div id="cover"></div>

<?php
	include 'db_conn.php';
	date_default_timezone_set('Asia/Manila');
    require_once 'set.php';
    $sys = new System();
    $stat = new Statistics();
    include_once 'includes/page/header.php';
    include_once 'includes/functions/category.php';
    include_once 'includes/functions/itemsAction.php';	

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
			date_declared_unserviceable,date_of_depreciation,date_disposed,rem_gen 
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
		$date_disposed=$res['date_disposed'];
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
			if(empty($date_dec_unserv)){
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
			if(strtotime($date_dec_unserv) < strtotime($date_ac)){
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
		$disposal=$_POST['disposal'];
		$remarks=$_POST['remarks'];
		$place=$_POST['place'];
		$stat=$_POST['stat'];
		$issued=$_POST['issued'];
		$funding=$_POST['funding'];
		
		if(dateReq()){
			echo "<center><div class='respond'>You have selected Unserviceable as status. Please Specify Date Declared Unserviceable.</div></center>";
		}
		elseif(invalidAcquiredDate()){
			echo "<center><div class='respond'>Invalid Acquired Date.</div></center>";
		}
		elseif(isUnserviceable()){
			echo "<center><div class='respond'>Date of Depreciation or Date Declared Unserviceable is greater than the current Date.</div></center>";
		}
		elseif(depLesser()){
			echo "<center><div class=respond'>Depreciation or Date Declared Unserviceable is ahead than the date acquired.</div></center>";
		}
		elseif($stat=='Serviceable'){
				updateFK($sel_unit,':unit',$unit,$up_unit_id,':uid',':id',$id);
				updateFK($sel_status,':status',$stat,$up_status_id,':sid',':id',$id);
				updateFK($sel_place,':place',$place,$up_place_id,':pid',':id',$id);
				updateFK($sel_issue,':emp',$issued,$up_issued_id,':issued',':id',$id);
				updateFK($sel_fund,':fund',$funding,$up_fund_id,':fid',':id',$id);

				$date_dec_unserv='0000-00-00';
				$date_of_dep='0000-00-00';
				$disposal='0000-00-00';
				$qupdate="update tbl_items set name=:name,description=:desc,serial_num=:sn,property_num=:prop,
							unit_val=:unitval,date_acquired=:date_ac,date_declared_unserviceable=:date_dec_unserv,
							date_of_depreciation=:date_of_dep,date_disposed=:disposal,rem_gen=:rem_gen where id=:id;";
				$qstmt=$str_conn->prepare($qupdate);
				$qstmt->bindParam(':name',$itemname);
				$qstmt->bindParam(':desc',$desc);
				$qstmt->bindParam(':sn',$serial);
				$qstmt->bindParam(':prop',$prop_num);
				$qstmt->bindParam(':unitval',$unit_val);
				$qstmt->bindParam(':date_ac',$date_ac);
				$qstmt->bindParam(':date_dec_unserv',$date_dec_unserv);
				$qstmt->bindParam(':date_of_dep',$date_of_dep);
				$qstmt->bindParam(':disposal',$disposal);
				$qstmt->bindParam(':rem_gen',$remarks);
				$qstmt->bindParam(':id',$id);
				$qstmt->execute();
				if($qstmt){
					echo "<center><div class='respond'>Update successful. Please Wait.....</div></center>";
					header('refresh:1;url=items.php?cat=221');
				}
		}
		elseif($stat=='Unserviceable'){
				$disposal='0000-00-00';
				updateFK($sel_unit,':unit',$unit,$up_unit_id,':uid',':id',$id);
				updateFK($sel_status,':status',$stat,$up_status_id,':sid',':id',$id);
				updateFK($sel_place,':place',$place,$up_place_id,':pid',':id',$id);
				updateFK($sel_issue,':emp',$issued,$up_issued_id,':issued',':id',$id);
				updateFK($sel_fund,':fund',$funding,$up_fund_id,':fid',':id',$id);
		
				$qupdate="update tbl_items set name=:name,description=:desc,serial_num=:sn,property_num=:prop,
							unit_val=:unitval,date_acquired=:date_ac,date_declared_unserviceable=:date_dec_unserv,
							date_of_depreciation=:date_of_dep,date_disposed=:disposal,rem_gen=:rem_gen where id=:id;";
				$qstmt=$str_conn->prepare($qupdate);
				$qstmt->bindParam(':name',$itemname);
				$qstmt->bindParam(':desc',$desc);
				$qstmt->bindParam(':sn',$serial);
				$qstmt->bindParam(':prop',$prop_num);
				$qstmt->bindParam(':unitval',$unit_val);
				$qstmt->bindParam(':date_ac',$date_ac);
				$qstmt->bindParam(':date_dec_unserv',$date_dec_unserv);
				$qstmt->bindParam(':date_of_dep',$date_of_dep);
				$qstmt->bindParam(':disposal',$disposal);
				$qstmt->bindParam(':rem_gen',$remarks);
				$qstmt->bindParam(':id',$id);
				$qstmt->execute();
				if($qstmt){
					echo "<center><div class='respond'>Update successful. Please Wait.....</div></center>";
					header('refresh:1;url=items.php?cat=221');
				}
		}
		elseif($stat=='Disposed'){
				updateFK($sel_unit,':unit',$unit,$up_unit_id,':uid',':id',$id);
				updateFK($sel_status,':status',$stat,$up_status_id,':sid',':id',$id);
				updateFK($sel_place,':place',$place,$up_place_id,':pid',':id',$id);
				updateFK($sel_issue,':emp',$issued,$up_issued_id,':issued',':id',$id);
				updateFK($sel_fund,':fund',$funding,$up_fund_id,':fid',':id',$id);
		
				$qupdate="update tbl_items set name=:name,description=:desc,serial_num=:sn,property_num=:prop,
							unit_val=:unitval,date_acquired=:date_ac,date_declared_unserviceable=:date_dec_unserv,
							date_of_depreciation=:date_of_dep,date_disposed=:disposal,rem_gen=:rem_gen where id=:id;";
				$qstmt=$str_conn->prepare($qupdate);
				$qstmt->bindParam(':name',$itemname);
				$qstmt->bindParam(':desc',$desc);
				$qstmt->bindParam(':sn',$serial);
				$qstmt->bindParam(':prop',$prop_num);
				$qstmt->bindParam(':unitval',$unit_val);
				$qstmt->bindParam(':date_ac',$date_ac);
				$qstmt->bindParam(':date_dec_unserv',$date_dec_unserv);
				$qstmt->bindParam(':date_of_dep',$date_of_dep);
				$qstmt->bindParam(':disposal',$disposal);
				$qstmt->bindParam(':rem_gen',$remarks);
				$qstmt->bindParam(':id',$id);
				$qstmt->execute();
				if($qstmt){
					echo "<center><div class='respond'>Update successful. Please Wait.....</div></center>";
					header('refresh:1;url=items.php?cat=221');
				}
		}
	}
	elseif(isset($_POST['cancel'])){
					header('refresh:1;url=items.php?cat=221');
		exit();
	}
?>

<?php


    echo' <div class="header">
            <section>
                <header class="logo reportslogo">
                <img src="../images/logo.png" width="50">'.$title.' <span>NEDA R02</span>               
                </header>
                                
                <div class="prof">
                    <img src="../images/avatar.png" /><div><div>'.$name.'</div><br/></div>
                </div>
            </section>
          </div>';

    echo '<section class="content">
            <div class="reports-nav" align="right">
            <div id="crumbs">
                <ul>
                    <li><a href="../dashboard/items.php?cat=221"><img src="../images/dashboard.png" width="16"> dashboard</a></li>
                    <li><a href="../dashboard/settings.php"><img src="../images/settings.png" width="16"> SETTINGS</a></li>
                    <li><a href="../dashboard/logout.php")><img src="../images/logout.png" width="16"> LOGOUT</a></li>
                </ul>';

            echo '</div></div></section>';

echo '<div class="add_title" style="margin-top:5%;">UPDATING "<strong>'.$itemname.'</strong>" ITEM</div>';
?>
	<div class="update edit-item" style="margin-top: 70px;">
		<form method="post" action="<?php $_PHP_SELF ?>">
				<div class="item_update"><h4>General Info.</h4></div>
				<div class="item_update"><div class="left">Item Name:</div><div class="right"><input type="text" name="name" value="<?php echo $itemname;?>" required></div></div>
				<div class="item_update"><div class="left">Description:</div><div class="right"><input type="text" name="desc" value="<?php echo $desc;?>" required></div></div>
				<div class="item_update"><div class="left">Unit:</div><div class="right"><select class="css-select" name="unit" class="custom-edit-select"><option><?php echo getFK($query_unit,':id',$id,'unit');?></option><?php while($row=$qu->fetch()):?><option><?php echo $row['unit'];?></option><span class="holder"></span><?php endwhile; ?></select></div></div>
				<div class="item_update"><div class="left">Serial Number:</div><div class="right"><input type="text" name="serial" value="<?php echo $serial;?>" required></div></div>
				<div class="item_update"><div class="left">Property Number:</div><div class="right"><input type="text" name="prop_num" value="<?php echo $prop_num;?>" required></div></div>
				<div class="item_update"><div class="left">Unit Value:</div><div class="right"><input type="text" name="unit_val" value="<?php echo $unit_val;?>" required></div></div>
				<div class="item_update"><div class="left">Date Acquired:</div><div class="right"><input type="text" id="date_ac" name="date_ac" value="<?php echo $date_ac;?>" required></div></div>
				<div class="item_update"><div class="left">Item Status:</div><div class="right"><select onchange="func()" id="stat" class='css-select' name="stat" class="custom-edit-select"><?php while($row=$qs->fetch()):?><option><?php echo $row['status'];?></option><span class="holder"></span><?php endwhile; ?></select></div></div>

				<div class="item_update" id="hi" style="visibility:hidden;"><div class="left">Date of Disposal:</div><div class="right" id="hi"><input id="disposal" type="text" name="disposal" value="<?php echo $date_disposed;?>"></div></div>



				<div class="item_update" id="hid" style="visibility:hidden;"><div class="left">Date Declared Unserviceable:</div><div class="right" id="hid"><input id="date_dec_unserv" type="text" name="date_dec_unserv" value="<?php echo $date_dec_unserv;?>"></div></div>
				<div class="item_update" id="hid1" style="visibility:hidden;"><div class="left">Date of Depreciation:</div><div class="right"><input type="text" id="date_of_dep" name="date_of_dep" value="<?php echo $date_of_dep;?>"></div></div>
				<div class="item_update"><h4>Other Info.</h4></div>
				<div class="item_update"><div class="left">General Remarks:</div><div class="right"><textarea maxlength="300" name="remarks"><?php echo $remarks;?></textarea></div></div>
				<div class="item_update"><div class="left">Placed at:</div><div class="right"><select class="css-select" name="place" class="custom-edit-select"><option><?php echo getFK($query_pl,':id',$id,'place');?></option><?php while($row=$ql->fetch()):?><option><?php echo $row['place'];?></option><span class="holder"></span><?php endwhile; ?></select></div></div>
				<div class="item_update"><div class="left">Issued to:</div><div class="right"><select class="css-select" name="issued" class="custom-edit-select"><option><?php echo getFK($query_issued,':id',$id,'employee');?></option><?php while($row=$qe->fetch()):?><option><?php echo $row['employee'];?></option><span class="holder"></span><?php endwhile; ?></select></div></div>
				<div class="item_update"><div class="left">Funding:</div><div class="right"><select class="css-select" name="funding" class="custom-edit-select"><option><?php echo getFK($query_fund,':id',$id,'fund');?></option><?php while($row=$qf->fetch()):?><option><?php echo $row['fund'];?></option><span class="holder"></span><?php endwhile; ?></select></div></div>
				<div class="item_update" style="margin-top: 15px;"><div class="left"></div><div class="right"><button class="updateitem" type="submit" name="update">Update Item</button><button class="updateitem" type="submit" name="cancel">Cancel</button></div></div>

		</form>
	</div>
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