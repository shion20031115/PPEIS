<?php

$act = new Actions();

if (isset($_POST['delete'])) {
    
    if (isset($_POST['items'])) {
        
        $i  = $_POST['items'];
        $id = count($i);
        
        for ($cal = 0; $cal < $id; $cal++) {
            $act->delete($i[$cal]);
        }
        
        echo Messages::items('deleted', 'successfully!');
        header('Location:items.php?cat=' . $cat);
        die();
        
    } else {

		echo '<div class="error_pop_msg">No Item Selected!</div>';
    }
}

function checkRefreshMode(){
    $sys = new System();
    if($sys->getSystemSettings()['refresh_to_view'] == 1){
        header('refresh:2;url=items.php?cat=' . $cat);
    }
}
?>

