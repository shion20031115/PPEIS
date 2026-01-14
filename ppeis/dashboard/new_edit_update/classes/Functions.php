<?php
class Functions {
    
    public $date_now;
    
    private $_query, $_result, $_con;
    
    function __construct() {
        $this->_con = Connection::connect();
    }
    
    public function query() {
        return $this->_query;
    }
    
    public function con() {
        return $this->_con;
    }
    
    
    public static function date() {
        date_default_timezone_set('Asia/Manila');
        $date_now = date('Y-m-d');
        return $date_now;
    }

    public static function datetime() {
        date_default_timezone_set('Asia/Manila');
        $date_now = date('Y-m-d-H-i-s');
        return $date_now;
    }
    
    public static function formatNumber($num) {
        return number_format($num);
    }

    public static function formatNumberMoney($num) {
        return number_format($num, 2);
    }

    public static function formatName($name) {
        return ucwords(strtolower($name));
    }
    
    public function getLastPage() {
        return $_SERVER['HTTP_REFERER'];
    }
    
    public static function dateToStr($str) {
        $xx  = DateTime::createFromFormat('Y-m-d', $str);
        $new = $xx->format('F d, Y');
        return $new;
    }
    public static function dateToMonth($str) {
        $xx  = DateTime::createFromFormat('n', $str);
        $new = $xx->format('F');
        return $new;
    }
    public static function dateTimeToStr($str) {
        $xx  = DateTime::createFromFormat('Y-m-d H:i:s', $str);
        $new = $xx->format('F d, Y H:i:s');
        return $new;
    }   

    public static function validateImage($path){    
        $a = getimagesize($path);
        $image_type = $a[2];
         
        if(in_array($image_type , array(IMAGETYPE_GIF , IMAGETYPE_JPEG ,IMAGETYPE_PNG)))
        {
            return true;
        }
        return false;
    }
    
}
?>