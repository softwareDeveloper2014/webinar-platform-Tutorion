// Project MainPanelComponent
package ttcc.v.mp {
	
	//{  import
	import flash.display.DisplayObject;
	import flash.events.Event;
	import org.aswing.ASColor;
	import org.aswing.AssetIcon;
	import org.aswing.Component;
	import org.aswing.JButton;
	import org.aswing.SolidBackground;
	import ttcc.v.mp.VCMainPanelIPanelElement;
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 *
	 * @created 14.05.2012 21:56
	 */
	public class VCMainPanelButtonElement extends VCMainPanelBasePanelElement implements VCMainPanelIPanelElement {
		
		//{  CONSTRUCTOR
		/**
		 * use construct method
		 */
		function VCMainPanelButtonElement () {
		}
		
		/**
		 * 
		 * @param	id
		 * @param	el (target:VCMainPanelButtonElement, eventType:String, details:Object):void
		 * @param	icon
		 * @param	text
		 */
		public function construct(id:String, el:Function, icon:DisplayObject, text:String=''):void {
			this.el=el;
			this.id=id;
			com=new JButton(text, new AssetIcon(icon));
			v().setBackgroundDecorator(new SolidBackground(new ASColor(0,0)));
			v().addActionListener(el_b);
		}
		public function destruct():void {
		}
		//}  END OF CONSTRUCTOR
		public function setToolTipText(a:String):void {
			v().setToolTipText(a);
		}
		
		
		//{  actions
		public static const ID_A_PRESS:String='ID_A_PRESS';
		//}  END OF actions
		
		private function el_b(e:Event):void {
			de(ID_A_PRESS, null);
		}
		
		private function v():JButton {return com;}
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

