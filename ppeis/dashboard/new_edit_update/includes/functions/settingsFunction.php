<?php

if (isset($_POST['delete'])) {
	delete();
}

function delete()
{
	$type = $_POST['type'];
	$id = $_POST['id'];
	switch ($type) {
	case 'place':
		$tbl = 'tbl_items_place';
		break;

	case 'unit':
		$tbl = 'tbl_items_unit';
		break;

	case 'particulars':
		$tbl = 'tbl_items_particulars';
		break;

	case 'status':
		$tbl = 'tbl_items_status';
		break;

	case 'employee':
		$tbl = 'tbl_employee';
		break;

	case 'fund':
		$tbl = 'tbl_items_funding';
		break;

	case 'accounts':
		$tbl = 'tbl_accounts';
		break;
		case 'accounts':
	case 'position':
	$tbl = 'tbl_employee_position';
	break;
	}

	$set = new Settings;
	$set->delete($tbl, $id);
	echo Messages::create(ucfirst($type), 'deleted', 'successfully!');
	refresh();
}

function checkGet($add, $show, $settings)
{
	if (!isset($_GET[$add])) {
		if ($add == 'addAccount') {
			showAccounts($settings);
		} else if($add == 'addEmployee'){
			showEmployee($settings);
		}
		else {
			show($settings, $show);
		}
	}
	else {
		echo '<a href="settings.php">Cancel</a>';
		add($show);
	}
}

function add($set)
{
	if ($set == 'accounts') {
		echo '<p>Add ' . ucfirst($set) , '<p>';
		echo '<form action="" method="POST">';
		echo 'Username <input type="text" name="username"><br />';
		echo 'Password <input type="password" name="password"><br />';
		echo 'Fullname <input type="text" name="fullname"><br />';
		echo '<select name="type">';
		echo '<option value="0">Supply Officer</option>';
		echo '<option value="1">Accountant</option>';
		echo '</select><br>';
		echo '<input type="submit" class="button" name="addAccount" value="Add">';
		echo '</form>';
		if (isset($_POST['addAccount'])) {
			validate('');
		}
	} else if ($set == 'employee'){
		echo '<p>Add ' . ucfirst($set) , '<p>';
		echo '<form action="" method="POST">';
		echo 'Employee Name <input type="text" name="employee"><br />';
		echo 'Position', employeePosition();
		echo '<input type="submit" class="button" name="addEmployee" value="Add">';
		echo '</form>';
		if (isset($_POST['addEmployee'])) {
			validate('');
		}		
	}
	else {
		echo '<p>Add ' . ucfirst($set) , '<p>';
		echo '<form action="" method="POST">';
		if ($set == 'particulars') {
			echo 'Particular Code <input type="text" name="particular_code">';
		}

		echo ucfirst($set) . ' Name <input type="text" name="' . $set . '">';
		echo '<input type="submit" class="button" name="add" value="Add">';
		echo '</form>';
		if (isset($_POST['add'])) {
			validate('');
		}
	}
}

