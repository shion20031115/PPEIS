<?php
class Settings {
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

    public function updateEmployee( $id, $employee, $position) {
        $this->_query  = $this->_con->prepare( "UPDATE
        `tbl_employee`
        SET
            `employee` = ?,
            `position_id` = ?
        WHERE `id` = {$id}" );
        $this->_result = $this->_query->execute( array(
            $employee,
            $position
        ) );
        return $this->_result;
    }    
    public function updateSystemInformation( $id, $title, $version, $copyright) {
        $this->_query  = $this->_con->prepare( "UPDATE
        `tbl_system`
        SET
            `title` = ?,
            `version` = ?,
            `copyright` = ?
        WHERE `id` = {$id}" );
        $this->_result = $this->_query->execute( array(
             $title,
            $version,
            $copyright
        ) );
        return $this->_result;
    }

     public function updateSystemSettings( $id, $ref, $theme) {
        $this->_query  = $this->_con->prepare( "UPDATE
        `tbl_system_settings`
        SET
            `refresh_to_view` = ?,
            `theme` = ?
        WHERE `id` = {$id}" );
        $this->_result = $this->_query->execute( array(
            $ref,
            $theme
        ) );
        return $this->_result;
    }
    
    public function updateAccount( $id, $username, $password, $fullname, $type ) {
        $this->_query  = $this->_con->prepare( "UPDATE
        `tbl_accounts`
        SET
            `username`= ?,
            `password` = ?,
            `fullname` = ?,
            `type`     = ?
        WHERE `id`= {$id}
        " );
        $this->_result = $this->_query->execute( array(
            $username,
            $password,
            $fullname,
            $type
        ) );
        return $this->_result;
    }
    
    public function deleteAccount( $id ) {
        $this->_query  = $this->_con->prepare( "DELETE FROM
        `tbl_accounts`
        WHERE `id` = {$id}
        " );
        $this->_result = $this->_query->execute();
        return $this->_result;
    }
    
    public function update( $t, $item, $i, $val ) {
        $this->_query = $this->_con->prepare( "UPDATE {$t} SET {$item}=:v WHERE `id`=:id" );
        $this->_query->bindParam( ':v', $val, PDO::PARAM_STR );
        $this->_query->bindParam( ':id', $i, PDO::PARAM_STR );
        $this->_result = $this->_query->execute();
        
        return $this->_result;
    }
    
    public function delete( $t, $i ) {
        $this->_query = $this->_con->prepare( "DELETE FROM {$t} WHERE `id`=:id" );
        $this->_query->bindParam( ':id', $i, PDO::PARAM_STR );
        $this->_result = $this->_query->execute();
        
        return $this->_result;
    }
    
    public function add( $t, $items, $id, $val ) {
        if ( $items == 'particulars' ) {
            $this->_query = $this->_con->prepare( "INSERT INTO `{$t}` SET `{$items}`=:v, `id`=:id" );
            $this->_query->bindParam( ':v', $val, PDO::PARAM_STR );
            $this->_query->bindParam( ':id', $id, PDO::PARAM_INT );
            $this->_result = $this->_query->execute();
        } else {
            $this->_query = $this->_con->prepare( "INSERT INTO `{$t}` SET `{$items}`=:v" );
            $this->_query->bindParam( ':v', $val, PDO::PARAM_STR );
            $this->_result = $this->_query->execute();
        }
        return $this->_result;
    }
    
    public function addUser( $uname, $fname, $pass, $type ) {
        
        $this->_query  = $this->_con->prepare( "INSERT INTO 

        `tbl_accounts`
        (
         username,
         fullname,
         password,
         type
         )

        VALUES (?, ?, ?, ?)

        " );
        $this->_result = $this->_query->execute( array(
             $uname,
            $fname,
            $pass,
            $type
        ) );
        
        return $this->_result;
        
    }
    public function addEmployee( $employee, $pos) {
        
        $this->_query  = $this->_con->prepare( "INSERT INTO 

        `tbl_employee`
        (
         employee,
         position_id
         )

        VALUES (?, ?)

        " );
        $this->_result = $this->_query->execute( array(
            $employee,
            $pos
        ) );
        
        return $this->_result;
        
    }
}
?>