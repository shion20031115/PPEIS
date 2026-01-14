<?php
class Messages {
    public static function items($act, $mes) {
        return '<p>Item ' . $act . ' ' . $mes . '</p>';
    }
    
    public static function system($act, $mes) {
        return 'System ' . $act . ' ' . $mes;
    }
    
    public static function account($act, $mes) {
        return 'Account ' . $act . ' ' . $mes;
    }
    
    public static function create($name, $act, $mes) {
        return ucfirst($name) . ' ' . $act . ' ' . $mes;
    }
}
?>