function show($settings, $set)
{
	switch ($set) {
        case 'place':
            $settings->getCategory('tbl_items_place');
            break;
        
        case 'unit':
            $settings->getCategory('tbl_items_unit');
            break;
        
        case 'particulars':
            $settings->getCategory('tbl_items_particulars');
            break;
        
        case 'status':
            $settings->getCategory('tbl_items_status');
            break;
        
        case 'position':
            $settings->getCategory('tbl_employee_position');
            break;
        case 'fund':
            $settings->getCategory('tbl_items_funding');
            break;
	}

	/*To query Accounts and Categories*/
	$query = $settings->query();
	if ($query->rowCount()) {
		echo '<table border="1" class="systeminfo2">';
		echo '<th>ID</th>';
		echo '<th>' . ucfirst($set) . '</th>';
		echo '<th>Command</th>';
		while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
			if (!isset($_POST['edit'])) {
				echo '<tr>';
				echo '<td>' . $rc['id'] . '</td>';
				echo '<td>' . $rc[$set] . '</td>';
				echo '<td>';
				echo '<form action="settings.php?id=' . $rc['id'] . '" method="POST">';
				echo '<input type="hidden" name="type" value="' . $set . '">';
				echo '<input type="hidden" name="id" value="' . $rc['id'] . '">';
				echo '<input type="submit" class="button editbutton" name="edit" value="Edit"> | ';
				echo '<input type="submit" class="button deletebutton" name="delete" value="Delete" onclick="return confirm(\'Are you sure you want to delete this in category? All items related to this will also be deleted.\');">';
				echo '</form>';
				echo '</td>';
				echo '</tr>';
			}
			else {
				$id = $_POST['id'];
				echo '<tr>';
				echo '<td>' . $rc['id'] . '</td>';
				if ($id == $rc['id']) {
					echo '<form action="settings.php?id=' . $rc['id'] . '" method="POST">';
					echo '<input type="hidden" name="id" value="' . $rc['id'] . '">';
					echo '<td><input type="text" name="' . $set . '" value="' . $rc[$set] . '">';
					echo '<td>';
					echo '<input type="submit" class="button updatebutton" name="update" value="Update"> | ';
					echo '<a href="settings.php">Cancel</a>';
					echo '</form>';
					echo '</td>';
				}
				else {
					echo '<td>' . $rc[$set] . '</td>';
					echo '<td>';
					echo '<form action="settings.php?id=' . $rc['id'] . '" method="POST">';
					echo '<input type="hidden" name="type" value="' . $set . '">';
					echo '<input type="hidden" name="id" value="' . $rc['id'] . '">';
					echo '<input type="submit" class="button editbutton" name="edit" value="Edit"> | ';
					echo '<input type="submit" class="button deletebutton" name="delete" value="Delete" confirm="return prompt(\'Are you sure you want to delete this in category? All items related to this will also be deleted.\');">';
					echo '</form>';
					echo '</td>';
				}

				echo '</tr>';
			}

			echo '</form>';
		}
	} else{
		echo 'No '.$set.'yet.';
	}

	echo '</table>';
	if (isset($_POST['update'])) {
		validate($_POST['update']);
	}
}

function validate($submit)
{
	if (isset($submit)) {
		switch (isset($_POST)) {
		case isset($_POST['place']):
			$check = 'place';
			$item = Input::get('place');
			$tbl = 'tbl_items_place';
			break;

		case isset($_POST['unit']):
			$check = 'unit';
			$item = Input::get('unit');
			$tbl = 'tbl_items_unit';
			break;

		case isset($_POST['particulars']):
			$check = 'particulars';
			$item = Input::get('particulars');
			$par_id = Input::get('particular_code');
			$tbl = 'tbl_items_particulars';
			break;

		case isset($_POST['status']):
			$check = 'status';
			$item = Input::get('status');
			$tbl = 'tbl_items_status';
			break;

		case isset($_POST['addEmployee']):
			$check = 'employee';
			$item = Input::get('employee');
			$pos = Input::get('position');
			$tbl = 'tbl_employee';
			break;

		case isset($_POST['position']):
			$check = 'position';
			$item = Input::get('position');
			$tbl = 'tbl_employee_position';
			break;

		case isset($_POST['addAccount']):
			$check = 'accounts';
			$username = Input::get('username');
			$password = base64_encode(Input::get('username'));
			$fullname = Input::get('fullname');
			$type = Input::get('type');
			break;
		case isset($_POST['fund']):
			$check = 'fund';
			$item = Input::get('fund');
			$tbl = 'tbl_items_funding';
			break;
		}

		$set = new Settings();
		$validate = new Validate();
		if ($check == 'particulars') {
			$validation = $validate->check($_POST, NULL, array(
				'particulars' => array(
					'required' => true,
					'format' => true,
					'not_numeric' => true,
					'unique_column' => $tbl
				) ,
				'particular_code' => array(
					'required' => true,
					'numeric' => true,
					'unique_column' => $tbl
				)
			));
		}		
		else if ($check == 'accounts') {
			$validation = $validate->check($_POST, NULL, array(
				'username' => array(
					'required' => true,
					'format' => true,
					'not_numeric' => true
				) ,
				'password' => array(
					'required' => true,
					'min' => 6,
					'max' => 25
				) ,
				'fullname' => array(
					'required' => true,
					'format' => true,
					'not_numeric' => true
				)
			));
		}
		else {
			$validation = $validate->check($_POST, NULL, array(
				$check => array(
					'required' => true,
					'format' => true,
					'not_numeric' => true,
					'unique_column' => $tbl
				)
			));
		}

		if ($validation->passed()) {
			if (isset($_POST['add'])) {
				$message = 'added';
				if ($check == 'particulars') {
					$set->add($tbl, $check, $par_id, $item);
				}
				else {
					$set->add($tbl, $check, '', $item);
				}
			}
			else if (isset($_POST['addEmployee'])) {
				$check = 'Employee';
				$message = 'added';
				$set->addEmployee($item, $pos);
			}			
			else if (isset($_POST['addAccount'])) {
				$check = 'Account';
				$message = 'added';
				$set->addUser($username, $fullname, $password, $type);
			}
			else {
				switch ($check) {
				case 'place':
					$id = Input::get('id');
					break;

				case 'unit':
					$id = Input::get('id');
					break;

				case 'particulars':
					$id = $par_id;
					break;

				case 'status':
					$id = Input::get('id');
					break;

				case 'employee':
					$id = Input::get('id');
					break;

				case 'position':
					$id = Input::get('id');
					break;

				case 'fund':
					$id = Input::get('id');
					break;
				}

				$message = 'updated';
				$set->update($tbl, $check, $id, $item);
			}

			if ($set->query()) {
				echo Messages::create($check, $message, 'successfully!');
				refresh();
			}
		}
		else {
			foreach($validation->errors() as $error) {
				echo $error, '<br />';

				// header('refresh:1;url=settings.php');

			}
		}
	}
}

