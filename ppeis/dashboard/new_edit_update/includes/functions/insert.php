<?php
function show($settings, $item, $set)
{
    switch ($set) {
        case 'place':
            $settings->getCategory('tbl_items_place');
            break;
        
        case 'unit':
            $settings->getCategory('tbl_items_unit');
            break;
        
        case 'particulars':
            $settings->getCategory('tbl_items_particulars');
            break;
        
        case 'status':
            $settings->getCategory('tbl_items_status');
            break;
        
        case 'employee':
            $settings->getCategory('tbl_employee');
            break;
        case 'fund':
            $settings->getCategory('tbl_items_funding');
            break;
    }
    
    $query = $settings->query();
    if ($query->rowCount()) {
        echo '<select class="custom-edit-select" name="' . $set . '">';
        while ($r = $query->fetch(PDO::FETCH_ASSOC)) {
            if ($item == $r['id']) {
                echo '<option value="' . $r['id'] . '" selected="selected">' . $r[$set] . '</option>';
            } else {
                echo '<option value="' . $r['id'] . '">' . $r[$set] . '</option>';
            }
        }
        echo '</select>';
    } else{
        echo 'No category yet. Please do add before proceeding to this transaction.<a href="settings.php?add'.ucfirst($set).'=true">Add</a>';
    }
}
?>