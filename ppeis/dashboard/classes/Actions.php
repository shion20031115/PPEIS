<?php

class Actions {
    
    private $_query, $_result, $_con, $_page, $_items_per_page;
    
    function __construct() {
        $this->_con = Connection::connect();
    }
    
    public function query() {
        return $this->_query;
    }
    
    public function result() {
        return $this->_result;
    }
    
    public function con() {
        return $this->_con;
    }
    
    public function page($particulars) {
        $page        = new Paging();
        $this->_page = $page->getItemsPerPage($particulars);
        return $this->_page;
    }
    
    public function add($items = array()) {
        
        foreach ($items as $item => $value) {
            switch ($item) {
                case 'image':
                    $img = $value;
                    break;
                case 'user':
                    $user = $value;
                    break;
                case 'category':
                    $cat = $value;
                    break;
                case 'name':
                    $name = $value;
                    break;
                case 'description':
                    $des = $value;
                    break;
                case 'place':
                    $p = $value;
                    break;
                case 'unit':
                    $u = $value;
                    break;
                case 'serial':
                    $s_n = $value;
                    break;
                case 'property':
                    $p_n = $value;
                    break;
                case 'date':
                    $d = $value;
                    break;
				case 'date_unserviceable':
					$du = $value;
					break;
				case 'date_depreciate':
					$date_dep = $value;
					break;
                case 'value':
                    $v = $value;
                    break;
                case 'status':
                    $s = $value;
					break;
                case 'remarks':
                    $r = $value;
                    break;
                case 'issued':
                    $i_t = $value;
                    break;
                case 'fund':
                    $fund = $value;
                    break;
                case 'disposal':
                    $disposal = $value;
                    break;
            }
        }
        $this->_query  = $this->_con->prepare("INSERT INTO 
		`tbl_items` 
		(
			image,
			account_id,
			place_id,
			particulars_id,
            name,
			description,
            serial_num,
			property_num, 
			date_acquired, 
			date_declared_unserviceable, 
			date_of_depreciation,
            date_disposed,
			unit_id, 
			unit_val,
			on_hand_per_count,
			status_id,
			rem_gen,
			rem_issued_to_id,
            fund_id,
			date_added
		)
		VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,?)
        ");
        $this->_result = $this->_query->execute(array(
            $img,
            $user,
            $p,
            $cat,
            $name,
            $des,
            $s_n,
            $p_n,
            $d,
			$du,
			$date_dep,
            $disposal,
            $u,
            $v,
			1,
            $s,
            $r,
            $i_t,
            $fund,
            Functions::datetime()
        ));
        
        return $this->_result;
    }
    
