<!DOCTYPE html>
<html>
<head>
    <meta charset="ASCII">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Settings | PPEIS</title>
        <link rel="stylesheet" type="text/css" href="../style.css" />
        <link rel="icon" href="../images/NEDA-logo.png">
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
    require_once '../dashboard/classes/system.php';
    $sys = new System();

	include_once 'includes/functions/settingsFunction.php';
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
                    <li><a href="../dashboard/reports.php"><img src="../images/report.png" width="16"> reports</a></li>
                    <li><a href="../dashboard/logout.php")><img src="../images/logout.png" width="16"> LOGOUT</a></li>
                </ul>';

            echo '</div></div></section>';
echo '<br />';


$settings = new System();
echo '<settingsholder>';
echo '<h1><p>SYSTEM INFORMATION & SETTINGS</p></h1>';
echo '<div class="spacing"></div>';
showSystemInformation($settings);
showSystemSettings($settings);
echo '<div class="spacer"></div>';
echo '<h1><p>ACCOUNTS & CATEGORIES</p></h1>';
echo '<div class="spacing"></div>';
echo '<div class="section2">';
echo '<p><strong><img src="../images/avatar.png" width="20"> ACCOUNTS</strong> | <a class="addbutton" href="settings.php?addAccount=true">Add</a></p>';
checkGet('addAccount', 'accounts', $settings);
echo '<div class="spacing"></div>';
echo '<p><strong><img src="../images/places.png" width="20"> PLACES</strong> | <a class="addbutton" href="settings.php?addPlaces=true">Add</a></p>';
checkGet('addPlaces', 'place', $settings);
echo '<div class="spacing"></div>';
echo '<p><strong><img src="../images/particulars.png" width="20"> PARTICULARS</strong> | <a class="addbutton" href="settings.php?addParticulars=true">Add</a></p>';
checkGet('addParticulars', 'particulars', $settings);
echo '<div class="spacing"></div>';
echo '<p><strong><img src="../images/unit.png" width="20"> UNITS</strong> | <a class="addbutton" href="settings.php?addUnit=true">Add</a></p>';
checkGet('addUnit', 'unit', $settings);
echo '<div class="spacing"></div>';
echo '<p><strong><img src="../images/status.png" width="20"> STATUS</strong> | <a class="addbutton" href="settings.php?addStatus=true">Add</a></p>';
checkGet('addStatus', 'status', $settings);
echo '<div class="spacing"></div>';
echo '<p><strong><img src="../images/employee.png" width="20"> EMPLOYEE</strong> | <a class="addbutton" href="settings.php?addEmployee=true">Add</a></p>';
checkGet('addEmployee', 'employee', $settings);
echo '<div class="spacing"></div>';
echo '<p><strong><img src="../images/position.png" width="20"> POSITION</strong> | <a class="addbutton" href="settings.php?addPosition=true">Add</a></p>';
checkGet('addPosition', 'position', $settings);
echo '<div class="spacing"></div>';
echo '<p><strong><img src="../images/fund.png" width="20"> FUNDING</strong> | <a class="addbutton" href="settings.php?addFund=true">Add</a></p>';
checkGet('addFund', 'fund', $settings);
echo '<div class="spacing"></div>';
echo '<p><a href="database/index.php"><strong>MANAGE SYSTEM DATABASE</a></strong></p>';
echo '<div class="spacing"></div>';
echo '</div>';
echo '<div class="spacer"></div>';
echo '<h1><p>SYSTEM ENVIRONMENT</p></h1>';
echo '<div class="spacing"></div>';
$en = new Environment();
echo '<div class="systeminfo3">';
echo '<p><strong>OPERATING SYSTEM: </a></strong>', $en->os(), '</p>';
echo '<p><strong>BROWSER: </a></strong>', $en->browser(), '</p>';
echo '<p><strong>CONNECTION: </a></strong>', $en->getIP(), '</p>';
echo '<p><strong>PHP VERSION: </a></strong>', $en->phpVersion(), '</p>';
echo '<p><strong>SCREEN RESOLUTION: </a></strong>', $en->screenResolution(), '</p>';
echo '</div>';
echo '<div class="spacing"></div>';
echo '</settingsholder>';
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