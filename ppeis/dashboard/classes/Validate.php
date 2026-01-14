<?php
class Validate {
    
    private $_con, $_passed = false, $_query, $_errors = array();
    
    public $tmp_name, $target_dir, $target_file;
    
    public function __construct() {
        $this->_con = Connection::connect();
    }
    
    
    private function encrypt( $pass ) {
        return base64_encode( $pass );
    }
    
    public function check( $source, $item_id, $items = array() ) {
        foreach ( $items as $item => $rules ) {
            if ( $item == 'img' ) {
                
                $this->target_dir  = 'images/items/';
                $this->target_file = $_FILES[$item]['name'];
                $imageFileType     = strtoupper( pathinfo( $this->target_file, PATHINFO_EXTENSION ) );
                $imageSize         = $_FILES[$item]['size'];
                $this->tmp_name    = $_FILES[$item]['tmp_name'];
                
                $target_check = $this->target_dir . basename( $_FILES[$item]["name"] );
                
                foreach ( $rules as $rule => $rule_value ) {
                    
                    $value = Filter::stripItem( $this->target_file );
                    
                    if ( !empty( $value ) ) {
                        
                        switch ( $rule ) {

                            case 'valid':
                                if(!@Functions::validateImage($this->tmp_name)){
                                    $this->addError( "{$item} is not a valid image file." );
                                }
                            break;
                            case 'type':
                                if ( !in_array($imageFileType, $rule_value) ) {
                                    $this->addError( "{$item} type should be JPG or PNG." );
                                }
                                break;
                            case 'exists':
                                if ( file_exists( $target_check ) ) {
                                    $this->addError( "{$item} already exists. Please choose another." );
                                }
                                break;
                            case 'min_size':
                                if ( $imageSize < $rule_value ) {
                                    $rule_value = ceil( $rule_value / 1000 );
                                    $this->addError( "{$item} size should be a minimum of {$rule_value} KB." );
                                }
                                break;
                            case 'max_size':
                                if ( $imageSize > $rule_value ) {
                                    $rule_value = round( ( $rule_value / 1024 ) / 1024 );
                                    $this->addError( "{$item} size should be a maximum of {$rule_value} MB." );
                                }
                                break;
                                
                        }
                    }
                }
                
            } else {
                foreach ( $rules as $rule => $rule_value ) {
                    $value   = trim( $source[$item] );
                    $item    = Filter::stripItem( $item );
                    $itemNow = ucfirst( str_replace( '_', ' ', $item ) );
                    if ( $rule === 'required' && empty( $value ) ) {
                        $this->addError( "{$itemNow} is required" );
                    } else if ( !empty( $value ) ) {
                        switch ( $rule ) {
                            case 'min':
                                if ( strlen( $value ) < $rule_value ) {
                                    $this->addError( "{$itemNow} must be a minimum of {$rule_value} characters." );
                                }
                                break;
                            case 'max':
                                if ( strlen( $value ) > $rule_value ) {
                                    $this->addError( "{$itemNow} must be a maximum of {$rule_value} characters." );
                                }
                                break;
                            case 'format':
                                if ( preg_match( "/[^a-z_\-0-9 '.,]/iu", $value ) ) {
                                    $this->addError( "{$itemNow} should only contain alphanumeric, underscore, comma, single quote and hyphen characters." );
                                }
                                break;
                            case 'valid_date':
                                $newDate = str_replace( '-', '', $value );
                                $year    = substr( $newDate, 0, 4 );
                                $month   = substr( $newDate, 4, -2 );
                                $day     = substr( $newDate, 6 );
                                if ( !checkdate( $month, $day, $year ) ) {
                                    $this->addError( "{$itemNow} is invalid date." );
                                }
                                break;
							case 'date_unserviceable':
								if(!empty($value)){
									$newDate=str_replace('-','',$value);
									$year=substr($newDate,0,4);
									$month=substr($newDate,4,-2);
									$day=substr($newDate,6);
									if ( !checkdate( $month, $day, $year ) ) {
                                    $this->addError( "{$itemNow} is invalid date." );
									}
								}
								else{
									return true;
								}
								break;
							case 'date_depreciate':
								if(!empty($value)){
									$newDate=str_replace('-','',$value);
									$year=substr($newDate,0,4);
									$month=substr($newDate,4,-2);
									$day=substr($newDate,6);
									if ( !checkdate( $month, $day, $year ) ) {
                                    $this->addError( "{$itemNow} is invalid date." );
									}
								
								}
								else{
									return true;
								}
								break;
                            case 'date_disposed':
                                if(!empty($value)){
                                    $newDate=str_replace('-','',$value);
                                    $year=substr($newDate,0,4);
                                    $month=substr($newDate,4,-2);
                                    $day=substr($newDate,6);
                                    if ( !checkdate( $month, $day, $year ) ) {
                                    $this->addError( "{$itemNow} is invalid date." );
                                    }
                                
                                }
                                else{
                                    return true;
                                }
                                break;
                            case 'current':
                                $checkDate = $value;
                                if ( $checkDate > $rule_value ) {
                                    $this->addError( "{$itemNow} is invalid and greater than the current date." );
                                }
                                break;
                            case 'numeric':
                                if ( !is_numeric( $value ) ) {
                                    $this->addError( "{$itemNow} must be numeric." );
                                }
                                break;
                            case 'not_numeric':
                                if ( is_numeric( $value ) ) {
                                    $this->addError( "{$itemNow} must not be numeric type." );
                                }
                                break;
                            case 'alphanumeric':
                                if ( preg_match( "/[^a-z0-9]/i", $value ) ) {
                                    $this->addError( "{$itemNow} should only contain alphanumeric characters." );
                                }
                                break;
                            case 'unique':
                                $this->_query = $this->_con->prepare( "SELECT `id` FROM `tbl_items` WHERE id=:item_id AND {$rule_value}=:val" );
                                $this->_query->bindParam( ':item_id', $item_id, PDO::PARAM_INT );
                                $this->_query->bindParam( ':val', $value, PDO::PARAM_STR );
                                $this->_query->execute();
                                if ( !$this->_query->rowCount() ) {
                                    $this->_query = $this->_con->prepare( "SELECT {$rule_value} FROM `tbl_items` WHERE {$rule_value}=:val" );
                                    $this->_query->bindParam( ':val', $value, PDO::PARAM_STR );
                                    $this->_query->execute();
                                    if ( $this->_query->rowCount() ) {
                                        $this->addError( "{$itemNow} already exists in the database." );
                                    }
                                }
                                
                                break;
                            
                            case 'unique_u':
                                $this->_query = $this->_con->prepare( "SELECT {$rule_value} FROM `tbl_accounts` WHERE {$rule_value}=:val" );
                                $this->_query->bindParam( ':val', $value, PDO::PARAM_STR );
                                $this->_query->execute();
                                
                                if ( $this->_query->rowCount() ) {
                                    $this->addError( "{$itemNow} already exists in the database." );
                                }
                                break;
                            
                            case 'unique_column':
                                $item         = ( $item == 'particular_code' ) ? 'id' : $item;
                                $this->_query = $this->_con->prepare( "SELECT {$item} FROM {$rule_value} WHERE {$item}=:val" );
                                $this->_query->bindParam( ':val', $value, PDO::PARAM_STR );
                                $this->_query->execute();
                                
                                if ( $this->_query->rowCount() ) {
                                    $this->addError( "{$item} already exists in the database." );
                                }
                                break;
                        }
                    }
                }
            }
        }
        if ( empty( $this->_errors ) ) {
            $this->_passed = true;
        }
        
        return $this;
    }
    
    private function addError( $error ) {
        $this->_errors[] = $error;
    }
    public function errors() {
        return $this->_errors;
    }
    
    public function passed() {
        return $this->_passed;
    }
}
?>