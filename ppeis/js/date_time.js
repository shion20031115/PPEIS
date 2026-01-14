function date_time(id) {

	date	= new Date;
	year	= date.getFullYear();
	month	= date.getMonth();
	months	= new Array('Jan', 'Feb', 'Mar', 'April', 'May', 'June', 'July', 'Aug', 'Sept', 'Oct', 'Nov', 'Dec');
	d		= date.getDate();
	day		= date.getDay();
	days	= new Array('Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday');
	
	h		= date.getHours();
	m		= date.getMinutes();
	s		= date.getSeconds();
	
	ampm 	= h > 12 ? 'PM' : 'AM';	
	
	if (h < 10) {
		h = "0" + h;
	} else if (h <=	12) {
		h = h;
		
		if (h % 12 == 0) {
			h = 12;
		}
	} else {
		h = h - 12;
		h = h; //removed zero value for a while, just discovered a new bug =333 Shit night!
		
		if (h < 10) {
			h = "0" + h;
		}
	}
	
	
	if (m < 10) {
		m = "0" + m;
	}	
	
	if (s < 10) {
		s = "0" + s;
	}

	
	result = '<div id="time">' + h + ':' + m + ':' + s + ' <div class="full">' + ampm + ', ' + days[day] +'<br/>' + months[month] + ' ' + d + ', ' + year + '</div></div>';
	document.getElementById(id).innerHTML = result;
	setTimeout('date_time("'+id+'");', '1000');
	return true;
}