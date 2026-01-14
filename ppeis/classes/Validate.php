<?php
class Validate {
    private $_con, $_passed = false, $_errors = array();
    public function __construct() {
        $this->_con = Connection::connect();
    }
    public function loginUser($SYS_UNAME, $SYS_PASS) {
        $u_name = $this->stripItem($SYS_UNAME);
        $p_word = $this->stripItem(self::encrypt($SYS_PASS));
        $query  = $this->_con->prepare("SELECT `id` FROM `tbl_accounts` WHERE `username`=:user AND `password`=:pass");
        $query->bindParam(':user', $u_name, PDO::PARAM_STR);
        $query->bindParam(':pass', $p_word, PDO::PARAM_STR);
        $query->execute();
        if ($query->rowCount()) {
            while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
                $id             = $rc['id'];
                $_SESSION['id'] = $id;
                header("Location: dashboard/items.php?cat=221");
            }
        } else {
            return 'Wrong Username and Password';
        }
    }

    private function encrypt($pass) {
        return base64_encode($pass);
    }

    public function stripItem($string) {
        return filter_var($string, FILTER_SANITIZE_MAGIC_QUOTES);
    }

    public function check($source, $items = array()) {
        foreach ($items as $item => $rules) {
            foreach ($rules as $rule => $rule_value) {
                $value = trim($source[$item]);
                $item  = $this->stripItem(ucfirst($item));
                if ($rule === 'required' && empty($value)) {
                    $this->addError("{$item} is required");
                } else if (!empty($value)) {
                    switch ($rule) {
                        case 'min':
                            if (strlen($value) < $rule_value) {
                                $this->addError("{$item} must be a minimum of {$rule_value} characters.");
                            }
                            break;
                        case 'max':
                            if (strlen($value) > $rule_value) {
                                $this->addError("{$item} must be a maximum of {$rule_value} characters.");
                            }
                            break;
                        case 'matches':
                            if ($value != $source[$rule_value]) {
                                $this->addError("{$rule_value} must match {$item}.");
                            }
                            break;
                        case 'unique':
                            $check = $this->_db->get($rule_value, array(
                                $item,
                                '=',
                                $value
                            ));
                            if ($check->count()) {
                                $this->addError("{$item} already exists.");
                            }
                            break;
                    }
                }
            }
        }
        if (empty($this->_errors)) {
            $this->_passed = true;
        }
        return $this;
    }
    private function addError($error) {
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