<?php
class Filter {
    
    public static function stripItem($string) {
        return filter_var($string, FILTER_SANITIZE_MAGIC_QUOTES);
    }
    
    public static function stripPOST($string) {
        return filter_var($string, FILTER_SANITIZE_FULL_SPECIAL_CHARS);
    }
}
?>