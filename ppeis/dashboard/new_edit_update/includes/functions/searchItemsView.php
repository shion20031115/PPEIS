<?php 
$query = $act->query();
if ($query->rowCount()) {
	echo '<form action="" method="POST">';

    echo '<table class="tablesorter"><thead><tr>';
    echo '<th>#</th>';
    echo '<th>Name</th>';
    echo '<th>Unit</th>';
    echo '<th>Place</th>';
    echo '<th>Unit Value</th>';
    echo '<th>Acquired</th>';
    echo '<th>Status</th>';
    echo '<th>Issued To</th>';
        echo '<th><input type="checkbox" name="all" id="all" onclick="return checkall(\'items[]\');" >Action';
				?>
					<span class="tooltipme" onclick="tooltip.pop(this, 'Click on headings title for easy sorting<br/>Resize columns by dragging between columns head')"> 
					[?]
					</span>
				<?php
		echo '</th></tr></thead>';
	$c = 0;
    while ($rc = $query->fetch(PDO::FETCH_ASSOC)) {
        $c++;
        echo '<tr id="id'.$c.'">';
        echo '<td>' . $c . '</td>';
        echo '<td>' . $rc['name'] . '</td>';
        echo '<td>' . $rc['unit'] . '</td>';
        echo '<td>' . $rc['place'] . '</td>';
        echo '<td>' . Functions::formatNumberMoney($rc['unit_val']) . '</td>';
        echo '<td> ' . Functions::dateToStr($rc['date_acquired']) . '</td>';
        echo '<td>' . $rc['status'] . '</td>';
        echo '<td>' . $rc['employee'] . '</td>';
		echo '<td><input id="select_check" class="select_check" type="checkbox" name="items[]" value="' . $rc['id'] . '"/><a href="update.php?id=' . $rc['id'] . '"><img src="/images/edit.png"/>Edit</a></td>';
        echo '</tr>';
		
	?>
	<script type="text/javascript">

		$("#id<?= $c; ?> td:not(:last-child)").dialog({
			dialogClass: 'fixed-dialog',
			mask: false,
			height: 'auto',
			title: 'ITEM INFORMATION',
			html: '<?php 
			echo 
			'<div class="item_pop">'.
			'<div class="item-img"><img src="/dashboard/images/items/'. $rc['image'].'"/></div>'.
			'<div class="item_cont"><div class="left">Name:</div><div class="right">'.$rc['name'].'</div></div>'. 
			'<div class="item_cont"><div class="left">Description:</div><div class="right">'. $rc['description'].'</div></div>'.
			'<div class="item_cont"><div class="left">Serial Number:</div><div class="right">'. $rc['serial_num'].'</div></div>'.
			'<div class="item_cont"><div class="left">Property Number:</div><div class="right">'. $rc['property_num'].'</div></div>'.
			'<div class="item_cont"><div class="left">Unit:</div><div class="right">'. $rc['unit'].'</div></div>'.
			'<div class="item_cont"><div class="left">Place:</div><div class="right">'. $rc['place'].'</div></div>'.
			'<div class="item_cont"><div class="left">Remarks:</div><div class="right">'. $rc['rem_gen'].'</div></div>'.
			'<div class="item_cont"><div class="left">Value:</div><div class="right">'. Functions::formatNumberMoney($rc['unit_val']).'</div></div>'.
			'<div class="item_cont"><div class="left">Acquired:</div><div class="right">'. Functions::dateToStr($rc['date_acquired']).'</div></div>'.
			'<div class="item_cont"><div class="left">Date Added:</div><div class="right">'. $rc['date_added'].'</div></div>'.
			'<div class="item_cont"><div class="left">Status:</div><div class="right">'. $rc['status'].'</div></div>'.
			'<div class="item_cont"><div class="left">Issued to:</div><div class="right">'. $rc['employee'].'</div></div>'.
			'<div class="item_cont"><div class="left">Added by:</div><div class="right">'. $rc['username'].'</div><div id="clear"></div></div></div>'.
			'<div class="item-botm-pop"></div>';
			?>',
			callback:function(){
			console.log('CALLBACKS')}
		});
			</script>
	 
	<?php  
    }
    echo '</table>';
    echo '<div class="perpage"><button type="submit" name="delete" onClick="return confirm(\'Delete this item?\')">Delete</button></div>';
    echo '</form>';
  } else {
    echo '<br>Sorry no result found.';
   }
?>