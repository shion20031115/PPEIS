<?php

require_once 'set.php';
include_once 'includes/page/navigation.php';

$item = $_GET['id'];
$db   = new Actions();
$db->viewMore($item);

$query = $db->query();

if ($query->rowCount()) {
    while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
        
        echo '<img src="images/items/' . $rc['image'] . '" height=150 width=150/><br>';
        echo 'Acc Code: ' . $rc['particulars'], '<br>';
        echo 'Article/Description: ' . $rc['name'], ' ', $rc['description'], $rc['serial_num'], '<br>';
        echo 'Unit: ' . $rc['unit'], '<br>';
        echo 'Property Number/s: ' . $rc['property_num'], '<br>';
        echo '<td>' . Functions::formatNumberMoney($rc['unit_val']) . '</td>';
        echo 'Date Acquired: ' . Functions::dateToStr($rc['date_acquired']), '<br>';
        echo 'Status: ' . $rc['status'], '<br>';
        echo 'Remarks General: ' . $rc['rem_gen'], '<br>';
        echo 'Issued to: ' . $rc['employee'], '<br>';
        echo 'Place at: ' . $rc['place'], '<br>';
        echo 'Added by: ' . $rc['username'], ' on ', Functions::dateTimeToStr($rc['date_added']), '<br>';
    }
}

$last = new Functions();
$go   = $last->getLastPage();
echo '<a href="' . $go . '">Back</a>';

echo '</div>';
?>