package org.jinanoimateydragoncat.works.cyber_modules.v {
	
	//{  import
	import flash.display.DisplayObject;
	import flash.display.DisplayObjectContainer;
	import flash.display.Sprite;
	import flash.events.MouseEvent;
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 * 
	 * @created 04.02.2012 20:40
	 */
	public class Helpers {
		
		//{  CONSTRUCTOR
		
		function Helpers () {
		}
		//}  END OF CONSTRUCTOR
		
				//{   Helpers
		/**
		 * mouseChildren, buttonMode, useHandCursor; MOUSE_DOWN
		 * @param onPressEventListener (e:Event)
		 */
		public static function configureSpriteAsButton(targetSprite:DisplayObject, onPressEventListener:Function, add:Boolean=true):void {
			if (targetSprite is DisplayObjectContainer) {DisplayObjectContainer(targetSprite).mouseChildren = !add;}
			if (targetSprite is Sprite) {
				Sprite(targetSprite).buttonMode = add;
				Sprite(targetSprite).useHandCursor = add;
			}
			if (add) {
				targetSprite.addEventListener(MouseEvent.MOUSE_DOWN, onPressEventListener);
			} else {
				targetSprite.removeEventListener(MouseEvent.MOUSE_DOWN, onPressEventListener);
			}
		}
		//}   END OF Helpers
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

