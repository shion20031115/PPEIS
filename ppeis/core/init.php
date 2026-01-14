<?php
ob_start();
session_start();
spl_autoload_register(function ($class) {
    require_once 'classes/' . $class . '.php';
});
?> 