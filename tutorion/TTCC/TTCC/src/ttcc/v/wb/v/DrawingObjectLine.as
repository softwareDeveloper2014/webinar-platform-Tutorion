// Project TTCC
package ttcc.v.wb.v {
	
	//{  import
	import flash.events.MouseEvent;
	import ttcc.LOG;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 20.09.2012 17:05
	 */
	public class DrawingObjectLine extends DrawingObjectOneClick {
		
		//{  CONSTRUCTOR
		function DrawingObjectLine (owner:WhiteboardMainPage) {
			super(owner);
		}
		//}  END OF CONSTRUCTOR
		
		public override function project(displayMode:int=0):void {
			displayObject.graphics.clear();
			displayObject.graphics.lineStyle(thickness/2, color);
			displayObject.graphics.moveTo(x, y);
			displayObject.graphics.lineTo(x1, y1);
			
			if (editMode||removeMode) {
				displayObject.graphics.moveTo(x, y);
				displayObject.graphics.lineStyle(9, 0,0);
				displayObject.graphics.moveTo(x, y);
				displayObject.graphics.lineTo(x1, y1);
			}
		}
		
		//{  model
		public override function deserialize(a:Object):void {
			// override and place your code here
			x=a.x0;y=a.y0;x1=a.x1;y1=a.y1;color=a.c;thickness=a.t;
			drawing=true;project();drawing=false;
		}
		public override function serialize():Object {
			return {type:TYPE_NAME, x0:x, y0:y, x1:x1, y1:y1, c:color, t:thickness};
		}
		//}  END OF model
		public static const TYPE_NAME:String="line";
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

