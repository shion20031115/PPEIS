//Group 1 Checkbox Function
$(function(){
	  enable_cb();
	  $("#group1").click(enable_cb);
	});

	function enable_cb(){
	  if (this.checked) {
	  	$('input.group1').not(this).prop('checked', false); 
	    $("input.group1").attr("disabled", true);
	  } else{
	    $("input.group1").removeAttr("disabled");
	  }
	}

//Group 2 Checkbox Function
$(function(){
	  enable_cb2();
	  $("#group2").click(enable_cb2);
	});

	function enable_cb2(){
	  if (this.checked) {
	  	$('input.group2').not(this).prop('checked', false); 
	    $("input.group2").attr("disabled", true);
	  } else{
	    $("input.group2").removeAttr("disabled");
	  }
	}

//Group 3 Checkbox Function
$(function(){
	  enable_cb3();
	  $("#group3").click(enable_cb3);
	});

	function enable_cb3(){
	  if (this.checked) {
	  	$('input.group3').not(this).prop('checked', false); 
	    $("input.group3").attr("disabled", true);
	  } else{
	    $("input.group3").removeAttr("disabled");
	  }
}

function checkall(items)
  {
    if(document.getElementById('all').checked==true)
    {
	
		var $table = $('table'),
		checkboxColumn = 8;

		// checkboxes updates
		$table.find('tbody').on('change', 'input', function () {
		var $cell = $(this).closest('td');
		if ($cell[0].cellIndex === checkboxColumn) {
			$cell.closest('tr').toggleClass('checked', this.checked);
			// update cache with checkbox state
			$table.trigger('updateCell', [ $cell[0] ]);
		}
		});

		$table.find('thead input').on('change', function(){
		var chk = this.checked;
		$table.find('tbody tr').each(function(){
			$(this).find('td:eq(' + checkboxColumn + ') input')
				.prop('checked', chk)
				.trigger('change');
		});
		});

		var headers = {};
		headers[checkboxColumn] = { sorter: false };
	
      var chkelement=document.getElementsByName(items);
      for(var i=0;i<chkelement.length;i++)
      {
        chkelement.item(i).checked=true;
      }
    }
    else
    {

		var $table = $('table'),
		checkboxColumn = 8;

		// checkboxes updates
		$table.find('tbody').on('change', 'input', function () {
		var $cell = $(this).closest('td');
		if ($cell[0].cellIndex === checkboxColumn) {
			$cell.closest('tr').toggleClass('checked', this.checked);
			// update cache with checkbox state
			$table.trigger('updateCell', [ $cell[0] ]);
		}
		});

		$table.find('thead input').on('change', function(){
		var chk = this.checked;
		$table.find('tbody tr').each(function(){
			$(this).find('td:eq(' + checkboxColumn + ') input')
				.prop('checked', chk)
				.trigger('change');
		});
		});
		
	  var chkelement=document.getElementsByName(items);
      for(var i=0;i<chkelement.length;i++)
      {
        chkelement.item(i).checked=false;
      }
    }
 }

//Group 4 Checkbox Function
$(function(){
	  enable_cb3();
	  $("#group4").click(enable_cb4);
	});

	function enable_cb4(){
	  if (this.checked) {
	  	$('input.group4').not(this).prop('checked', false); 
	    $("input.group4").attr("disabled", true);
	  } else {
	    $("input.group4").removeAttr("disabled");
	  }
}