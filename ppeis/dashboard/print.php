<html lang="en">
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Reports | PPEIS</title>
		<link rel="stylesheet" type="text/css" href="../style.css" />
		<link rel="icon" href="../images/logo.png">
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
<body style="background:#fff;">
	<div id="cover"></div>

<?php 
require_once('set.php');
$math = new Math();


require_once('includes/functions/reportsDisplayFunction.php');


//Depreciation
if(isset($_REQUEST['generateDWS'])){  
	Depreciation($math);
}


//Depreciation
if(isset($_REQUEST['generateIIR']) || isset($_GET['page'])){  
	displayAccumulatedDepreciation($math);
}

//Per Account

if(isset($_REQUEST['generatePC'])){
    displayPhysicalCount($math);
}


//Summary

if(isset($_REQUEST['generatePCS'])){
    displaySummary($math);
}?>


</body>
</html>