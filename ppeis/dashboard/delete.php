<?php

require_once 'set.php';

$db = new Actions();

if (isset($_POST['delete'])) {
    $i  = $_POST['inventory'];
    $id = count($i);
    for ($cal = 0; $cal < $id; $cal++) {
        $db->delete($i[$cal]);
    }
} else {
    $item_id = $_GET['id'];
    $db->delete($item_id);
    
    if ($db->query) {
        echo Messages::items('deleted', 'successfully!');
    } else {
        echo Messages::items('delete', 'failed!');
    }
    
    $last = new Functions();
    $go   = $last->getLastPage();
    header('Location: ' . $go);
}

?>

