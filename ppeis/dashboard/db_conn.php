<?php
	$hst='localhost';
	$db='db_ppeis';
	$un='root';
	$pw='';
	
	try{
		$str_conn=new PDO('mysql:host='.$hst.';dbname='.$db.';',$un,$pw);
		$str_conn->setAttribute(PDO::ATTR_ERRMODE,PDO::ERRMODE_EXCEPTION);
	}
	catch(PDOException $pe){
		echo "Error: ".$pe->getMessage();
	}
?>