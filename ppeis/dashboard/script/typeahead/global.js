$(document).ready(function(){
	var des = new Bloodhound({
		datumTokenizer: Bloodhound.tokenizers.obj.whitespace('name'),
		queryTokenizer: Bloodhound.tokenizers.obj.whitespace,
		remote: 'includes/items.php?query=%QUERY'
	});

	des.initialize();

	$('#name').typeahead({
		hint: true,
		highlight: true,
		minLength: 2,

	}, {
		name: 'keyword',
		displayKey: 'name',
		source: des.ttAdapter() 
	});

});


/*$(function(){
    $(':checkbox').click(function(){
        if($(this).prop('checked', true)){
            switch($(this).attr('id')){

            case "group1":
           		$('input.group1').not(this).prop('checked', false); 
	    		$("input.group1").attr("disabled", true);
            break;

            case "group2":
            	$('input.group2').not(this).prop('checked', false); 
	    		$("input.group2").attr("disabled", true);
	    	break;

            default:
            break;
        }
    });
});*/