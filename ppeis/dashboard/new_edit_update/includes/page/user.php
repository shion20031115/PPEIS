<?php 
	$id = $_SESSION['id'];
	$user = new User();
	$username = $user->admin($id)['username'];
	$name = $user->admin($id)['fullname'];
//	$position = $user->admin($id)['position'];
//	$designation = $user->admin($id)['designation'];
//	echo $username, '<br>', $name, '<br>', $position, ' @ ', $designation;
?>