    public function update($items = array()) {
        foreach ($items as $item => $value) {
            switch ($item) {
                case 'id':
                    $item_id = $value;
                    break;
                case 'image':
                    $img = $value;
                    break;
                case 'user':
                    $user = $value;
                    break;
                case 'place':
                    $p = $value;
                    break;
                case 'name':
                    $name = $value;
                    break;
                case 'description':
                    $des = $value;
                    break;
                case 'unit':
                    $u = $value;
                    break;
              case 'serial':
                    $s_n = $value;
                    break;
                case 'property':
                    $p_n = $value;
                    break;
                case 'date':
                    $d = $value;
                    break;
				case 'date_unserviceable':
					$du = $value;
					break;
				case 'date_depreciate':
					$date_dep = $value;
					break;
                case 'disposal':
                    $diposal = $value;
                    break;
                case 'value':
                    $v = $value;
                    break;
                case 'status':
                    $s = $value;
                    break;
                case 'remarks':
                    $r = $value;
                    break;
                case 'issued':
                    $i_t = $value;
                    break;
                case 'fund':
                    $fund = $value;
                    break;
            }
        }
        $this->_query  = $this->_con->prepare("UPDATE 
		`tbl_items` 
		SET
			image = ?,
			account_id = ?,
			place_id = ?,
            name = ?,
			description = ?,
            serial_num = ?,
			property_num = ?, 
			date_acquired = ?, 
			date_declared_unserviceable = ?, 
			date_of_depreciation = ?,
            date_disposed = ?,
			status_id = ?, 
			unit_id = ?, 
			unit_val = ?, 
			rem_gen = ?,
			rem_issued_to_id = ?,
            fund_id = ?
			WHERE `id` = {$item_id}
        ");
        $this->_result = $this->_query->execute(array(
            $img,
            $user,
            $p,
            $name,
            $des,
            $s_n,
            $p_n,
            $d,
			$du,
			$date_dep,
            $disposal,
            $s,
            $u,
            $v,
            $r,
            $i_t,
            $fund
        ));
        
        return $this->_result;
    }
    
    public function view($acc, $page, $filters = array()) {
        
        foreach ($filters as $filter => $value) {
            switch ($filter) {
                case 'key':
                    $key = $value;
                    break;
               case 'particulars':
                    $particulars = array();
                    foreach ($value as $val) {
                        if ($val == 'all') {
                            $particulars[] = "tbl_items.particulars_id = tbl_items.particulars_id";
                        } else {
                            $particulars[] = "tbl_items.particulars_id = {$val}";
                        }
                    }
                    break;
                case 'place':
                    $place = array();
                    foreach ($value as $val) {
                        if ($val == 'anywhere') {
                            $place[] = "tbl_items.place_id = tbl_items.place_id";
                        } else {
                            $place[] = "tbl_items.place_id = {$val}";
                        }
                    }
                    break;
                
                case 'status':
                    $status = array();
                    foreach ($value as $val) {
                        if ($val == 'both') {
                            $status[] = "tbl_items.status_id = tbl_items.status_id";
                        } else {
                            $status[] = "tbl_items.status_id = {$val}";
                        }
                    }
                    break;

              case 'employee':
                    $employee = array();
                    foreach ($value as $val) {
                        if ($val == 'anyone') {
                            $employee[] = "tbl_items.rem_issued_to_id = tbl_items.rem_issued_to_id";
                        } else {
                            $employee[] = "tbl_items.rem_issued_to_id = {$val}";
                        }
                    }
                    break;
                
                case 'date':
                    $date = $value;
                    switch ($date) {
                        case 'yesterday':
                            $d_arg1 = "DATE_SUB(CURDATE(), INTERVAL 2 DAY)";
                            $d_arg2 = "DATE_SUB(CURDATE(), INTERVAL 1 DAY)";
                            break;
                        case 'weekago':
                            $d_arg1 = "DATE_SUB(CURDATE(), INTERVAL 14 DAY)";
                            $d_arg2 = "DATE_SUB(CURDATE(), INTERVAL 7 DAY)";
                            break;
                        case 'monthago':
                            $d_arg1 = "DATE_SUB(CURDATE(), INTERVAL 2 MONTH)";
                            $d_arg2 = "DATE_SUB(CURDATE(), INTERVAL 1 MONTH)";
                            break;
                        case 'yearago':
                            $d_arg1 = "DATE_SUB(CURDATE(), INTERVAL 2 YEAR)";
                            $d_arg2 = "DATE_SUB(CURDATE(), INTERVAL 1 YEAR)";
                            break;
                        default:
                            $d_arg1 = "tbl_items.date_added";
                            $d_arg2 = "tbl_items.date_added";
                            break;
                    }
                    break;
                
                case 'sortCol':
                    $col = $value;
                    break;
                
                case 'sort':
                    $sort = $value;
                    break;
                case 'show':
                    $this->_items_per_page = $value;
                    break;
            }
        }
        if(is_numeric($acc)){
            $this->_items_per_page = $this->page($acc);
            if ($page == 1) {
                $page = 0;
            } else {
                $page = ($page * $this->_items_per_page) - $this->_items_per_page;
            }
        } else{
            if ($page == 1) {
                $page = 0;
            } else {
                $page = ($page * $this->_items_per_page) - $this->_items_per_page;
            }
        }
        $this->_query = $this->_con->prepare("SELECT 

			tbl_items.id,
			tbl_items.image,
			tbl_items.description,
            tbl_items.name,
            tbl_items.serial_num,
			tbl_items.property_num, 
			tbl_items.date_acquired,
			tbl_items.unit_val,	
			tbl_items.rem_gen,
            tbl_items.date_added,

			
			tbl_items_status.status,
			tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_employee.employee,
            tbl_accounts.username,
            tbl_items_particulars.particulars

		FROM `tbl_items`

		LEFT JOIN `tbl_items_particulars`	ON tbl_items.particulars_id = tbl_items_particulars.id

		LEFT JOIN `tbl_items_status`		ON tbl_items.status_id = tbl_items_status.id

		LEFT JOIN `tbl_items_unit`			ON tbl_items.unit_id = tbl_items_unit.id

        LEFT JOIN `tbl_items_place`			ON tbl_items.place_id = tbl_items_place.id    

        LEFT JOIN `tbl_employee`			ON tbl_items.rem_issued_to_id = tbl_employee.id 

        LEFT JOIN `tbl_accounts`			ON tbl_items.account_id = tbl_accounts.id

		WHERE

        (" . implode(' OR ', $particulars) . ") AND

		(" . implode(' OR ', $place) . ") AND

		(" . implode(' OR ', $status) . ") AND

        (" . implode(' OR ', $employee) . ") AND

		tbl_items.date_added BETWEEN {$d_arg1} AND {$d_arg2} AND

        tbl_items.name LIKE '%{$key}%' AND

        tbl_items.approved_mode = '1'

		ORDER BY {$col} {$sort}

        LIMIT :page, {$this->_items_per_page}

        ");
        $this->_query->bindParam(':page', $page, PDO::PARAM_INT);
        $this->_result = $this->_query->execute();
        
        return $this->_result;
    }
    
    public function viewMore($item_id) {
        $this->_query = $this->_con->prepare("SELECT 

			tbl_items.image,
			tbl_items.description,
            tbl_items.name,
            tbl_items.serial_num,
			tbl_items.property_num, 
			tbl_items.date_acquired,
			tbl_items.unit_val,	
			tbl_items.rem_gen,
            tbl_items.date_added,

			
			tbl_items_status.status,
			tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_employee.employee,
            tbl_accounts.username,
            tbl_items_particulars.particulars

		FROM `tbl_items`

		LEFT JOIN `tbl_items_particulars`	ON tbl_items.particulars_id = tbl_items_particulars.id

		LEFT JOIN `tbl_items_status`		ON tbl_items.status_id = tbl_items_status.id

		LEFT JOIN `tbl_items_unit`			ON tbl_items.unit_id = tbl_items_unit.id

        LEFT JOIN `tbl_items_place`			ON tbl_items.place_id = tbl_items_place.id 

        LEFT JOIN `tbl_employee`			ON tbl_items.rem_issued_to_id = tbl_employee.id   

         LEFT JOIN `tbl_accounts`			ON tbl_items.account_id = tbl_accounts.id        

		WHERE tbl_items.id = :id
                
        ");
        $this->_query->bindParam(':id', $item_id, PDO::PARAM_INT);
        $this->_result = $this->_query->execute();
        
        return $this->_result;
        
    }
    
    public function delete($item_id) {
        //Delete Item Image First from its directory
        $this->deleteImage($item_id);
        //Delete Item from the database
        $this->_query = $this->_con->prepare("DELETE FROM `tbl_items` WHERE `id`=:id");
        $this->_query->bindParam(':id', $item_id, PDO::PARAM_INT);
        $this->_result = $this->_query->execute();
        
        return $this->_result;
    }
    
    public function deleteImage($item_id) {
        $this->_query = $this->_con->prepare("SELECT `image` FROM `tbl_items` WHERE `id`=:id");
        $this->_query->bindParam(':id', $item_id, PDO::PARAM_INT);
        $this->_query->execute();
        if ($this->_query->rowCount()) {
            $rc         = $this->_query->fetch();
            $item_image = $rc['image'];
            if ($item_image != 'def.png')
                unlink('images/items/' . $item_image);
        }
        
        return true;
    }
    
    public function basicSearch($hint) {
        $this->_query = $this->_con->prepare("SELECT 

			tbl_items.id,
            tbl_items.image,
            tbl_items.name,
			tbl_items.description,
			tbl_items.property_num, 
			tbl_items.date_acquired,
			tbl_items.unit_val,	
			tbl_items.rem_gen,
			tbl_items.place_id,
            tbl_items.date_added,
			
			tbl_items_status.status,
			tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_accounts.username,

            tbl_employee.employee,
           
            tbl_items_particulars.particulars

		FROM `tbl_items`

		LEFT JOIN `tbl_items_particulars`	ON tbl_items.particulars_id = tbl_items_particulars.id

		LEFT JOIN `tbl_items_status`		ON tbl_items.status_id = tbl_items_status.id

		LEFT JOIN `tbl_items_unit`			ON tbl_items.unit_id = tbl_items_unit.id

        LEFT JOIN `tbl_items_place`			ON tbl_items.place_id = tbl_items_place.id    

        LEFT JOIN `tbl_employee`			ON tbl_items.rem_issued_to_id = tbl_employee.id 

        LEFT JOIN `tbl_accounts`			ON tbl_items.account_id = tbl_accounts.id        

		WHERE tbl_items.name LIKE '%{$hint}%' AND
	approved_mode = '1'
        ");
        
        $this->_result = $this->_query->execute();
        
        return $this->_result;
        
    }

    public function approveItem($id){
        $this->_query = $this->_con->prepare("UPDATE tbl_items SET approved_mode = '1' WHERE id = :id");
        $this->_query->bindParam(':id', $id, PDO::PARAM_INT);
        $this->_query->execute();
    }

    public function approveAllItems(){
        $this->_query = $this->_con->prepare("UPDATE tbl_items SET approved_mode = '1' WHERE approved_mode = '0'");
        $this->_query->execute();       
    }
}
?>