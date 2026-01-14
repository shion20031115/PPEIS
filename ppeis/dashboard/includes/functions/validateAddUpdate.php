<?php
if (Input::exists()) {
    $validate = new Validate();
    if (isset($_POST['update'])) {
        $id = Filter::stripPOST($_POST['item_id']);
    } else {
        $id = NULL;
    }
    $validation = $validate->check($_POST, $id, array(
        'img' => array(
            'valid' => true,
            'type' => array('JPG', 'PNG'),
            'max_size' => 10000000,
            'exists' => true
        ),
        'name' => array(
            'required' => true
        ),
        'description' => array(
            'required' => true,
            'min' => 5,
            'max' => 100,
            'format' => true
        ),
        'serial_number'  => array(
            //'format' => true,
            'unique' => 'serial_num'
        ),
        'property_number' => array(
            'required' => true,
            'format' => true,
            'unique' => 'property_num'
        ),
        'value' => array(
            'required' => true,
            'numeric' => true
        ),
        'remarks' => array(
            'min' => 10,
            'max' => 100,
			'format' =>true
        ),
        'date' => array(
            'required' => true,
            'valid_date' => true,
            'current' => Functions::date()
        ),
		'date_unserviceable' => array(
           'date_unserviceable' => true,
		   'current' => Functions::date()
        ),
		'date_depreciate' => array(
           'date_depreciate' => true,
		   'current' => Functions::date()
        ),
        'disposal' => array(
           'disposal' => true,
           'current' => Functions::date()
        ),
        'employee' => array(
            'required' => true,
            'format' => true
        )
    ));
    
    if ($validation->passed()) {
        
        if (isset($_POST['update'])) {
            $act->deleteImage($item_id);
        }
        
        $user = Input::get('user');
        $img  = $_FILES['img']['name'];
        $cat  = Input::get('category');
        $d    = Input::get('date');
        $p    = Input::get('place');
        $name = Functions::formatName(Input::get('name'));
        $des  = Input::get('description');
        $u    = Input::get('unit');
        $s_n  = Input::get('serial_number');
		$du   = Input::get('date_unserviceable');
		$date_dep = Input::get('date_depreciate');
        $disp = Input::get('disposal');
        $p_n  = Input::get('property_number');
        $s    = Input::get('status');
        $v    = Input::get('value');
        $r    = Input::get('remarks');
        $i_t  = Input::get('employee');
        $fund = Input::get('fund');
        
        if (empty($img)) {
            $img = 'def.png';
        } else {
            $target_dir    = 'images/items/';
            $target_file   = $img;
            $imageFileType = strtoupper(pathinfo($target_file, PATHINFO_EXTENSION));
            $imageSize     = $_FILES['img']['size'];
            $tmp_name      = $_FILES['img']['tmp_name'];
            
            $target_check = $target_dir . basename($target_file);
            
            move_uploaded_file($tmp_name, $target_dir . $target_file);
        }
        
        if (isset($_POST['add'])) {
            if(empty($du) && empty($date_dep) && empty($disp)){
				$du="0000-00-00";
				$date_dep=$du;
                $disp=$du;
			}
			if($s=="Serviceable"){
				$s=1;
			}
			elseif($s=="Unserviceable"){
				$s=3;
			}
            elseif($s=="Disposed"){
                $s=4;
            }
			
            $items = array(
                'image' => $img,
                'user' => $user,
                'category' => $cat,
                'date' => $d,
				'date_unserviceable' => $du,
				'date_depreciate' => $date_dep,
                'disposal' => $disp,
                'place' => $p,
                'name'  => $name,
                'description' => $des,
                'unit' => $u,
                'serial' => $s_n,
                'property' => $p_n,
                'status' => $s,
                'value' => $v,
                'remarks' => $r,
                'issued' => $i_t,
                'fund' => $fund
            );
            
            $act->add($items);
            $message      = 'added';
            $errorMessage = 'adding';
            $redirect     = $cat;
        } else {
		
            if(empty($du) && empty($date_dep)){
                $du="0000-00-00";
                $date_dep=$du;
            }
			
           if($s=="Serviceable"){
				$s=1;
			}
			elseif($s=="Unserviceable"){
				$s=3;
			}
            elseif($s=="Disposed"){
                $s=4;
            }
            $items = array(
                'id' => $item_id,
                'image' => $img,
                'user' => $user,
                'date' => $d,
				'date_unserviceable' => $du,
				'date_depreciate' => $date_dep,
                'disposal' => $disp,
                'place' => $p,
                'name' => $name,
                'description' => $des,
                'unit' => $u,
                'serial' => $s_n,
                'property' => $p_n,
                'status' => $s,
                'value' => $v,
                'remarks' => $r,
                'issued' => $i_t,
                'fund' => $fund
            );
            
            $act->update($items);
            $message      = 'updated';
            $errorMessage = 'updating';
            $redirect     = $_POST['particulars_id'];
        }
        
        if ($act->query()) {
            echo Messages::items($message, 'successfully!');
           header('refresh:2;url=items.php?cat=' . $redirect);
        } else {
            echo Messages::items($errorMessage, 'failed!');
        }
        
    } else {
        foreach ($validation->errors() as $error) {
            echo '<div class="result-for"><div class="res-for">'.$error, '</div></div>';
        }
    }
}

function checkRefreshMode($redirect){
    $sys = new System();
    if($sys->getSystemSettings()['refresh_to_view'] == 1){
      header('refresh:2;url=items.php?cat=' . $redirect);
    }
}
?>