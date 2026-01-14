<?php

function category($sys, $hint, $group)
{
    switch ($hint) {
        case 'particulars':
            $sys->getCategory('tbl_items_particulars');
            echo '<input type="checkbox" name="' . $hint . '[]" value="all" id="' . $group . '">All<br>';
            break;
        
        case 'place':
            $sys->getCategory('tbl_items_place');
            echo '<input type="checkbox" name="' . $hint . '[]" value="anywhere" id="' . $group . '">Anywhere<br>';
            break;
        
        case 'status':
            $sys->getCategory('tbl_items_status');
            echo '<input type="checkbox" name="' . $hint . '[]" value="both" id="' . $group . '">Both<br>';
            break;
        
        case 'employee':
            $sys->getCategory('tbl_employee');
            echo '<input type="checkbox" name="' . $hint . '[]" value="anyone" id="' . $group . '">Anyone<br>';
            break;
    }
    
    $query = $sys->query();
    if ($query->rowCount()) {
        while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
            echo '<input type="checkbox" name="' . $hint . '[]" value="' . $rc['id'] . '" class="' . $group . '">' . $rc[$hint] . '<br>';
        }
    }
    
    return true;
}
?>