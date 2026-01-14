<?php 

	$id = $_SESSION['id'];
	$user = new User();
	$username = $user->admin($id)['username'];
	$name = $user->admin($id)['fullname'];
	$type = (($user->admin($id)['type'] == 1) ? 'Accountant' : 'Supply Officer');
	
	$title = $sys->getSystemInformation()['title'];
	$version = $sys->getSystemInformation()['version'];
	//echo '<p>', $title, '</p>';
	//echo '<p>', $version, '</p>';
?>
