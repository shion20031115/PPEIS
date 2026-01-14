<?php
require_once 'core/init.php';
$act = new Actions();
if (isset($_POST['rename_all'])) {
    $hint = $_POST['hint'];
    echo '<form action="" method="POST">';
    echo 'Rename all items named ' . $hint . ' with <input type="text" name="description">';
    echo '<input type="submit" name="rename" value="Rename">';
    echo '</form>';
}

if (isset($_POST['rename'])) {
    if (Input::exists()) {
        $validate   = new Validate();
        $validation = $validate->check($_POST, NULL, array(
            'description' => array(
                'required' => true,
                'min' => 5,
                'max' => 100,
                'format' => true
            )
        ));
        if ($validation->passed()) {
            $d = Input::get('description');
            $act->renameAll($d, $hint);
            if ($act->query()) {
                $itemsChanged = $act->query()->rowCount();
                echo $itemsChanged . ' ' . Messages::items('renamed', 'successfully!');
                header('refresh: 1; url=advancesearch.php');
            } else {
                echo Messages::items('renaming', 'failed!');
            }
            
        } else {
            foreach ($validation->errors() as $error) {
                echo $error;
            }
        }
    }
}
?>

