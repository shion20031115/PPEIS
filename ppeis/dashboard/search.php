<?php

require_once 'set.php';
$act = new Actions();
		
if (isset($_GET['search'])) {
    $hint = Filter::stripPOST($_GET['search']);
    searchItems($act, $hint);
}

function searchItems($act, $hint) {
    $act->basicSearch($hint);
    $query = $act->query();
    if ($query->rowCount()) {
		$count  = $query->rowCount();
			$result = '<div class="res-res">'.$count.' result'.(($count > 1) ? 's':'').' for "<strong>'.$hint.'</strong>"</div>';
			echo $result;
			for($i  = 0;$i<3 && $i < $count;$i++){
				$rc = $query->fetch(PDO::FETCH_ASSOC);
				echo '<a id="res-link" href="view.php?id=' . $rc['id'] . '"><div class="res-item"><div class="res-image"><img src="../dashboard/images/items/'.$rc['image'].'"/></div><div class="res-details"><div class="res-desc">' . $rc['name'] . '</div><div class="res-info">' . Functions::dateToStr($rc['date_acquired']) . ' &middot; ' . $rc['particulars'] . ' &middot; ' . $rc['place'] . ' &middot; ₱'.Functions::formatNumberMoney($rc['unit_val']).'</div></div></div></a>'; 
				echo '<div style="clear:both"></div>';
			}
			$showAll =  ($count > 1) ? '<div class="res-view"><a href="basicsearch.php?hint='.$hint.'">Show all</a></div>' : '';
			echo $showAll;
		
    } else {
        echo '<div class="res-none">No result for "<strong>'.$hint.'</strong>"</div>';
    }
}
?>