/*
 * 插件：YCKIT Dialog V1.0
 * 作者：WISE.KIM
 * 更新：2014/09/26
 * 邮箱：129@jinzhe.net
 */
(function($){
	var isTouch=('ontouchstart' in window),click=isTouch?'touchstart':'click';
	$.fn.dialog=function(options){
		var $this=$(this);
			$this.attr({
				'onSelectStart'	:'return false;',
				'style'			:'-moz-user-select: none; -khtml-user-select: none; user-select: none;'
			});
		var options=$.extend({
			title:'',
			width:400,
			left:false,
			top:false,
			html:'',
			mask:true,
			drag:false,
			close:true,
			closeText:'x',
			callback:function(){},
			callbackClose:function(){}
		},options);

		var main=function(){
			try{
				$('#dialog-layout').fadeOut('fast',function(){
					$('#dialog-mask').remove();
					$(this).empty().remove();
				});
			}catch(e){}
			if(options.mask){
				var $mask=$('<div />');
					$mask.attr('id','dialog-mask');
					$mask.addClass('dialog-mask');
					$mask.css({
						top:0,
						left:0,
						width:$(document).width()+'px',
						height:$(document).height()+'px'
					});
					$(document.body).append($mask);	
			}
			var $layout=$('<div />');
				$layout.attr('id','dialog-layout');
				$layout.addClass('dialog-layout');
				$layout.css({
					top:(($(window).height()-options.height)/2+$(document).scrollTop())+'px',
					left:($(document).width()-options.width)/2+'px',
					width:options.width+'px',
					height:options.height=='auto'?100:options.height+'px'
				});
			$(document.body).append($layout);
			var $content=$('<div />');
				$content.attr('id','dialog-content');
				$content.addClass('dialog-content');
				$content.width(options.width);
				$content.height(options.height);
				$content.appendTo($layout);
	

					
			var $title=$('<div />');
	 			$title.addClass('dialog-title');
				$title.appendTo($content);
				$title.html(options.title).wrapInner("<span />");
	 		if(options.close){
				var $close=$('<a href="javascript:void(0)" id="dialog-close">'+options.closeText+'</a>');
					$close.addClass('dialog-close');
					$close.appendTo($content);
					$close.on('click',function(){
						options.callbackClose();
						$.dialogClose();
					});
			}
			var $html=$('<div />');
	 			$html.addClass('dialog-html');
				$html.appendTo($content);
				$html.html(options.html);
				$content.append($html);
				$layout.fadeIn('fast',function(){
					$layout.addClass('dialog-layout-animate');
				});
				$layout.css({height:options.height=='auto'?$html.innerHeight():options.height+'px'});
				//$layout.css({top:(($(window).height()-(options.height=='auto'?$html.innerHeight():options.height))/2+$(document).scrollTop())+'px'});
				$layout.css({top:100+'px'});
				$("#cover").fadeIn('slow');
			if(options.drag){
				var isTouch=('ontouchstart' in window);
				var dragging = false,iX, iY,oX,oY,$clone;
				var ww=$(document).width()-options.width;
				var wh=$(document).height()-$html.innerHeight();
				$(window).resize(function(){
					ww=$(window).width()-options.width;
					wh=$(window).height()-$html.innerHeight();
				});
				var drag={
					begin:function(e){
						if(e.which!=1)return false;
			            dragging = true;
			            var offset =$layout.offset();
						if(isTouch){
							var touch=e.originalEvent.changedTouches[0];
							$("#test").html(offset.left);
				            iX = touch.pageX - offset.left;
				            iY = touch.pageY - offset.top;
						}else{
				            var e = e || window.event;
				            iX = e.pageX - offset.left;
				            iY = e.pageY - offset.top;
						}
			            $layout.css("cursor","move");
						$clone=$('<div />');
						$clone.css({
							position:'absolute',
							top:offset.top+'px',
							left:offset.left+'px',
							width:options.width+'px',
							height:options.height=='auto'?$html.innerHeight():options.height+'px',
							opacity:.7,
							background:'#fff',
							'-moz-user-select':'none',
							'-webkit-user-select':'none',
							'user-select':'none',
							zIndex:9999999999999
						});
						$clone.attr({
							'onSelectStart'	:'return false;',
						});
						$(document.body).append($clone);
			            return false;
					},
					move:function(e){
			            if (dragging) {
			            	if(isTouch){
			            		var touch=e.originalEvent.changedTouches[0];
					            oX = touch.pageX - iX;
					            oY = touch.pageY - iY;	
			            	}else{
			            		var e=e = e || window.event;
					            oX = e.pageX - iX;
					            oY = e.pageY - iY;	
			            	}
			            	if(oX<0)oX=0;
			            	if(oY<0)oY=0;
			            	if(oX>ww)oX=ww;
			            	if(oY>wh)oY=wh;
				            $clone.css({"left":oX + "px", "top":oY + "px","cursor":"move"});
 
				            return false;
			            }
					},
					end:function(e){
			            dragging = false;
			            $layout.css({"left":oX + "px", "top":oY + "px"});
			            if($clone)$clone.remove();
			            $layout.css("cursor","default");
					}

				};
				if(isTouch){
			        $title.on("touchstart",drag.begin);
			        $(window).on("touchmove",drag.move);
			        $(window).on("touchend",drag.end);
				}else{
			        $title.on("mousedown",drag.begin);
			        $(document).on("mousemove",drag.move);
			        $(document).on("mouseup",drag.end);
				}
    		}
    		options.callback();
		};
		$this.on(click,function(e){
			e.preventDefault();
			main();
		});
		if($this.selector=="")main();
    	return this;
	};

	$.dialogClose=function(){
		$('#dialog-layout').removeClass('dialog-layout-animate').addClass("dialog-layout-close");
		if(document.all){
			if($('#dialog-mask'))$('#dialog-mask').remove();
			$('#dialog-layout').empty().remove();	
		}else{

			setTimeout(function(){
				$('#dialog-mask').remove();
				$('#dialog-layout').empty().remove();
			},500);	
		}
		$("#cover").fadeOut('slow');
	};
})(jQuery);
