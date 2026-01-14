<?php
define('HOST', '127.0.0.1');
define('DBNAME', 'db_ppeis');
define('USER', 'root');
define('CODE', '');
class Connection {
    public static function connect() {
        try {
            $con = new PDO('mysql:host=' . HOST . ';dbname=' . DBNAME . '', USER, CODE, array(
                PDO::ATTR_PERSISTENT => true
            ));
            $con->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        }
        catch (PDOException $e) {
            echo $e->getMessage();
        }
        return $con;
    }
}
?>