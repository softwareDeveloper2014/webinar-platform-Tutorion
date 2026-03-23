// Project MainPanelComponent
package ttcc.v.mp {
	
	//{  import
	import flash.display.DisplayObject;
	import flash.text.TextFormat;
	
	import org.aswing.ASColor;
	import org.aswing.ASFont;
	import org.aswing.JPanel;
	import org.aswing.JTextField;
	
	import ttcc.v.mp.VCMainPanelIPanelElement;
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 * 
	 * @created 14.05.2012 21:56
	 */
	public class VCMainPanelClassroomInfoElement extends VCMainPanelBasePanelElement implements VCMainPanelIPanelElement {
		
		//{  CONSTRUCTOR
		/**
		 * use construct method
		 */
		function VCMainPanelClassroomInfoElement () {
			prepareView();
		}
		public function construct():void {
		}
		public function destruct():void {
		}
		//}  END OF CONSTRUCTOR
		
		//{  user interface
		public function setTextOutput(outputID:uint, text:String):void {
			switch (outputID) {
			
			case ID_OUT_TEXT_0:
				dt0.setHtmlText(text);
				break;
				
			case ID_OUT_TEXT_1:
				dt1.setHtmlText(text);
				break;
			
			}
		}
		
		//{  ID
		/**
		 * "Class:" text 
		 */
		public static const ID_OUT_TEXT_0:uint=0;
		/**
		 * classroom name text
		 */
		public static const ID_OUT_TEXT_1:uint=1;
		//}  END OF ID
		
		//}  END OF user interface
		
		
		private function prepareView():void {
			com=new JPanel();
			
			dt0 = new JTextField();dt0.setEditable(false);dt0.mouseChildren=false;
			dt0.setFont(new ASFont('Verdana', 15));
			var dtf:TextFormat=new TextFormat('Verdana', 15, 0x000000);
			dt0.setDefaultTextFormat(dtf);
			//dt0.setForeground(new ASColor(0xeeeeee,1));
			//dt0.setBackground(new ASColor(0x999999,1));
			//dt0.setOpaque(true);
			//dt0.setWidth(dt0W);
			com.append(dt0);
			//dt1 = new JTextField();dt1.setEditable(false);dt1.mouseChildren=false;
			//v().append(dt1);
			//dt1.setWidth(dt1W);
		}
		
		private function v():JPanel {return com;}
		
		
		private var dt0:JTextField;
		private var dt1:JTextField;
		
		/**
		 * @param	a "Class:" text TextArea.width
		 */
		public function set_dt0W(a:uint):void {dt0W = a;}
		/**
		 * 
		 * @param	a classroom name TextArea.width
		 */
		public function set_dt1W(a:uint):void {dt1W = a;}		
		
		private var dt0W:uint;
		private var dt1W:uint;
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

