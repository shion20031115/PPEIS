<!DOCTYPE html>
<html>
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Reports | PPEIS</title>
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
    $sys = new System();
    

    $stat = new Statistics();
    include_once 'includes/functions/category.php';
    include_once 'includes/functions/itemsAction.php';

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

    echo '<section class="content">
            <div class="reports-nav" align="right">
            <div id="crumbs">
                <ul>
                    <li><a href="../dashboard/items.php?cat=221"><img src="../images/dashboard.png" width="16"> dashboard</a></li>
                    <li><a href="../dashboard/settings.php"><img src="../images/settings.png" width="16"> SETTINGS</a></li>
                    <li><a href="../dashboard/logout.php")><img src="../images/logout.png" width="16"> LOGOUT</a></li>
                </ul>';

            echo '</div></div></section>';


    echo '<div class="report-holder">';
    echo '<pagetitle>Reports</pagetitle>';
        depreciationWorksheet($sys);
        IIR($sys);
        perAccount($sys);
    echo '</div>';

function summary($sys){
    echo '<div class="report" style="padding-bottom:50px;">';
    echo '<h2><p><strong>Summary Report on Physical Count</strong></p></h2>';
    echo '<h5><i>Generate Summary Report on Physical Count of Property, Plant and Equipment</i></h5>';
    echo '<form action="print.php" method="GET" target="_blank">';
    echo '<div class="rows">
            <function>'.itemsYear($sys).'</function>
            <function>'.funding($sys).'</function>
            <function>'.status($sys).'</function>
        </div>';

    echo '<input type="submit" class="generateInput" name="generatePCS" value="Generate">';
    echo '</form>';
    echo '<hr/>';
    echo '</div>';
}

function perAccount($sys){
    echo '<div class="report">';
    echo '<h2><p><strong>Physical Count</strong></p></h2>';
    echo '<h5><i>Generate Report on Physical Count of Property, Plant and Equipment</i></h5>';
    echo '<form action="print.php" method="GET" target="_blank">';

    echo '<function><h4 >Particular Details</h4></function>';
    echo '<div class="rows">
            <function>'.itemsYear($sys).'</function>
            <function>'.particulars($sys).'</function>
            <function>'.funding($sys).'</function>
        </div>';
    echo '<function><h4>Signatories</h4></function>';
    echo '<div class="rows">
            <function>'.preparedBy($sys).'</function>
            <function>'.approvedBy($sys).'</function>
        </div>';


    echo '<div class="rows">
            <function>'.certifiedBy1($sys).'</function>
            <function>'.certifiedBy2($sys).'</function>
        </div>';

    echo '<input type="submit" class="generateInput" name="generatePC" value="Generate">';
    echo '</form>';   
    echo '<hr/>';
    echo '</div>';
}

function depreciationWorksheet($sys){
    echo '<div class="report">';
    echo '<h2><p><strong>Depreciation Worksheet</strong></p></h2>';
    echo '<h5><i>Generate Depreciation Worksheet on Property, Plant and Equipment</i></h5>';
    echo '<form action="print.php" method="GET" target="_blank">';

    echo '<function><h4>For Depreciation</h4></function>';
    echo '<div class="rows">
            <function>'.itemsYear($sys).'</function>
            <function>'.months().'</function>
            <function>'.lifespan().'</function>
            <function>'.obselete().'</function>
        </div>';

    echo '<function><h4>Particular Details</h4></function>';
    echo '<div class="rows">
            <function>'.particulars($sys).'</function>
            <function>'.status($sys).'</function></div>
            <function>'.funding($sys).'</function>';
    echo '<input type="submit" class="generateInput" name="generateDWS" value="Generate">';
    echo '</form>';   
    echo '<hr/>';
    echo '</div>';
}

function IIR($sys){
    echo '<div class="report">';
    echo '<h2><p><strong>Inventory and Inspection Report</strong></p></h2>';
    echo '<h5><i>Generate Inventory and Inspection Report on Property, Plant and Equipment</i></h5>';
    echo '<form action="print.php" method="GET" target="_blank">';

    echo '<function><h4>For Depreciation</h4></function>';
    echo '<div class="rows">
            <function>'.itemsYear($sys).'</function>
            <function>'.months().'</function>
            <function>'.lifespan().'</function>
            <function>'.obselete().'</function>
        </div>';

    echo '<div style="height:10px"></div>';

    echo '<function><h4>Particular Details</h4></function>';
    echo '<div class="rows">
            <function>'.particulars($sys).'</function>
            <function>'.funding($sys).'</function>
        </div>';

    echo '<div style="height:10px"></div>';

    echo '<function><h4>Signatories</h4></function>';
    echo '<div class="rows">
            <function>'.requestedby($sys).'</function>
            <function>'.riab($sys).'</function>
        </div>';
    echo '<div class="rows">
            <function>'.Inspector($sys).'</function>
            <function>'.Witness($sys).'</function>
        </div>';

    echo '<input type="submit" class="generateInput" name="generateIIR" value="Generate">';
    echo '</form>';   
    echo '<hr/>';
    echo '</div>';
}



function obselete(){
    echo 'Obsolete Asset<input type="checkbox" name="obselete_asset" value="yes">';
}


function itemsYear($sys){
$sys->getItemsYear();
$query = $sys->query();
echo 'Year: <select name="year">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['year'].'">'.$r['year'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function particulars($sys){
$sys->getCategory('tbl_items_particulars');
$query = $sys->query();
echo 'Particulars: <select name="particulars">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['id'].'">'.$r['particulars'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function status($sys){
$sys->getCategory('tbl_items_status');
$query = $sys->query();
echo 'Status: <select name="status">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['id'].'">'.$r['status'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}
function funding($sys){
$sys->getCategory('tbl_items_funding');
$query = $sys->query();
echo 'Funding: <select name="fund">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['id'].'">'.$r['fund'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function months(){
    $months = array(
        "Jan" => '01',
        "Feb" => '02',
        "Mar" => '03',
        "Apr" => '04',
        "May" => '05',
        "Jun" => '06',
        "Jul" => '07',
        "Aug" => '08',
        "Sep" => '09',
        "Oct" => '10',
        "Nov" => '11',
        "Dec" => '12'
        );
    echo 'Month: <select name="month">';
    foreach ($months as $month => $val) {
        echo '<option value="' . $val . '">' . $month . '</option>';
    }
    echo '</select><spacer></spacer>';
}

function lifespan(){
    echo 'Lifespan: <select name="lifespan">';
    for($x = 1;$x<=15;$x++){
        echo '<option value="'.$x.'">'.$x.'</option>';
    }
    echo '</select><spacer></spacer>';
}

function requestedby($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo 'Requested By: <select name="requestedby">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function riab($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo 'Requested for Inspection and Approved by: <select name="riab">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function Inspector($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo 'Inspected by: <select name="Inspector">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function Witness($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo 'Witness: <select name="Witness">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}


function preparedBy($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo 'Prepared By: <select name="preparedBy">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function certifiedBy1($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo 'Certified Correct: <select name="certifiedBy1">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}

function certifiedBy2($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo '<select name="certifiedBy2">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}


function approvedBy($sys){
$sys->getCategory('tbl_employee');
$query = $sys->query();
echo 'Approved By: <select name="approvedBy">';
    if ($query->rowCount()){
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<option value="'.$r['employee'].'">'.$r['employee'].'</option>';
        }
    }
echo '</select><spacer></spacer>';
}


?>

        <a href="#homecont" class="cd-top">Top</a>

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