function showSystemInformation($settings)
{
	$settings->getSystemInformation();

		echo '<form action="" method="POST">';
		echo '<table border="1" class="systeminfo">';
		echo '<th>Title</th>';
		echo '<th>Version</th>';
		echo '<th>Copyright</th>';
		echo '<th>Command</th>';
		
			if (!isset($_POST['editSystemInfo'])) {
				echo '<tr>';
				echo '<td>' . $settings->getSystemInformation()['title'] . '</td>';
				echo '<td>' . $settings->getSystemInformation()['version'] . '</td>';
				echo '<td>' . $settings->getSystemInformation()['copyright'] . '</td>';
				echo '<td>';
				echo '<input type="submit" class="button editbutton" name="editSystemInfo" value="Edit">';
				echo '</td>';
				echo '</tr>';
			}
			else {
				echo '<tr>';
				echo '<input type="hidden" name="systemID" value="' . $settings->getSystemInformation()['id'] . '">';
				echo '<td><input type="text" name="title" value="' . $settings->getSystemInformation()['title'] . '"></td>';
				echo '<td><input type="text" name="version" value="' . $settings->getSystemInformation()['version'] . '"></td>';
				echo '<td><input type="text" name="copyright" value="' . $settings->getSystemInformation()['copyright'] . '"></td>';
				echo '<input type="submit" class="button updatebutton" name="updateSystemInfo" value="Update"> | ';
				echo '<a href="settings.php">Cancel</a>';
				echo '</td>';
				echo '</tr>';
			}

		echo '</table>';
		echo '</form>';
		if (isset($_POST['updateSystemInfo'])) {
			if (Input::exists()) {
				$validate = new Validate();
				$validation = $validate->check($_POST, NULL, array(
					'title' => array(
						'required' => true,
						'format' => true,
					) ,
					'version' => array(
						'required' => true,
						'numeric' => true
					) ,
					'copyright' => array(
						'required' => true,
						'numeric' => true,
					)
				));
				if ($validation->passed()) {
					$set = new Settings();
					$id = Input::get('systemID');
					$title = Input::get('title');
					$version = Input::get('version');
					$copyright = Input::get('copyright');
					$set->updateSystemInformation($id, $title, $version, $copyright);
					if ($set->query()) {
						echo Messages::system('updated', 'successfully!');
						refresh();
					}
					else {
						echo Messages::system('update', 'failed!');
						refresh();
					}
				}
				else {
					foreach($validation->errors() as $error) {
						echo $error, '<br />';
					}
				}
			}
		}
}

