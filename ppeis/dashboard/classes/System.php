<?php
class System
{
    
    private $_query, $_result, $_con;
    
    function __construct()
    {
        $this->_con = Connection::connect();
    }
    
    public function query()
    {
        return $this->_query;
    }
    
    public function con()
    {
        return $this->_con;
    }
    
    public function showEmployee(){
        $this->_query  = $this->_con->prepare( "SELECT
            tbl_employee.id,
            tbl_employee.employee,
            tbl_employee_position.position
        FROM tbl_employee
        LEFT JOIN tbl_employee_position ON tbl_employee.position_id = tbl_employee_position.id
         ORDER BY tbl_employee.employee ASC");
        $this->_result = $this->_query->execute();
        return $this->_result;
    }

    public function getSystemInformation()
    {
        
        $this->_query  = $this->_con->prepare("SELECT * FROM `tbl_system`");
        $this->_query->execute();
        $this->_result = $this->_query->fetch(PDO::FETCH_ASSOC);
        
        return $this->_result;
    }

    public function getSystemSettings()
    {
        $current = $_SESSION['id'];
        $this->_query  = $this->_con->prepare("SELECT * FROM `tbl_system_settings` WHERE `account_id`=:account");
        $this->_query->bindParam(':account', $current, PDO::PARAM_INT);
        $this->_query->execute();
        $this->_result = $this->_query->fetch(PDO::FETCH_ASSOC);
        
        return $this->_result;
    }  

    public function getItemsYear(){
        $this->_query  = $this->_con->prepare('SELECT * FROM `view_items_year`');
        $this->_result = $this->_query->execute();
        return $this->_result;
    }

    public function getCategory($table){
        $this->_query  = $this->_con->prepare("SELECT * FROM {$table}");
        $this->_result = $this->_query->execute();
        return $this->_result;
    }

    public function latestItems(){
        $this->_query  = $this->_con->prepare('SELECT * FROM  `view_latest_item`');
        $this->_result = $this->_query->execute();
        return $this->_result;   
    }

    public function getUnApprovedItems(){
        $this->_query  = $this->_con->prepare('SELECT

            view_un_approved_items.id,
            view_un_approved_items.name,
            view_un_approved_items.image,
            view_un_approved_items.description,
            view_un_approved_items.serial_num,
            view_un_approved_items.property_num, 
            view_un_approved_items.date_acquired,
            view_un_approved_items.unit_val, 
            view_un_approved_items.rem_gen,
            view_un_approved_items.date_added,
            
            tbl_items_status.status,
            tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_accounts.username,
            tbl_employee.employee,
            tbl_items_particulars.particulars

        FROM `view_un_approved_items`

        LEFT JOIN `tbl_items_particulars`   ON view_un_approved_items.particulars_id = tbl_items_particulars.id

        LEFT JOIN `tbl_items_status`        ON view_un_approved_items.status_id = tbl_items_status.id

        LEFT JOIN `tbl_items_unit`          ON view_un_approved_items.unit_id = tbl_items_unit.id

        LEFT JOIN `tbl_items_place`         ON view_un_approved_items.place_id = tbl_items_place.id    

        LEFT JOIN `tbl_employee`            ON view_un_approved_items.rem_issued_to_id = tbl_employee.id 

        LEFT JOIN `tbl_accounts`            ON view_un_approved_items.account_id = tbl_accounts.id
        ');
        $this->_query->execute();
        $this->_result = $this->_query->rowCount();
        return $this->_result;         
    }
}
?>