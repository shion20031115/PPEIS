<?php 

header('Content-Type: application/json');

if(!isset($_GET['query'])){
	echo json_encode([]);
	exit();
}

$con = new PDO('mysql:host=localhost;dbname=db_ppeis', 'root', '');
$query = $con->prepare("
	SELECT DISTINCT `name`
	FROM `tbl_items`
	WHERE `name` LIKE :query
");
$query->execute(array(
	'query' => "{$_GET['query']}%"
	));

echo json_encode($query->fetchAll());
?>
