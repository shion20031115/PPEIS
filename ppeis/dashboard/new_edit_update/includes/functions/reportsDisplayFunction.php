<?php 
function displayPhysicalCount($math){
    $page     = isset($_GET['page']) ? $_GET['page'] : '1';
    $year     = Input::get('year');
    $particulars = Input::get('particulars');
    $fund     =  Input::get('fund');
    $status   =  Input::get('status');
    $queryMe  = 'year='.$year;
    $queryMe .= '&particulars='.$particulars;
    $queryMe .= '&fund='.$fund;
    $queryMe .= '&status='. $status;
    $math->showPropertyCount($page, $year, $particulars, $fund, $status); 
        if($math->query()->rowCount()){
        $r = $math->query()->fetch(PDO::FETCH_ASSOC);
        $par = $r['particulars'];
        echo '<center>';
        echo 'Report on the Physical Count of Property Plant and Equipment<br>';
        echo $par,' Inventory <br>';
        echo ' As of December', ' ', Math::getLastDay(12, $year), ', ', $year, '<br>';
        echo $r['fund'],' FUND <br>';
        echo '</center>';
        $math->query()->execute();
        echo '<table>';
        echo '<th>Unit</th>';
        echo '<th>Article/Description</th>';
        echo '<th>Property Number</th>';
        echo '<th>Unit of Meas.</th>';
        echo '<th>Unit Value</th>';
        echo '<th>Balance Per Card (Qty)</th>';
        echo '<th>On Hand Per Count (Qty)</th>';
        echo '<th colspan=2>Shortage/Overage</th>';
        echo '<th colspan=2>Remarks</th>';
        echo '<tr>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>Qty.</th>';
        echo '<th>Value</th>';
        echo '<th>Place</th>';
        echo '<th>To whom issued</th>'; 
        echo '</tr>';
        while($r = $math->query()->fetch(PDO::FETCH_ASSOC)){ 
            $currentYear = date('Y');
            echo '<tr>';
            echo '<td>', $r['unit'], '</td>';
            echo '<td><a href="view.php?id='.$r["id"].'">', $r['name'], ' ', $r['serial_num'], '</a></td>';
            echo '<td>', $r['property_num'], '</td>';
            echo '<td>1</td>';
            echo '<td>', $r['unit_val'], '</td>';
            echo '<td>1</td>';
            echo '<td>1</td>';
            echo '<td>&nbsp;</td>';
            echo '<td>&nbsp;</td>';
            echo '<td>', $r['place'], '</td>';
            echo '<td>', $r['employee'], '</td>';
            echo '</tr>';

            $math->unitValTotal += $r['unit_val'];
        }
        echo '</tr>';
        echo '<th>TOTAL</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>'.$math->query()->rowCount().'</th>';
        echo '<th>'.Math::roundResult($math->unitValTotal).'</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '</table>'; 
        $math->count =  $math->countResultPropertyCount($year, $particulars, $fund, $status); 
        $math->page = ceil($math->count/$math->_items_per_page);
        echo $par. ' | Page '.$page.' of '.$math->page, '<br>';
        echo 'Page : ';

        for($b = 1; $b <= $math->page; $b++){            
            echo '<a href="print.php?'.$queryMe.'&page='.$b.'">'.$b.'</a> | ';
        }
    }else{
        echo 'Sorry no report to generate.';
    }
}

function displaySummary($math){
    $year = Input::get('year');
    $fund =  Input::get('fund');
    $status =  Input::get('status');
    $math->showSummary($year, $fund, $status); 
    $query = $math->query();
        if($query->rowCount()){
        $r = $math->query()->fetch(PDO::FETCH_ASSOC);
        echo '<center>';
        echo 'Summary Report on the Physical Count of Propery Plant and Equipment<br>';
        echo $r['fund'],' FUND <br>';
        echo ' As of December', ' ', Math::getLastDay(12, $year), ', ', $year, '<br>';
        echo '</center>';
        $math->query()->execute();
        echo '<table>';
        echo '<th>Account Code</th>';
        echo '<th>Particulars</th>';
        echo '<th>Total Amount</th>';
        while($z = $query->fetch(PDO::FETCH_ASSOC)){
                echo '<tr>';
                echo '<td>'.$z['particulars_id'].'</td>';
                echo '<td>'.$z['particulars'].'</td>';
                echo '<td>'.Math::roundResult($math->getTotalVal($z['particulars_id'])).'</td>';
                echo '</tr>';
                $math->grand_total += $math->getTotalVal($z['particulars_id']);
        }
        echo '<th>GRAND TOTAL</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>'.Math::roundResult($math->grand_total).'</th>';
        echo '</table>';

    }else{
        echo 'Sorry no report to generate.';
    }
}

