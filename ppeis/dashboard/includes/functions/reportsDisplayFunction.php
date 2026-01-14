<?php

function Depreciation($math){
    $year        = Input::get('year');
    $month       = Input::get('month');
    $particulars = Input::get('particulars');
    $fund        = Input::get('fund');
    $status      = Input::get('status');
    $life        = Input::get('lifespan');

    $setYear = $year;
    $math->showDepreciation($year, $month, $particulars, $fund, $status, $life);   
    if($math->query()->rowCount()){
    $r = $math->query()->fetch(PDO::FETCH_ASSOC);
    echo '<depbody>';
    echo '<div class="printtitle">';
    echo '<center>';
    echo '<h3>Depreciation Worksheet On Property Pant and Equipment</h3><br/>';
    echo '<div class="subtitle">';
    echo $r['particulars'],' Inventory <br>';
    echo ' As of ', Functions::dateToMonth($month), ' ', Math::getLastDay($month, $year), ', ', $year, '<br>';
    echo '<h5>'.$r['fund'],' FUND </h5><br>';
    echo '</center>';
    echo '</div></div>';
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
        echo '<td>'.$r['name'].'</td>';
        echo '<td>', $r['property_num'], '</td>';
        echo '<td>', $r['unit'], '</td>';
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
    echo '<th>&nbsp;</th>';
    echo '<th>'.Math::roundResult($math->unitValTotal).'</th>';
    echo '<th>'.$math->query()->rowCount().'</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>'.Math::roundResult($math->pastValTotal).'</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>'.Math::roundResult($math->currentValTotal).'</th>';  
    echo '</table>'; 
    echo '</depbody>';
    }else{
    echo 'Sorry, no report to generate.';
    }     
}

