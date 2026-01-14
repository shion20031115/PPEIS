<?php

/* header('Cache-Control: max-age=900');
ini_set('session.cache_limiter', 'public');
session_cache_limiter('false'); */


require_once 'core/init.php';
function loggedin() {
    if (isset($_SESSION['id']) && !empty($_SESSION['id'])) {
        return true;
    } else {
        return false;
    }
}
if(!isset($_SESSION['id'])){
	echo 'Please log-in.';
	die(header('refresh:2;url=../index.php'));
}
?>

