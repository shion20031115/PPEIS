$(document).ready(function(){

    jQuery("div.results").live("click",function(e){ 
        var $clicked = $(e.target);
        var $name = $clicked.find('.name').html();
        var decoded = $("</div>").html($name).text();
        $('#searchid').val(decoded);
    });

    jQuery(document).live("click", function(e) { 
        var $clicked = $(e.target);
        if (! $clicked.hasClass("search")){
        jQuery("div.results").fadeOut(); 
        }
    });

}