function displayAccumulatedDepreciation($math){
    $id = $_SESSION['id'];
    $user = new User();
    $username = $user->admin($id)['username'];
    $name = $user->admin($id)['fullname'];
    $type = (($user->admin($id)['type'] == 1) ? 'Accountant' : 'Supply Officer');

    $page     = isset($_GET['page']) ? $_GET['page'] : '1';
    $year        = Input::get('year');
    $month       = Input::get('month');
    $particulars = Input::get('particulars');
    $fund        = Input::get('fund');
    $life        = Input::get('lifespan');
    $requestedby = Input::get('requestedby');
    $riab        = Input::get('riab');
    $status      = 3;
    $Inspector   = Input::get('Inspector');
    $Witness     = Input::get('Witness');



    if($status == 1)
        $outp = "SERVICEABLE";
    elseif ($status == 3)
        $outp = "UNSERVICEABLE";
    else
        $outp = "DISPOSED";

    $queryMe  = 'year='.$year;
    $queryMe .= '&month='.$month;
    $queryMe .= '&particulars='.$particulars;
    $queryMe .= '&status='.$status;
    $queryMe .= '&fund='.$fund;
    $queryMe .= '&lifespan='.$life;
    $queryMe .= '&requestedby='.$requestedby;
    $queryMe .= '&riab='.$riab;
    $queryMe .= '&Inspector='.$Inspector;
    $queryMe .= '&Witness='.$Witness;

   $connection=mysql_connect('localhost','root','');
   if($connection)mysql_select_db('db_ppeis');else{die(mysql_error());}
      $sql="SELECT * FROM tbl_employee JOIN tbl_employee_position ON tbl_employee.position_id=tbl_employee_position.id WHERE employee = '$requestedby';";
                $result=mysql_query($sql) or die(mysql_error());

                while($row=mysql_fetch_array($result)){$rbpos = $row['position'];}

      $sql="SELECT * FROM tbl_employee JOIN tbl_employee_position ON tbl_employee.position_id=tbl_employee_position.id WHERE employee = '$riab';";
                $result=mysql_query($sql) or die(mysql_error());

                while($row=mysql_fetch_array($result)){$riabpos = $row['position'];}

      $sql="SELECT * FROM tbl_employee JOIN tbl_employee_position ON tbl_employee.position_id=tbl_employee_position.id WHERE employee = '$Inspector';";
                $result=mysql_query($sql) or die(mysql_error());

                while($row=mysql_fetch_array($result)){$inspectorpos = $row['position'];}

      $sql="SELECT * FROM tbl_employee JOIN tbl_employee_position ON tbl_employee.position_id=tbl_employee_position.id WHERE employee = '$Witness';";
                $result=mysql_query($sql) or die(mysql_error());

                while($row=mysql_fetch_array($result)){$witnesspos = $row['position'];}



    $setYear = $year;
    $math->showAccumulatedDepreciation($page,$year, $month, $particulars, $fund, $status, $life);   
    if($math->query()->rowCount()){
    $r = $math->query()->fetch(PDO::FETCH_ASSOC);


        $par = $r['particulars'];
    echo '<depbody>';
    echo '<div class="printtitle">';
    echo '<center>';
    echo '<h3>INVENTORY AND INSPECTION REPORT OF '.$outp.' PROPERTY</h3><br/>';
    echo '<div class="subtitle">';
    echo $r['particulars'],' Inventory <br>';
    echo ' As of ', Functions::dateToMonth($month), ' ', Math::getLastDay($month, $year), ', ', $year, '<br>';
    echo '<h5>'.$r['fund'],' FUND </h5><br>';
    echo '</center>';
    echo '</div></div>';
    ?>
      <div style="padding: 0px 100px;font-size: 13px; text-transform: uppercase; font-family: arial;">
         <div style="margin-left: -100%">
            <center>
               <p style="text-transform: uppercase; text-decoration: underline;">NEDA REGION O2</p>
               <h5>Agency</h5>
            </center>
         </div>
         <div style="margin-left: -50%;margin-top: -25px;">
            <center>
               <p style="text-transform: uppercase; text-decoration: underline;"><?php echo $requestedby;?></p>
               <h5>Name of Accountable Officer</h5>
            </center>
         </div>
         <div style="margin-left: 25%;margin-top: -25px;">
            <center>
               <p style="text-transform: uppercase; text-decoration: underline;"><?php echo $rbpos;?></p>
               <h5>Designation</h5>
            </center>
         </div>
         <div style="margin-left: 75%;margin-top: -25px;">
            <center>
               <p style="text-transform: uppercase; text-decoration: underline;">NEDA RO2, CARIG, TUGUEGARAO CITY</p>
               <h5>Station</h5>
            </center>
         </div>

      </div>
    <?php
    $math->query()->execute();
    echo '<center>';
    echo '<table border="1">';
    echo '<tr>';
    echo '<td colspan="9"><center><b>INVENTORY</b></center></td>';
    echo '<td colspan="7"><b>INSPECTION REPORT</b></td>';
    echo '</tr>';
    echo '<tr>';
    echo '<td colspan="2"  rowspan="2" ><center>Article</center></td>';
    echo '<td rowspan="2" >QTY.</td>';
    echo '<td rowspan="2" >Unit Cost</td>';
    echo '<td rowspan="2" >Total Cost</td>';
    echo '<td rowspan="2" >Property Number</td>';
    echo '<td rowspan="2" >Date Acquired</td>';
    echo '<td rowspan="2" >No. of Years</td>';
//    echo '<td rowspan="2" >Accumulated Depreciation as of ', Functions::dateToMonth($month - 1), ' ', Math::getLastDay($month - 1, $year), ', ', $month!='01' ? $year: $year - 1,' </th>';
    echo '<td rowspan="2" >Depreciation Expense</td>';
//    echo '<td rowspan="2" >Accumulated Depreciation as of ', Functions::dateToMonth($month), ' ', Math::getLastDay($month, $year), ', ', $year,' </td>';
    echo '<td colspan="5">DISPOSITION</td>';
    echo '<td rowspan="2" >OFFICIAL RECEIPT NUMBER</td>';
    echo '<td rowspan="2">AMOUNT</td>';
    echo '</tr>';
    echo '<tr>';
    echo '<td width="40"></td>';
    echo '<td width="40"></td>';
    echo '<td width="40"></td>';
    echo '<td width="40"></td>';
    echo '<td width="40"></td>';
    echo '</tr>';
    echo '<tr>';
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
        echo '<td></td>';
        $checkName = $r['name'];
        echo '<td>', $r['name'], '</td>';
        echo '<td>1</td>';
        echo '<td>', $r['unit_val'], '</td>';
        echo '<td>', $r['unit_val'], '</td>';
        echo '<td>', $r['property_num'], '</td>';
        echo '<td>', $r['date_acquired'], '</td>';
		echo '<td>',date('Y') - $r['exYear'],'</td>';
        Math::roundResult($past);
        empty($depreciationExp) ? '&nbsp;' :Math::roundResult($depreciationExp);
        echo '<td>', Math::roundResult($current), '</td>';
        echo '<td></td>';
        echo '<td></td>';
        echo '<td></td>';
        echo '<td></td>';
        echo '<td></td>';
        echo '<td></td>';
        echo '<td></td>';
        echo '</tr>';

        $math->unitValTotal += $r['unit_val'];
        $math->pastValTotal += $past;
        $math->currentValTotal += $current;
    }
    echo '</tr>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>TOTAL</th>';
    echo '<th>'.Math::roundResult($math->unitValTotal).'</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '<th>&nbsp;</th>';
    echo '</table>';
    echo '</depbody>';
    echo '</center>';
    ?>
        <div style="padding: 10px 30px 0px; font-family: arial">
            <div style="width:50%;">
                <p style="text-indent: 30px;font-size:15px;"><B>I HEEREBY</B> request for inspection and disposition pursuant to Section 79 of PD 1445, of the property enumerated above.</p>
                <br/>
                <div style="width: 50%;float: right;">
                   <h5>Request for Inspection and Approved by:</h5><br/><br/>
                     <center>
                        <p style="text-decoration: underline; text-transform: uppercase;"><?php echo $riab;?></p>
                        <p style="font-size: 12px;">(Name and Signature)</p>
                        <br/>
                        <p style="text-decoration: underline;">Regional Director</p>
                        <p style="font-size: 12px;">(Designation)</p>
                     </center>
                </div>
                <div style="width: 50%;">
                   <h5>Requested By:</h5><br/><br/>
                     <center>
                        <p style="text-decoration: underline; text-transform: uppercase;"><?php echo $requestedby;?></p>
                        <p style="font-size: 12px;">(Signature of Accountable Officer)</p>
                        <br/>
                        <p style="text-decoration: underline;"><?php echo $rbpos;?></p>
                        <p style="font-size: 12px;">(Designation of Accountable Officer)</p>
                     </center>
                </div>
            </div>

            <div style="width: 25%;position: absolute;left: 49.5%;margin-top: -165px;">
               <p style="font-family: segoe ui;text-indent: 30px;font-size:15px;"><b>I CERTIFY</b> that I have inspected each and every article enumerated in this report and that the disposition made thereof was in my judgement, the best for the public interest.</p><br/>
                <div>
                    <br/>
                     <center>
                     <p style="text-decoration: underline; text-transform: uppercase;"><?php echo $Inspector;?></p>
                     <p style="font-size: 12px;">(Signature of Accountable Officer)</p>
                     <br/>
                     <p style="text-decoration: underline;"><?php echo $inspectorpos;?></p>
                     <p style="font-size: 12px;">(Designation)</p>
                     </center>
                </div>

            </div>

            <div style="width: 25%;position: absolute;left: 75%;margin-top: -165px;padding-bottom: 40px;">
               <p style="font-family: segoe ui; text-indent: 30px;font-size:15px;"><b>I CERTIFY</b> that I have witnessed the disposition of the articles enumerated on this report this day of</p><br/>
                <div style="width: 100%;">
                    <br/>
                    <br/>
                     <center>
                     <p style="text-decoration: underline; text-transform: uppercase;"><?php echo $Witness;?></p>
                     <p style="font-size: 12px;">(Signature and Signature of Witness)</p>                        
                     <br/>
                     <p style="text-decoration: underline;">Resident Auditor</p>
                     <p style="font-size: 12px;">(Designation)</p>
                     </center>
                </div>
            </div>
        </div>
    <?php

        $math->count =  $math->unservsCount($year, $month, $particulars,$status,$fund,$life,$requestedby,$riab,$Inspector,$Witness);
        $math->page = ceil($math->count/$math->_items_per_page);
        echo '<div style="margin-top:60px;" >';
        echo $par. ' | Page '.$page.' of '.$math->page, '<br>';
        echo 'Page : ';


        for($b = 1; $b <= $math->page; $b++){            
            echo '<a href="print.php?'.$queryMe.'&page='.$b.'">'.$b.'</a> | ';
        }
        echo '</div>';
    }else{
    echo 'Sorry, no report to generate.';
    }     
}


