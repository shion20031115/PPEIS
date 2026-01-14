<?php

require_once('set.php');

$id = $_SESSION['id'];
$db = new User;
$db->status($id, $stat = '0');

session_destroy();
Connection::disconnect();

header('Location: ../index.php');

?>