<?php
class User {
    private $_pdo, $_con;
    public function __construct() {
        $this->_con = Connection::connect();
    }
    public function admin($id) {
        $query = $this->_con->prepare("SELECT * FROM `tbl_accounts` WHERE `id`=:id");
        $query->bindParam(':id', $id, PDO::PARAM_INT);
        $query->execute();
        if ($query->rowCount()) {
            while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
                return $rc;
            }
        }
    }
}
?> 