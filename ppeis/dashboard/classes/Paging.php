<?php 
class Paging
{
	private $_id,
			$_query,
			$_result, $_num_per_page;
	public 	$page, $count;
	
	function __construct(){
		$this->_con = Connection::connect();
	}
	public function paging($particular_id){

		if(isset($_GET['page'])){
			$currentPage = $_GET['page'];
		} else{
			$currentPage = 1;
		}

		$this->_id = $particular_id;

		$this->_num_per_page = self::getItemsPerPage($this->_id);

		$this->_query = $this->_con->prepare("SELECT `id` FROM `tbl_items` WHERE `particulars_id`=:acc_id");
		$this->_query->bindParam(':acc_id', $this->_id, PDO::PARAM_INT);
		$this->_query->execute();

		$this->count = $this->_query->rowCount();

		$this->page = ceil($this->count/$this->_num_per_page);

		echo '<a href="items.php?cat='.$this->_id.'&page=1">First</a>';
		if($currentPage > 10 && $currentPage < $this->page){
			echo '<a href="items.php?cat='.$this->_id.'&page='.($currentPage - 1).'"><<</a>';
			for($b = $currentPage; $b <= ($currentPage + 9) && $b <= $this->page; $b++){			
				echo '<a href="items.php?cat='.$this->_id.'&page='.$b.'">'.$b.'</a>';
			}

			if(($currentPage + 9) < $this->page){
				echo '<a href="items.php?cat='.$this->_id.'&page='.($currentPage + 10).'">>></a>';
				echo '...<a href="items.php?cat='.$this->_id.'&page='.$this->page.'">'.$this->page.'</a>';
			}

		}else{
			if(($currentPage) > 1){
				echo '<a href="items.php?cat='.$this->_id.'&page='.($currentPage - 1).'"><<</a>';
			}
			for($b = $currentPage; $b <= ($currentPage + 9) && $b <= $this->page; $b++){			
				echo '<a href="items.php?cat='.$this->_id.'&page='.$b.'">'.$b.'</a>';
			}	
			if(($currentPage + 9) < $this->page){
				echo '...<a href="items.php?cat='.$this->_id.'&page='.$this->page.'">'.$this->page.'</a>';
			}
		}
		echo '<a href="items.php?cat='.$this->_id.'&page='.$this->page.'">Last</a>';
	}

	public function getItemsPerPage($acc_code){
		$this->_query = $this->_con->prepare("SELECT `number_of_items` FROM `tbl_items_view` WHERE `particulars_id`=:acc_id LIMIT 1");
		$this->_query->bindParam(':acc_id', $acc_code, PDO::PARAM_INT);
		$this->_query->execute();
		$this->_result = $this->_query->fetch(PDO::FETCH_ASSOC)['number_of_items'];

		return $this->_result;
	}

	public function updateView($num, $par){
		$this->_query = $this->_con->prepare("UPDATE 
		`tbl_items_view` 
		SET `number_of_items` = :num
		WHERE `particulars_id` = :p_id
		");
		$this->_query->bindParam(':num', $num, PDO::PARAM_INT);
		$this->_query->bindParam(':p_id', $par, PDO::PARAM_INT);
		$this->_query->execute();
	}

	public function filterView($filters = array(), $par){
		$this->_query = $this->_con->prepare("UPDATE 
		`tbl_items_view` 
		SET `number_of_items` = :num
		WHERE `particulars_id` = :p_id
		");
		$this->_query->bindParam(':num', $num, PDO::PARAM_INT);
		$this->_query->bindParam(':p_id', $par, PDO::PARAM_INT);
		$this->_query->execute();
	}

	public function searchPaging($hint){

		$this->_query = $this->_con->prepare("SELECT * FROM `tbl_items` WHERE description LIKE '%{$hint}%'");
		$this->_query->execute();
		$this->count = $this->_query->rowCount();

		$this->page = ceil($this->count/10);

		return $this->page;		
	}
}
?>