function showAccounts($settings)
{
	$settings->getCategory('tbl_accounts');
	$query = $settings->query();
	if ($query->rowCount()) {
		echo '<table border="1" class="systeminfo2">';
		echo '<th>ID</th>';
		echo '<th>Username</th>';
		echo '<th>Password</th>';
		echo '<th>Fullname</th>';
		echo '<th>Type</th>';
		echo '<th>Status</th>';
		echo '<th>Command</th>';
		while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
			$status = ($rc['status'] == '1') ? 'Online' : 'Offline';
			if (!isset($_POST['editAccount'])) {
				echo '<tr>';
				echo '<td>' . $rc['id'] . '</td>';
				echo '<td>' . $rc['username'] . '</td>';
				echo '<td>' . $rc['password'] . '</td>';
				echo '<td>' . $rc['fullname'] . '</td>';
				echo ($rc['type'] == '1') ? '<td>Accountant</td>' : '<td>Supply Officer</td>';
				echo '<td>' . $status . '</td>';
				echo '<td>';
				echo '<form action="settings.php?id=' . $rc['id'] . '" method="POST">';
				echo '<input type="hidden" name="type" value="accounts">';
				echo '<input type="hidden" name="id" value="' . $rc['id'] . '">';
				echo '<input type="submit" class="button editbutton" name="editAccount" value="Edit">';
				$delStat = ($rc['status'] == '0' AND $_SESSION['id'] != $rc['id'] || $rc['status'] == '0') ? ' | <input type="submit" class="button deletebutton" name="delete" value="Delete" onclick="return confirm(\'Are you sure you want to delete ' . $rc['fullname'] . ' account? All items added by this account will also be deleted.\');">' : ' | (Currently Online)';
				echo $delStat;
				echo '</form>';
				echo '</td>';
				echo '</tr>';
			}
			else {
				$id = $_POST['id'];
				if ($id == $rc['id']) {
					echo '<tr>';
					echo '<td>' . $rc['id'] . '</td>';
					echo '<form action="" method="POST">';
					echo '<input type="hidden" name="accountID" value="' . $rc['id'] . '">';
					echo '<td><input type="text" name="username" value="' . $rc['username'] . '"></td>';
					echo '<td><input type="password" name="password" value="' . base64_decode($rc['password']) . '"></td>';
					echo '<td><input type="text" name="fullname" value="' . $rc['fullname'] . '"></td>';
					echo '<td><select name="type">';
					echo '<option value="0">Supply Officer</option>';
					echo '<option value="1">Accountant</option>';
					echo '</select></td>';
					echo '<td>' . $status . '</td>';
					echo '<td>';
					echo '<input type="submit" class="button updatebutton" name="updateAccount" value="Update"> | ';
					echo '<a href="settings.php">Cancel</a>';
					echo '</form>';
					echo '</td>';
					echo '</tr>';
				}
				else {
					echo '<tr>';
					echo '<td>' . $rc['id'] . '</td>';
					echo '<td>' . $rc['username'] . '</td>';
					echo '<td>' . $rc['password'] . '</td>';
					echo '<td>' . $rc['fullname'] . '</td>';
					echo ($rc['type'] == '1') ? '<td>Accountant</td>' : '<td>Supply Officer</td>';
					echo '<td>' . $status . '</td>';
					echo '<td>';
					echo '<form action="settings.php?id=' . $rc['id'] . '" method="POST">';
					echo '<input type="hidden" name="type" value="accounts">';
					echo '<input type="hidden" name="id" value="' . $rc['id'] . '">';
					echo '<input type="submit" class="button editbutton" name="editAccount" value="Edit">';
					$delStat = ($rc['status'] == '0' AND $_SESSION['id'] != $rc['id'] || $rc['status'] == '0') ? ' | <input type="submit" class="button deletebutton" name="delete" value="Delete" onclick="return confirm(\'Are you sure you want to delete this in category? All items related to this will also be deleted.\');">' : ' | (Currently Online)';
					echo $delStat;
					echo '</form>';
					echo '</td>';
					echo '</tr>';
				}
			}
		}

		echo '</table>';
	}

	// Update Account Here

	if (isset($_POST['updateAccount'])) {
		$set = new Settings();
		$validate = new Validate();
		$validation = $validate->check($_POST, NULL, array(
			'username' => array(
				'required' => true,
				'format' => true,
			) ,
			'password' => array(
				'required' => true,
				'alphanumeric' => true,
				'min' => 5,
				'max' => 25
			) ,
			'fullname' => array(
				'required' => true,
				'format' => true,
			) 
		));
		if ($validation->passed()) {
			$id = Input::get('accountID');
			$username = Input::get('username');
			$password = base64_encode(Input::get('password'));
			$fullname = Input::get('fullname');
			$type = Input::get('type');
			$set->updateAccount($id, $username, $password, $fullname, $type);
			if ($set->query()) {
				echo Messages::account('updated', 'successfully!');
				refresh();
			}
			else {
				echo Messages::account('update', 'failed!');
				refresh();
			}
		}
		else {
			foreach($validation->errors() as $error) {
				echo $error, '<br />';
			}
		}
	}
}

