<?php 
class Statistics{

	private $_query,
			$_con,
			$_result,
			$_statistics = array();

	public $count;

	public function __construct(){
		$this->_con = Connection::connect();
	}

	public function items(){
		$this->_query = $this->_con->prepare("SELECT count(*) as `total_items` FROM `tbl_items` LIMIT 1");
		$this->_query->execute();
		if($this->_query->rowCount()){
			$rc = $this->_query->fetch(PDO::FETCH_ASSOC);
		}

		$query = $this->_con->prepare("SELECT SUM(unit_val) as `total_val` FROM `tbl_items` LIMIT 1");
		$query->execute();
		if($query->rowCount()){
			$r = $query->fetch(PDO::FETCH_ASSOC);
		}

		echo '<content>Total Inventory Items <div>'.$rc['total_items'].'</div></content>';
		echo '<content>Total Items Amount <div>P'.Functions::formatNumber($r['total_val']).'</div></content>';

		return true;
	}

	public function particulars(){
		$this->_query = $this->_con->prepare("SELECT * FROM `tbl_items_particulars`");
		$this->_query->execute();
		if($this->_query->rowCount()){
			while($rc = $this->_query->fetch(PDO::FETCH_ASSOC)){
				$id = $rc['id'];
				echo '<content>Total ', $rc['particulars'], '<div>';
				$query = $this->_con->prepare("SELECT count(id) AS `total_par` FROM `tbl_items` WHERE `particulars_id`={$id} LIMIT 1");
				$query->execute();
				$r = $query->fetch(PDO::FETCH_ASSOC);
				if($r['total_par']!=0){
					echo '<a href="items.php?cat='.$id.'">'.$r['total_par'].'</a>';
				} else{
					echo $r['total_par'];
				}
				echo '</div></content>';
			}
		}

		return true;
	}

	public function particularCount($id){
	$this->_query = $this->_con->prepare("SELECT count(id) AS `total_par` FROM `tbl_items` WHERE `particulars_id`={$id} AND `approved_mode` = '1' LIMIT 1");
		$this->_query->execute();
		$this->_result = $this->_query->fetch(PDO::FETCH_ASSOC)['total_par'];

		return $this->_result;
	}

	public function status(){
	$this->_query = $this->_con->prepare("SELECT * FROM `tbl_items_status`");
		$this->_query->execute();
		if($this->_query->rowCount()){
			while($rc = $this->_query->fetch(PDO::FETCH_ASSOC)){
				$id = $rc['id'];
				echo '<content>Total ', (($rc['status'] == "Serviceable") ? 'Serviceable':'Unserviceable'), '<div>';
				$query = $this->_con->prepare("SELECT count(id) AS `total_stat` FROM `tbl_items` WHERE `status_id`={$id} LIMIT 1");
				$query->execute();
				$r = $query->fetch(PDO::FETCH_ASSOC);
					echo $r['total_stat'];
					echo '</div></content>';
			}
		}

		return true;
	}

	public function accounts(){
		$this->_query = $this->_con->prepare("SELECT count(*) as `total_acc` FROM `tbl_accounts` LIMIT 1");
		$this->_query->execute();
		if($this->_query->rowCount()){
			$rc = $this->_query->fetch(PDO::FETCH_ASSOC);
		}

		$query = $this->_con->prepare("SELECT count(*) as `total_on` FROM `tbl_accounts` WHERE `status`=1 LIMIT 1");
		$query->execute();
		if($query->rowCount()){
			$r = $query->fetch(PDO::FETCH_ASSOC);
		}

		echo '<content>Total Accounts<div>'.$rc['total_acc'].' | ' .$r['total_on'].' Online </div></content>';
		return true;
	}

	public function system(){
		$this->_query = $this->_con->prepare("SELECT `table_schema` as db_name, 
			Round(Sum(data_length + index_length) / 1024 / 1024, 1) as db_size 
			FROM information_schema.tables 
			WHERE `table_schema` LIKE '%db_ppeis%' 
			LIMIT 1
		");
		$this->_query->execute();
		if($this->_query->rowCount()){
			$rc = $this->_query->fetch(PDO::FETCH_ASSOC);
			echo '<content>Database Size<div>'.$rc['db_size'].' MB</div></content>';
		}

		return true;
	}

	public function category($table){

		switch ($table) {
			case 'accounts':
				$tbl = 'tbl_accounts';
				break;
			case 'employee':
				$tbl = 'tbl_employee';
				break;
			case 'position':
				$tbl = 'tbl_employee_position';
				break;
			case 'particulars':
				$tbl = 'tbl_items_particulars';
				break;	
			case 'place':
				$tbl = 'tbl_items_place';
				break;			
			case 'status':
				$tbl = 'tbl_items_status';
				break;	
			case 'unit':
				$tbl = 'tbl_items_unit';
				break;	
			case 'fund':
				$tbl = 'tbl_items_funding';
				break;					
		}
		$this->_query = $this->_con->prepare("SELECT count(*) as `total_from_category` FROM `{$tbl}` LIMIT 1");
		$this->_query->execute();
		$this->_result = $this->_query->fetch(PDO::FETCH_ASSOC)['total_from_category'];

		return $this->_result;
	}
}
?>