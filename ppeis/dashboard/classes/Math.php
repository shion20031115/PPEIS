<?php 
class Math{

    private $_query, $_pdo, $_result, $_con, $_accumulatedValPerYear, $_accumulatedValPerMonth, $_finalAccumulatedVal;
    public $unitValTotal, $currentValTotal, $pastValTotal, $perCountPage, $count, $grand_total = 0;

    CONST RESIDUAL_VAL = 0.95;
    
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


    public function showAccumulatedDepreciation($page,$year, $month, $particulars, $fund, $status, $life){
        $this->_items_per_page = 8;
        if ($page == 1) {
            $page = 0;
        } else {
            $page = ($page * $this->_items_per_page) - $this->_items_per_page;
        }

     $setYear = $year;
        $this->_query = $this->_con->prepare("SELECT
			extract(year from date_acquired) as exYear,
            tbl_items.id,
            tbl_items.name,
            tbl_items.description,
            tbl_items.serial_num,
            tbl_items.property_num, 
            tbl_items.date_acquired,
            tbl_items.unit_val, 
            tbl_items.rem_gen,
            tbl_items.date_added,
            
            tbl_items_status.status,
            tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_accounts.username,
            tbl_employee.employee,
            tbl_items_particulars.particulars,
            tbl_items_funding.fund

            FROM `tbl_items`

            LEFT JOIN `tbl_items_particulars`   ON tbl_items.particulars_id = tbl_items_particulars.id

            LEFT JOIN `tbl_items_status`        ON tbl_items.status_id = tbl_items_status.id

            LEFT JOIN `tbl_items_unit`          ON tbl_items.unit_id = tbl_items_unit.id

            LEFT JOIN `tbl_items_place`         ON tbl_items.place_id = tbl_items_place.id    

            LEFT JOIN `tbl_employee`            ON tbl_items.rem_issued_to_id = tbl_employee.id 

            LEFT JOIN `tbl_items_funding`       ON tbl_items.fund_id = tbl_items_funding.id 

            LEFT JOIN `tbl_accounts`            ON tbl_items.account_id = tbl_accounts.id

            WHERE 
    
            `particulars_id` = {$particulars} AND
            `status_id` = {$status} AND
            `fund_id`   = {$fund} AND
            approved_mode = '1'
            ORDER BY particulars_id ASC
            LIMIT {$page}, {$this->_items_per_page}

        ");
        $this->_query->execute(); 
}

    public function unservsCount($year, $month, $particulars,$status,$fund,$life,$requestesby,$riab,$Inspector,$Witness){

        $this->_query = $this->_con->prepare("SELECT
            count(*) as unservs FROM tbl_items 

            WHERE 
            `particulars_id` = {$particulars} AND     
            `status_id` = {$status} AND
            `fund_id`   = {$fund} AND
            approved_mode = '1'

            ORDER BY particulars_id ASC

        ");
    $this->_query->execute(); 

    return $this->_query->fetch(PDO::FETCH_ASSOC)['unservs'];       
    }


    public function countDistinct($name, $nameCheck, $particulars){
        if($name != $nameCheck){
            $this->_pdo = $this->_con->prepare("SELECT count(id) as counter FROM tbl_items WHERE name LIKE '{$name}%' AND particulars_id = {$particulars}");
            $this->_pdo->execute();
            $this->_result = $this->_pdo->fetch(PDO::FETCH_ASSOC)['counter'];
        }else{
            $this->_result = '';
        }

        return $this->_result;
    }

    public static function roundResult($res){
        //return round($res, 2);
        return number_format((float)$res, 2, '.', ',');
    }

    public static function getLastDay($month, $year){
        if($month == 0)
        {
            return cal_days_in_month(CAL_GREGORIAN, 12, ($year-1));
        }else{
             return cal_days_in_month(CAL_GREGORIAN, $month, $year);           
        }
    }

    public static function dateDiff($d1, $d2){
        $date1 = new DateTime($d1);
        $date2 = new DateTime($d2);
        $diff = $date1->diff($date2);
        return (($diff->format('%y') * 12) + $diff->format('%m'));
    }

    public function computeAccumulatedDepreciation($val, $life, $yearCount, $check){
        $this->_accumulatedValPerYear = ($val * self::RESIDUAL_VAL) / $life;
        $this->_accumulatedValPerMonth = $this->_accumulatedValPerYear / 12;
        $this->_finalAccumulatedVal = ($check == 'current') ? ($this->_accumulatedValPerMonth) * ($yearCount + 1) : ($this->_accumulatedValPerMonth) * ($yearCount  + 1);

        return $this->_finalAccumulatedVal;
    }

    public function depreciationExp($val, $life){
        $this->_accumulatedValPerYear = ($val * self::RESIDUAL_VAL) / $life;
        $this->_accumulatedValPerMonth = $this->_accumulatedValPerYear / 12;
        $this->_finalAccumulatedVal = $this->_accumulatedValPerMonth;

        return $this->_finalAccumulatedVal;
    }

    public function depreciated($val, $life, $yearCount){
        $this->_accumulatedValPerYear = ($val * self::RESIDUAL_VAL) / $life;
        $this->_accumulatedValPerMonth = $this->_accumulatedValPerYear / 12;
        $this->_finalAccumulatedVal = $this->_accumulatedValPerMonth * ($life * 12);

        return $this->_finalAccumulatedVal;        
    }

    public function obseleteAsset($val){
        $this->_finalAccumulatedVal = $val * self::RESIDUAL_VAL;

        return $this->_finalAccumulatedVal;        
    }

    public function showPropertyCount($page, $year, $particulars, $fund, $status){
        $this->_items_per_page = 10000000;
        if ($page == 1) {
            $page = 0;
        } else {
            $page = ($page * $this->_items_per_page) - $this->_items_per_page;
        }

        $this->_query = $this->_con->prepare("SELECT
            tbl_items.id,
            tbl_items.name,
            tbl_items.description,
            tbl_items.serial_num,
            tbl_items.property_num, 
            tbl_items.date_acquired,
            tbl_items.unit_val, 
            tbl_items.rem_gen,
            tbl_items.date_added,
            
            tbl_items_status.status,
            tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_accounts.username,
            tbl_employee.employee,
            tbl_items_particulars.particulars,
            tbl_items_funding.fund

            FROM `tbl_items`

            LEFT JOIN `tbl_items_particulars`   ON tbl_items.particulars_id = tbl_items_particulars.id

            LEFT JOIN `tbl_items_status`        ON tbl_items.status_id = tbl_items_status.id

            LEFT JOIN `tbl_items_unit`          ON tbl_items.unit_id = tbl_items_unit.id

            LEFT JOIN `tbl_items_place`         ON tbl_items.place_id = tbl_items_place.id    

            LEFT JOIN `tbl_employee`            ON tbl_items.rem_issued_to_id = tbl_employee.id 

            LEFT JOIN `tbl_items_funding`       ON tbl_items.fund_id = tbl_items_funding.id 

            LEFT JOIN `tbl_accounts`            ON tbl_items.account_id = tbl_accounts.id

            WHERE 
            `particulars_id` = {$particulars} AND            
            `status_id` = {$status} AND
            `fund_id`   = {$fund} AND
            EXTRACT(YEAR FROM `date_acquired`) <= {$year} AND
            approved_mode = '1'
            ORDER BY particulars_id ASC
            LIMIT {$page}, {$this->_items_per_page}

        ");
    $this->_query->execute();
    }

    public function showSummary($year, $fund, $status){

        $this->_query = $this->_con->prepare("SELECT
            tbl_items.id,
            tbl_items.name,
            tbl_items.description,
            tbl_items.serial_num,
            tbl_items.property_num, 
            tbl_items.date_acquired,
            tbl_items.unit_val, 
            tbl_items.rem_gen,
            tbl_items.date_added,
            
            tbl_items_status.status,
            tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_accounts.username,
            tbl_employee.employee,
            tbl_items_particulars.particulars,
            tbl_items_particulars.id as particulars_id,
            tbl_items_funding.fund

            FROM `tbl_items`

            LEFT JOIN `tbl_items_particulars`   ON tbl_items.particulars_id = tbl_items_particulars.id

            LEFT JOIN `tbl_items_status`        ON tbl_items.status_id = tbl_items_status.id

            LEFT JOIN `tbl_items_unit`          ON tbl_items.unit_id = tbl_items_unit.id

            LEFT JOIN `tbl_items_place`         ON tbl_items.place_id = tbl_items_place.id    

            LEFT JOIN `tbl_employee`            ON tbl_items.rem_issued_to_id = tbl_employee.id 

            LEFT JOIN `tbl_items_funding`       ON tbl_items.fund_id = tbl_items_funding.id 

            LEFT JOIN `tbl_accounts`            ON tbl_items.account_id = tbl_accounts.id

            WHERE 
    
            `status_id` = {$status} AND
            `fund_id`   = {$fund} AND
            EXTRACT(YEAR FROM `date_acquired`) <= {$year} AND
            approved_mode = '1'
            GROUP BY particulars_id
        ");
        $this->_query->execute();
    }

    public function countResultPropertyCount($year, $particulars, $fund, $status){
        $this->_query = $this->_con->prepare("SELECT
            count(*) as countResult FROM tbl_items 

            WHERE 
            `particulars_id` = {$particulars} AND     
            `status_id` = {$status} AND
            `fund_id`   = {$fund} AND
            EXTRACT(YEAR FROM `date_acquired`) <= {$year} AND
            approved_mode = '1'

            ORDER BY particulars_id ASC

        ");
    $this->_query->execute(); 

    return $this->_query->fetch(PDO::FETCH_ASSOC)['countResult'];       
    }

    public function getTotalVal($id){
        $this->_query = $this->_con->prepare("SELECT  
        SUM(unit_val) as total FROM tbl_items WHERE
        `particulars_id` = {$id} AND
        approved_mode = '1'
        "); 
        $this->_query->execute();
        $this->_result = $this->_query->fetch(PDO::FETCH_ASSOC)['total'];
        return $this->_result;
    }



    public function showDepreciation($year, $month, $particulars, $fund, $status, $life){
     $setYear = $year;
        $this->_query = $this->_con->prepare("SELECT
            tbl_items.id,
            tbl_items.name,
            tbl_items.description,
            tbl_items.serial_num,
            tbl_items.property_num, 
            tbl_items.date_acquired,
            tbl_items.unit_val, 
            tbl_items.rem_gen,
            tbl_items.date_added,
            
            tbl_items_status.status,
            tbl_items_unit.unit,
            tbl_items_place.place,
            tbl_accounts.username,
            tbl_employee.employee,
            tbl_items_particulars.particulars,
            tbl_items_funding.fund

            FROM `tbl_items`

            LEFT JOIN `tbl_items_particulars`   ON tbl_items.particulars_id = tbl_items_particulars.id

            LEFT JOIN `tbl_items_status`        ON tbl_items.status_id = tbl_items_status.id

            LEFT JOIN `tbl_items_unit`          ON tbl_items.unit_id = tbl_items_unit.id

            LEFT JOIN `tbl_items_place`         ON tbl_items.place_id = tbl_items_place.id    

            LEFT JOIN `tbl_employee`            ON tbl_items.rem_issued_to_id = tbl_employee.id 

            LEFT JOIN `tbl_items_funding`       ON tbl_items.fund_id = tbl_items_funding.id 

            LEFT JOIN `tbl_accounts`            ON tbl_items.account_id = tbl_accounts.id

            WHERE 
    
            `particulars_id` = {$particulars} AND
            `status_id` = {$status} AND
            `fund_id`   = {$fund} AND
            EXTRACT(YEAR FROM `date_acquired`) <= {$year} AND
            approved_mode = '1'

        ");
        $this->_query->execute(); 
}
}





?>

<style type="text/css">

table {
    font-family:Arial, Helvetica, sans-serif;
    color:#000;
    font-size:12px;
    text-shadow: 1px 1px 0px #fff;
    background:#eaebec;
    margin:20px;
    border:#000 1px solid;

}
table th {
    padding:5px;
    border: #000 1px solid;

    background: #ededed;
    background: -webkit-gradient(linear, left top, left bottom, from(#ededed), to(#ebebeb));
    background: -moz-linear-gradient(top,  #ededed,  #ebebeb);
}

table tr {
    text-align: center;
}
table td {
    padding:5px;
    border: 1px solid #000;

    background: #fafafa;
    background: -webkit-gradient(linear, left top, left bottom, from(#fbfbfb), to(#fafafa));
    background: -moz-linear-gradient(top,  #fbfbfb,  #fafafa);
}
table tr.even td {
    background: #f6f6f6;
    background: -webkit-gradient(linear, left top, left bottom, from(#f8f8f8), to(#f6f6f6));
    background: -moz-linear-gradient(top,  #f8f8f8,  #f6f6f6);
}
table tr:last-child td {
    border-bottom:0;
}
table tr:last-child td:first-child {
    -moz-border-radius-bottomleft:3px;
    -webkit-border-bottom-left-radius:3px;
    border-bottom-left-radius:3px;
}
table tr:last-child td:last-child {
    -moz-border-radius-bottomright:3px;
    -webkit-border-bottom-right-radius:3px;
    border-bottom-right-radius:3px;
}

.sgntrs , .sgntrs td, .sgntrs th{
    border: none !important;
    background: #fff;
}

.sgntrs th{
    text-align: left;
}

.sgntrs tr:nth-child(2){
    text-transform: uppercase;
    font-weight: bold;
}
</style>