function displayAccumulatedDepreciation($math){
    $year        = Input::get('year');
    $month       = Input::get('month');
    $particulars = Input::get('particulars');
    $fund        = Input::get('fund');
    $status      = Input::get('status');
    $life        = Input::get('lifespan');

    $setYear = $year;
    $math->showAccumulatedDepreciation($year, $month, $particulars, $fund, $status, $life);   
    if($math->query()->rowCount()){
    $r = $math->query()->fetch(PDO::FETCH_ASSOC);
    echo '<center>';
    echo 'Depreciation Worksheet On Property Pant and Equipment<br>';
    echo $r['particulars'],' Inventory <br>';
    echo ' As of ', Functions::dateToMonth($month), ' ', Math::getLastDay($month, $year), ', ', $year, '<br>';
    echo $r['fund'],' FUND <br>';
    echo '</center>';
    $math->query()->execute();
    echo '<table>';
    echo '<th colspan=2>Article</th>';
    echo '<th>Description</th>';
    echo '<th>Property Number</th>';
    echo '<th>Unit of Measurement</th>';
    echo '<th>Unit Value</th>';
    echo '<th>Balance Per Card (Qty)</th>';
    echo '<th>On Hand Per Count (Qty)</th>';
    echo '<th colspan=2>Shortage/Overage</th>';
    echo '<th colspan=2>Remarks</th>';
    echo '<th>Accumulated Depreciation as of ', Functions::dateToMonth($month - 1), ' ', Math::getLastDay($month - 1, $year), ', ', $month!='01' ? $year: $year - 1,' </th>';
    echo '<th>Depreciation Expense</th>';
    echo '<th>Accumulated Depreciation as of ', Functions::dateToMonth($month), ' ', Math::getLastDay($month, $year), ', ', $year,' </th>';
    echo '<tr>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>Qty.</th>';
    echo '<th>Value</th>';
    echo '<th>Place</th>';
    echo '<th>To whom issued</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '</tr>';
    while($r = $math->query()->fetch(PDO::FETCH_ASSOC)){ 
        $givenDate = strtotime($year.'-'.$month.'-'.'1');
        $newFormat = date('Y-m-d', $givenDate);
        $yearCount =  Math::dateDiff($newFormat, $r['date_acquired']);
        $yearAcquired = date('Y', strtotime($r['date_acquired']));
        $currentYear = date('Y');
        $endLife = $yearAcquired + $life;
        if(isset($_GET['obselete_asset'])){
            $current = $math->obseleteAsset($r['unit_val']);
            $past = $math->obseleteAsset($r['unit_val']);
            $depreciationExp = '';
        }
        else
        {
            if($endLife > $currentYear || $endLife > $setYear){
            $current = $math->computeAccumulatedDepreciation($r['unit_val'], $life, $yearCount, 'current');
            $past = $math->computeAccumulatedDepreciation($r['unit_val'], $life, ($yearCount-1), 'past');
            $depreciationExp = $math->  depreciationExp($r['unit_val'], $life);
            }else{
                $current = $math->depreciated($r['unit_val'], $life, $yearCount);
                $past = $math->depreciated($r['unit_val'], $life, $yearCount);
                $depreciationExp = '';
            }
        }
        echo '<tr>';
        echo '<td>', @$math->countDistinct($r['name'], $checkName, $particulars), '</td>';
        $checkName = $r['name'];
        echo '<td>', $r['unit'], '</td>';
        echo '<td><a href="view.php?id='.$r["id"].'">', $r['name'], '</a></td>';
        echo '<td>', $r['property_num'], '</td>';
        echo '<td>1</td>';
        echo '<td>', $r['unit_val'], '</td>';
        echo '<td>1</td>';
        echo '<td>1</td>';
        echo '<td>&nbsp;</td>';
        echo '<td>&nbsp;</td>';
        echo '<td>', $r['place'], '</td>';
        echo '<td>', $r['employee'], '</td>';
        
        echo '<td>', Math::roundResult($past), '</td>';
        echo '<td>', empty($depreciationExp) ? '&nbsp;' :Math::roundResult($depreciationExp),'</td>';
        echo '<td>', Math::roundResult($current), '</td>';
        echo '</tr>';

        $math->unitValTotal += $r['unit_val'];
        $math->pastValTotal += $past;
        $math->currentValTotal += $current;
    }
    echo '</tr>';
    echo '<th>TOTAL</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>'.$math->query()->rowCount().'</th>';
    echo '<th>'.Math::roundResult($math->unitValTotal).'</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>'.Math::roundResult($math->pastValTotal).'</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>'.Math::roundResult($math->currentValTotal).'</th>';  
    echo '</table>'; 
    }else{
    echo 'Sorry, no report to generate.';
    }     
}
?>