function showEmployee($settings)
{
	$settings->showEmployee();
	$query = $settings->query();
	if ($query->rowCount()) {
		echo '<table border="1" class="systeminfo2">';
		echo '<th>ID</th>';
		echo '<th>Employee</th>';
		echo '<th>Position</th>';
		echo '<th>Command</th>';
		while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
			if (!isset($_POST['editEmployee'])) {
				echo '<tr>';
				echo '<td>' . $rc['id'] . '</td>';
				echo '<td>' . $rc['employee'] . '</td>';
				echo '<td>' . $rc['position'] . '</td>';
				echo '<td>';
				echo '<form action="settings.php?id=' . $rc['id'] . '" method="POST">';
				echo '<input type="hidden" name="type" value="employee">';
				echo '<input type="hidden" name="id" value="' . $rc['id'] . '">';
				echo '<input type="submit" class="button editbutton" name="editEmployee" value="Edit">';
				echo '</form>';
				echo '</td>';
				echo '</tr>';
			}
			else {
				$id = $_POST['id'];
				if ($id == $rc['id']) {
					echo '<tr>';
					echo '<td>' . $rc['id'] . '</td>';
					echo '<form action="" method="POST">';
					echo '<input type="hidden" name="employeeID" value="' . $rc['id'] . '">';
					echo '<td><input type="text" name="employee" value="' . $rc['employee'] . '"></td>';
					echo '<td>', employeePosition(), '</td>';
					echo '<td>';
					echo '<input type="submit" class="button updatebutton" name="updateEmployee" value="Update"> | ';
					echo '<a href="settings.php">Cancel</a>';
					echo '</form>';
					echo '</td>';
					echo '</tr>';
				}
				else {
				echo '<tr>';
				echo '<td>' . $rc['id'] . '</td>';
				echo '<td>' . $rc['employee'] . '</td>';
				echo '<td>' . $rc['position'] . '</td>';
				echo '<td>';
				echo '<form action="settings.php?id=' . $rc['id'] . '" method="POST">';
				echo '<input type="hidden" name="type" value="employee">';
				echo '<input type="hidden" name="id" value="' . $rc['id'] . '">';
				echo '<input type="submit" class="button editbutton" name="editEmployee" value="Edit">';
				echo '</form>';
				echo '</td>';
				echo '</tr>';
				}
			}
		}

		echo '</table>';
	}

	// Update Account Here

	if (isset($_POST['updateEmployee'])) {
		$set = new Settings();
		$validate = new Validate();
		$validation = $validate->check($_POST, NULL, array(
			'employee' => array(
				'required' => true,
				'format' => true,
			)
		));
		if ($validation->passed()) {
			$id = Input::get('employeeID');
			$employee = Input::get('employee');
			$position = Input::get('position');
			$set->updateEmployee($id, $employee, $position);
			if ($set->query()) {
				echo Messages::create('Employee', 'updated', 'successfully!');
				header('Location: settings.php');
			}
			else {
				echo Messages::create('Employee', 'update', 'failed!');
				header('Location: settings.php');
			}
		}
		else {
			foreach($validation->errors() as $error) {
				echo $error, '<br />';
			}
		}
	}
}

function showSystemSettings($settings){
	echo '<form action="" method="POST">';
	$settings->getSystemSettings();
	echo 'Refresh to Items View on Add/Update/Delete : ';
		echo '<select name="refresh">';
		echo '<option value="1">Yes</option>';
		echo '<option value="0">No</option>';
		echo '</select>';
	echo ' Theme : ';
		echo '<select name="theme">';
		echo '<option value="darkcodes">Darkcodes</option>';
		echo '<option value="silentguy">Silentguy</option>';
		echo '</select>';
	echo ' <input type="submit" class="button updatebutton" name="updateSystemSettings" value="Update">';
	echo '</form>';
	if(isset($_POST['updateSystemSettings'])){
		$ref = $_POST['refresh'];
		$theme = $_POST['theme'];
		$set = new Settings();
		$set->updateSystemSettings($_SESSION['id'], $ref, $theme);		
		if ($set->query()) {
				echo Messages::account('updated', 'successfully!');
				header('refresh:1;url=settings.php');
			}
	}
}

function checkRefreshMode($mode){
	$sys = new System();
	if($sys->getSystemSettings()['refresh_to_view'] == $mode){
		header('refresh:1;url=settings.php');
	}
}

function refresh(){
 return header('refresh:1;url=settings.php');
}


function employeePosition(){
	$sys = new System();
		$sys->getCategory('tbl_employee_position');
		$query = $sys->query();
		echo '<select name="position">';
		    if ($query->rowCount()){
		        while ($r = $query->fetch(PDO::FETCH_OBJ)) {
		        	echo '<option value="'.$r->id.'">'.$r->position.'</option>';
		        }
		    }
		echo '</select>';
}
?>