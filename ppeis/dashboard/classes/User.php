<?php 
class User{
	private $_pdo,
			$_con,
			$_status = 0;

	public function __construct(){
		$this->_con = Connection::connect();
	}

	public function admin($id){
		$query = $this->_con->prepare("SELECT * FROM `tbl_accounts` WHERE `id`=:id");
		$query->bindParam(':id', $id, PDO::PARAM_INT);
		$query->execute();

		$this->status($id, $stat = 1);

		if($query->rowCount()){
			while($rc = $query->fetch(PDO::FETCH_ASSOC)){
					return $rc;
			}
		}
	}

	public function status($id, $stat){

		$this->_status = $stat;

		$query = $this->_con->prepare("UPDATE `tbl_accounts` SET `status`= :stat WHERE `id`=:id");
		$query->bindParam(':stat',$this->_status , PDO::PARAM_STR);
		$query->bindParam(':id', $id, PDO::PARAM_INT);
		$query->execute();
	}
}
?>