function displayPhysicalCount($math){
    $id = $_SESSION['id'];
    $user = new User();
    $username = $user->admin($id)['username'];
    $name = $user->admin($id)['fullname'];
    $type = (($user->admin($id)['type'] == 1) ? 'Accountant' : 'Supply Officer');

    $page     = isset($_GET['page']) ? $_GET['page'] : '1';
    $year     = Input::get('year');
    $particulars = Input::get('particulars');
    $fund     =  Input::get('fund');
    $status   =  1;
    $preparedBy = Input::get('preparedBy');
    $certifiedBy1 = Input::get('certifiedBy1');
    $certifiedBy2 = Input::get('certifiedBy2');
    $approvedBy = Input::get('approvedBy');

   $connection=mysql_connect('localhost','root','');
   if($connection)mysql_select_db('db_ppeis');else{die(mysql_error());}
      $sql="SELECT * FROM tbl_employee JOIN tbl_employee_position ON tbl_employee.position_id=tbl_employee_position.id WHERE employee = '$preparedBy';";
                $result=mysql_query($sql) or die(mysql_error());

                while($row=mysql_fetch_array($result)){$rbpos = $row['position'];}


    $queryMe  = 'year='.$year;
    $queryMe .= '&particulars='.$particulars;
    $queryMe .= '&fund='.$fund;
    $queryMe .= '&status='. $status;

    $math->showPropertyCount($page, $year, $particulars, $fund, $status); 
        if($math->query()->rowCount()){
        $r = $math->query()->fetch(PDO::FETCH_ASSOC);
        $par = $r['particulars'];
        echo '<div class="printtitle">';
        echo '<center>';
        echo '<h3 class="reporttitle">Report on the Physical Count of Property Plant and Equipment</h3><br>';
        echo '<div class="subtitle">';
        echo '<b ><z style="text-transform:uppercase;">'.$par,'</z> Inventory</b> <br>';
        echo ' As of <b>December', ' ', Math::getLastDay(12, $year), ', ', $year, '</b><br>';
        echo '<b>('.$r['fund'],' FUND)</b> <br><br>';
        echo '<p style="font-size:13px;">For which <b style="font-size:15px;text-transform:uppercase;text-decoration: underline;">'.$name.',&nbsp;&nbsp;SUPPLY OFFICER&nbsp;&nbsp;&nbsp;&nbsp;National Economic and Development Authority</b> is accountable; having assumed such accountability on '.date('F d, Y').'</p>';
        echo '</center>';
        echo '</div></div>';
        $math->query()->execute();
        echo '<center>';
        echo '<table>';
        echo '<th>Acct. Code</th>';
        echo '<th>QTY.</th>';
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
            echo '<td>'.$particulars.'';
            echo '<td>1</td>';
            echo '<td>', $r['unit'], '</td>';
            echo '<td>', $r['name'], ' ', $r['serial_num'], '</td>';
            echo '<td>', $r['property_num'], '</td>';
            echo '<td>', $r['unit'], '</td>';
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
        echo '<th>&nbsp;</th>';
        echo '<th>'.Math::roundResult($math->unitValTotal).'</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>'.$math->query()->rowCount().'</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '<th>&nbsp;</th>';
        echo '</table>'; 
        echo '</center>';
    ?>

    <center>
        <table width="95%" border="0" class="sgntrs">
            <thead>
                <th>Approved by:</th>
                <th>Certified Correct</th>
                <th>&nbsp;</th>
                <th>Approved by:</th>                
            </thead>

            <tr><td height="70"></td></tr>

            <tr>
                <td><?php echo $preparedBy;?></td>
                <td><?php echo $certifiedBy1;?></td>
                <td><?php echo $certifiedBy2;?></td>
                <td><?php echo $approvedBy;?></td>
            </tr>

            <tr>
                <td><?php echo $rbpos;?></td>
                <td>Chairman. Inventory/Inspection Committee</td>
                <td>Chief, FAD</td>
                <td>Regional Director</td>
            </tr>
        </table>
        
    </center>
    <?php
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
        echo '<div class="printtitle">';
        echo '<center>';
        echo '<h3>Summary Report on the Physical Count of Propery Plant and Equipment</h3><br>';
        echo '<div class="subtitle">';
        echo ' As of December', ' ', Math::getLastDay(12, $year), ', ', $year, '<br>';
        echo '<h5>'.$r['fund'],' FUND </h5><br>';
        echo '</div></div>';
        echo '</center>';
        $math->query()->execute();
        echo '<center>';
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
        echo '</center>';

    }else{
        echo 'Sorry no report to generate.';
    }
}

?>