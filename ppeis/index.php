<?php

require_once 'core/init.php';

echo '<html lang=en>';

echo '<head>';
echo '<meta http-equiv="X-UA-Compatible" content="IE=9" />';
echo '<title>PPEIS | NEDA RO2 - Admin Panel</title>';
echo '<link rel="stylesheet" type="text/css" href="style.css" />';
echo '<link rel="icon" href="images/neda-logo.png">';
echo '<link href="https://fonts.googleapis.com/css?family=Raleway" rel="stylesheet" type="text/css">';
echo '</head>';

echo '<body>';
#--> Login Validations
if (Input::exists()) {
    if (!isset($_POST['username']) || empty($_POST['username']) AND ! isset($_POST['password']) || empty($_POST['password'])) {
        $err = 'Both fields are required';
    } else {
        $validate = new Validate();
        $validation = $validate->check($_POST, array(
            'username' => array(
                'required' => true
            ),
            'password' => array(
                'required' => true
            )
        ));
        if ($validation->passed()) {
            $err = $validation->loginUser(Input::get('username'), Input::get('password'));
        } else {
            foreach ($validation->errors() as $error) {
                $err = $error;
            }
        }
    }
}

if (isset($_SESSION['id']) && !empty($_SESSION['id'])) {
    echo '<center><div class="redir">Already logged in, redirecting to home...</center></div>';
    header('refresh:1;url=dashboard/items.php?cat=221');
} else {
    echo '<section class="box">';
    echo '<header>';
    echo '<h2>PPE Inventory System</h2>';
    echo '<p>National Economic Development Authority RO2<br />';
    echo 'Regional Government Center, Carig Sur, Tuguegarao City</p>';
    echo '</header>';
    echo '<header>Administrative Authentication</header>';
    echo '<form action="index.php" method="POST" role="form" id="form">';
    echo '<input type="text" class="rad3 un" name="username" id="username" placeholder="Username"></br>';
    echo '<input type="password" class="rad3 pass" name="password" id="password" placeholder="Password"></br>';
    echo '<input type="submit" value="Login" name="enter" class="bgreen login-btn rad3"/>' . (isset($err) ? '<div class="error_msg">' . $err . '</div>' : '');
    echo '</form>';
    echo '</section>';

    echo '<section class="box1"></section>';
    echo '<section class="box2"></section>';
    echo '<img src="images/NEDA-logo.png" class="mLogo">';
}

echo '</body>';
echo '</html>';
?>