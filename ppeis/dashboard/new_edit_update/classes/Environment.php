<?php
class Environment {
    
    const RAW_OUTPUT = true;
    private $diskPath;
    
    
    public function getIP() {
        return Connection::connect()->getAttribute(PDO::ATTR_CONNECTION_STATUS);
    }
    
    public function phpVersion() {
        return phpversion();
    }
    
    public function os() {
        return php_uname();
    }
    
    public function browser() {
        return $_SERVER['HTTP_USER_AGENT'];
    }
    
    public function screenResolution() {
        $width  = '<script type="text/javascript"> var width = screen.width; document.write(width);</script>';
        $height = '<script type="text/javascript"> var height = screen.height; document.write(height);</script>';
        
        return $width . 'x' . $height;
    }
    
    public function totalSpace($rawOutput = false) {
        $diskTotalSpace = @disk_total_space($this->diskPath);
        
        if ($diskTotalSpace === FALSE) {
            throw new Exception('totalSpace(): Invalid disk path.');
        }
        
        return $rawOutput ? $diskTotalSpace : $this->addUnits($diskTotalSpace);
    }
    
    
    public function freeSpace($rawOutput = false) {
        $diskFreeSpace = @disk_free_space($this->diskPath);
        
        if ($diskFreeSpace === FALSE) {
            throw new Exception('freeSpace(): Invalid disk path.');
        }
        
        return $rawOutput ? $diskFreeSpace : $this->addUnits($diskFreeSpace);
    }
    
    
    public function usedSpace($precision = 1) {
        try {
            return round((100 - ($this->freeSpace(self::RAW_OUTPUT) / $this->totalSpace(self::RAW_OUTPUT)) * 100), $precision);
        }
        catch (Exception $e) {
            throw $e;
        }
    }
    
    
    public function diskPath($disk) {
        $this->diskPath = $disk;
        return $this->diskPath;
    }
    
    
    private function addUnits($bytes) {
        $units = array(
            'B',
            'KB',
            'MB',
            'GB',
            'TB'
        );
        
        for ($i = 0; $bytes >= 1024 && $i < count($units) - 1; $i++) {
            $bytes /= 1024;
        }
        
        return round($bytes, 1) . ' ' . $units[$i];
    }
    
}
?>